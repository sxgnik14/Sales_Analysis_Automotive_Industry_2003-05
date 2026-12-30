# Automobile Sales Data Analysis Using R

### Exploratory Data Analysis | Business Analytics | Statistical Modelling | Predictive Analysis

## Abstract

This project presents a statistical and exploratory analysis of automobile sales data using the R programming language.

The primary objective is to investigate sales performance, understand purchasing patterns, identify important business trends, and examine the relationships between different sales-related variables.

The analysis explores multiple dimensions of automobile sales, including product-line performance, geographical distribution of revenue, monthly sales trends, customer purchasing behaviour, order quantities, and product pricing.

In addition to descriptive and exploratory analysis, statistical modelling techniques are implemented to investigate the relationship between sales revenue, quantity ordered, and price per unit.

A multiple linear regression model is developed and evaluated using a training and testing dataset to examine its predictive performance.

The project demonstrates how statistical methods, data visualization, and regression modelling can be integrated to derive meaningful insights from real-world business data.

---

##  Project Objectives

The major objectives of this project are:

- To explore the overall structure and characteristics of automobile sales data.
- To investigate the distribution of sales revenue.
- To analyse sales performance across different product lines.
- To identify monthly sales trends and temporal patterns.
- To examine geographical differences in sales performance across countries.
- To investigate the contribution of different deal sizes to overall revenue.
- To identify high-performing customers based on their purchasing contributions.
- To study correlations among sales, quantity ordered, product price, and other numerical variables.
- To investigate the relationship between order quantity and total sales.
- To develop a multiple linear regression model for sales prediction.
- To evaluate the predictive performance of the regression model using Root Mean Square Error (RMSE).

---

## Dataset Description

The project uses an automobile sales dataset containing transaction-level information about customer orders, products, sales revenue, geographical locations, and order status.

### Dataset Dimensions

| Attribute | Description |
|---|---|
| Total Observations | 2,747 |
| Total Variables | 20 |
| Data Type | Structured Transactional Data |
| Primary Domain | Automobile Sales and Business Analytics |

### Variable Description

| Variable | Description |
|---|---|
| `ORDERNUMBER` | Unique order identification number |
| `QUANTITYORDERED` | Number of products ordered |
| `PRICEEACH` | Price per product |
| `ORDERLINENUMBER` | Order line identification |
| `SALES` | Total sales revenue |
| `ORDERDATE` | Date of transaction |
| `DAYS_SINCE_LASTORDER` | Number of days since the last order |
| `STATUS` | Current order status |
| `PRODUCTLINE` | Product category |
| `MSRP` | Manufacturer's suggested retail price |
| `PRODUCTCODE` | Product identification code |
| `CUSTOMERNAME` | Name of the customer |
| `PHONE` | Customer contact number |
| `ADDRESSLINE1` | Customer address |
| `CITY` | Customer's city |
| `POSTALCODE` | Postal code |
| `COUNTRY` | Country of the customer |
| `CONTACTLASTNAME` | Customer contact's last name |
| `CONTACTFIRSTNAME` | Customer contact's first name |
| `DEALSIZE` | Classification of deal size |

The dataset contains information suitable for transaction-level sales analysis, customer segmentation exploration, and business performance evaluation.

---

## 🛠️ Tools and Technologies

The project is developed using the following tools and R packages:

**Programming Language**
- R

**Development Environment**
- RStudio

**Libraries and Packages**

| Package | Application |
|---|---|
| `tidyverse` | Data manipulation and analysis |
| `lubridate` | Date and time processing |
| `dplyr` | Data transformation and aggregation |
| `ggplot2` | Statistical data visualization |
| `scales` | Formatting numerical and monetary values |
| `corrplot` | Correlation matrix visualization |
| `tseries` | Time-series statistical analysis |
| `forecast` | Forecasting-related functionality |
| `knitr` | Structured statistical reporting |
| `caret` | Data partitioning and modelling workflow |

---

## Methodology and Statistical Analysis

### 1. Data Import and Initial Exploration

The dataset is imported into R and examined through:

- Dataset structure and variable identification.
- Displaying the first and last observations.
- Examining variable types.
- Identifying missing values.
- Understanding the overall structure of the transactional data.

### 2. Data Cleaning and Feature Engineering

Date variables are converted into appropriate date formats using the `lubridate` package.

Several additional variables are created to facilitate further analysis:

- **YEAR:** Extracts the year from the order date.
- **MONTH:** Extracts the month from the order date.
- **YEAR_MONTH:** Groups transactions by month.
- **MARGIN:** Calculates the difference between MSRP and PRICEEACH.
- **MARGIN_PERCENT:** Calculates the percentage difference relative to MSRP.

These derived variables help investigate temporal sales patterns and price-related characteristics.

### 3. Exploratory Data Analysis (EDA)

Descriptive statistical analysis is conducted on important numerical variables, including:

- Quantity ordered.
- Price per unit.
- Total sales.
- Manufacturer's suggested retail price.
- Days since the last order.

