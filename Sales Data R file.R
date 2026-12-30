install.packages("tidyverse")
install.packages("lubridate")
install.packages("scales")
install.packages("corrplot")
install.packages("knitr")
install.packages("tseries")
install.packages("forecast")


library(tidyverse)
library(lubridate)
library(scales)
library(corrplot)
library(tseries)
library(forecast)
library(knitr)

sales = read.csv("C:\\Users\\SAGNIK\\Downloads\\Auto Sales data.csv")

glimpse(sales)
head(sales, 10)
tail(sales, 10)

colSums(is.na(sales))

sales = sales %>%
  mutate(ORDERDATE = dmy(ORDERDATE),
         YEAR = year(ORDERDATE),
         MONTH = month(ORDERDATE, label = TRUE),
         YEAR_MONTH = floor_date(ORDERDATE, "month"),
         MARGIN = MSRP - PRICEEACH,
         MARGIN_PERCENT = (MARGIN / MSRP) * 100
  )

head(sales %>% select(ORDERDATE, YEAR, MONTH, YEAR_MONTH, MARGIN_PERCENT))

sales %>% 
  select(QUANTITYORDERED, PRICEEACH, SALES, MSRP, DAYS_SINCE_LASTORDER) %>%
  summary() 

sales %>% count(PRODUCTLINE, sort = TRUE)
sales %>% count(STATUS, sort = TRUE)
sales %>% count(COUNTRY, sort = TRUE)
sales %>% count(DEALSIZE, sort = TRUE) %>% 
  head(10)

ggplot(sales, aes(x = SALES)) + 
  geom_histogram(bins = 30, fill = "steelblue", color = "white") +
  scale_x_continuous(labels = dollar_format()) +
  labs(
    title = "Distribution of Sales Value",
    x = "Sales Amount",
    y = "Number of Transactions"
  ) +
  theme_minimal()

##Sales by Productline
sales_by_product = sales %>% 
  group_by(PRODUCTLINE) %>% 
  summarise(
    Total_Sales = sum(SALES),
    Total_Order = n(),
    Avg_Sales = mean(SALES)) %>%
  arrange(desc(Total_Sales))

ggplot(sales_by_product, aes(x = reorder(PRODUCTLINE,Total_Sales), y = Total_Sales)) +
geom_col(fill = "blue") +
  scale_y_continuous(labels = dollar_format())
  labs(
    title = "Total Revenue by Productline",
    x = "Productline",
    y = "Total Revenue"
  ) + 
    theme_minimal()

##Sales by Month  and Trend 
monthly_sales = sales %>% 
  group_by(YEAR_MONTH) %>% 
  summarise(Total_Sales = sum(SALES))

ggplot(monthly_sales, aes(x = YEAR_MONTH, y = Total_Sales)) + 
  geom_line(color = "darkred", size = 1) +
  scale_y_continuous(labels = comma) +
  labs(title = "Monthly Sales Trend", x = "Month", y = "Sales ($)")

##Sales based on country
library(dplyr)
library(ggplot2)
library(scales)

stopifnot(is.data.frame(sales))
stopifnot(all(c("COUNTRY","SALES") %in% names(sales)))

country_sales <- sales %>% group_by(COUNTRY) %>%
  summarise(TotalSales = sum(SALES)) %>%
  arrange(desc(TotalSales)) %>% slice_head(n = 10)
ggplot(country_sales, aes(reorder(COUNTRY, TotalSales), TotalSales)) +
  geom_col(fill = "darkgreen") + coord_flip() +
  labs(title = "Top 10 Countries by Sales", x = NULL, y = "Sales ($)")

##
sales %>% group_by(DEALSIZE) %>%
  summarise(Count = n(), TotalSales = sum(SALES),
            AvgSales = mean(SALES))

sales %>% group_by(STATUS) %>%
  summarise(Count = n(), TotalSales = sum(SALES)) %>%
  arrange(desc(TotalSales))

##
sales %>% group_by(CUSTOMERNAME) %>%
  summarise(TotalSales = sum(SALES), Orders = n_distinct(ORDERNUMBER)) %>%
  arrange(desc(TotalSales)) %>% head(5)

##
nums <- sales %>% select(SALES, QUANTITYORDERED, PRICEEACH, MSRP,
                      DAYS_SINCE_LASTORDER)
cor(nums, use = "complete.obs") %>% round(2)
corrplot(cor(nums, use = "complete.obs"),
         method = "number", type = "upper")

ggplot(sales, aes(QUANTITYORDERED, SALES)) +
  geom_point(alpha = 0.3, color = "steelblue") +
  geom_smooth(method = "lm", se = FALSE, color = "red") +
  labs(title = "Quantity Ordered vs Sales")

##
linmodel <- lm(SALES ~ QUANTITYORDERED + PRICEEACH, data = sales)
summary(linmodel)

##
install.packages("caret")
library(caret)

set.seed(123)
idx <- createDataPartition(sales$SALES, p = 0.8, list = FALSE)
train <- sales[idx, ]; test <- sales[-idx, ]
m2 <- lm(SALES ~ QUANTITYORDERED + PRICEEACH, data = train)
pred <- predict(m2, newdata = test)
rmse <- sqrt(mean((test$SALES - pred)^2))
cat("Test RMSE:", round(rmse, 2), "\n")