Frequency distributions are also examined for product lines, order statuses, countries, and deal sizes.

### 4. Sales Distribution Analysis

A histogram is constructed to examine the distribution of total sales revenue across transactions.

This analysis helps understand the concentration and variability of transaction values.


### 5. Product-Line Performance Analysis

Sales performance is investigated across different product categories.

For each product line, the following measures are calculated:

- Total sales revenue.
- Total number of transactions.
- Average sales per transaction.

The product lines are ranked according to their total revenue contribution.

### 6. Monthly Sales Trend Analysis

The transaction dates are aggregated into monthly sales totals.

A time-series line plot is constructed to examine changes in sales revenue over time.

This analysis provides an initial understanding of temporal sales behaviour and possible fluctuations in business performance.

### 7. Geographical Sales Analysis

Country-wise sales revenue is calculated to identify the geographical distribution of business performance.

The top ten countries are selected and visualized using a bar chart.

This helps identify the major geographical contributors to total sales.

### 8. Deal Size and Order Status Analysis

Sales transactions are classified according to deal size.

For each deal-size category, the following statistics are calculated:

- Number of transactions.
- Total sales revenue.
- Average transaction value.

Similarly, order status is investigated through transaction counts and total revenue comparisons.

### 9. Customer-Level Sales Analysis

Customer-wise sales revenue is aggregated to identify the highest-contributing customers.

The analysis considers:

- Total sales generated by each customer.
- Number of distinct orders placed.

The top five customers are identified according to their total sales contribution.

### 10. Correlation Analysis

Pearson's correlation coefficient is calculated among the following numerical variables:

- Sales.
- Quantity ordered.
- Price per unit.
- MSRP.
- Days since the last order.

A correlation matrix is constructed to investigate the strength and direction of linear relationships.

The results are visualized using a correlation plot.

### 11. Relationship Between Quantity Ordered and Sales

A scatter plot is developed to investigate the relationship between the quantity ordered and total sales revenue.

A fitted linear regression trend line is added to examine the overall linear association between the two variables.

### 12. Multiple Linear Regression Modelling

A multiple linear regression model is developed with total sales revenue as the response variable.

The explanatory variables are:

- Quantity ordered.
- Price per unit.

The statistical model is expressed as:

\[
SALES_i=\beta_0+\beta_1Q_i+\beta_2P_i+\epsilon_i
\]

Where:

- \(SALES_i\) = Total sales revenue.
- \(Q_i\) = Quantity ordered.
- \(P_i\) = Price per unit.
- \(\beta_0\) = Intercept.
- \(\beta_1,\beta_2\) = Regression coefficients.
- \(\epsilon_i\) = Random error term.

The fitted model is examined using the regression summary to understand the estimated coefficients and their statistical significance.

### 13. Model Training and Predictive Evaluation

The dataset is partitioned into training and testing subsets using the `caret` package.

- Training dataset: 80%
- Testing dataset: 20%

A multiple linear regression model is fitted using the training observations.

Predictions are generated for the testing observations.

The predictive performance is evaluated using Root Mean Square Error (RMSE):

\[
RMSE=
\sqrt{
\frac{1}{n}
\sum_{i=1}^{n}
(Y_i-\hat{Y}_i)^2
}
\]

A lower RMSE indicates smaller average prediction errors in the context of the squared-error loss function.

---

## Key Analytical Areas

The project covers the following major analytical dimensions:

| Analytical Area | Statistical Technique |
|---|---|
| Sales Distribution | Histogram |
| Product Performance | Group-wise Aggregation |
| Monthly Sales Behaviour | Time-Series Visualization |
| Geographical Performance | Country-wise Revenue Analysis |
| Customer Analysis | Customer-wise Aggregation |
| Variable Relationships | Pearson Correlation |
| Quantity and Revenue | Scatter Plot and Linear Trend |
| Sales Modelling | Multiple Linear Regression |
| Predictive Evaluation | Train-Test Split and RMSE |

---

## Repo Structure

```text
Automobile-Sales-Analysis/
│
├── Data/
│   └── Auto Sales data.csv
│
├── R/
│   └── Sales Data R file.R
│
├── Plots/
│   ├── Sales Distribution
│   ├── Product Line Analysis
│   ├── Monthly Sales Trends
│   ├── Country-wise Sales
│   └── Correlation Analysis
│
├── Results/
│   ├── Regression Results
│   └── Model Evaluation
│
└── README.md
```
---

## 👨‍💻 Author

**Sagnik Chatterjee**

M.Sc. Statistics  
Presidency University

**Interests:** Statistical Analysis, Data Science, Business Analytics, Multivariate Statistics, and Machine Learning.

---

## Conclusion

This project demonstrates the practical application of statistical techniques and R programming in automobile sales analytics.

By combining exploratory data analysis, visualization, correlation analysis, and regression modelling, the study provides a structured framework for understanding sales performance and investigating relationships among important business variables.

The project also establishes a foundation for further exploration of predictive analytics and advanced statistical modelling in business and commercial datasets.
