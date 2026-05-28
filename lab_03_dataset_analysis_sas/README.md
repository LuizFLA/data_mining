# Lab 3 – Exploratory Data Analysis of Coffee Sales Data Using SAS

## Objective
The objective of this lab is to perform exploratory data analysis (EDA) on a coffee sales dataset using SAS. The analysis includes data import, structural inspection, descriptive statistics, frequency analysis, aggregation using SQL, and visualization of both numerical and categorical variables.

## Dataset
The dataset `Coffee_sales.csv` is sourced from Kaggle:  
https://www.kaggle.com/datasets/anassarfraz13/coffee-sales-dataset

It contains transactional coffee sales data, including variables such as coffee type (`coffee_name`), sales amount (`Money`), and time-related attributes such as `Month_name` and `Weekday`.

This dataset represents structured coffee shop sales records commonly used for exploratory data analysis (EDA), visualization, and business analytics tasks. It is suitable for identifying sales patterns across time and product categories.

## Methodology
The analysis was conducted using SAS and included:
- Data import using PROC IMPORT
- Data inspection using PROC PRINT and PROC CONTENTS
- Descriptive statistics using PROC MEANS
- Frequency analysis using PROC FREQ
- Aggregation using PROC SQL
- Data visualization using PROC SGPLOT (histogram, bar chart, scatter plot)

## Key Findings and Interpretation

### Distribution of Sales Amount (`Money`)
The histogram of the `Money` variable shows a non-normal (skewed) distribution, with a noticeable concentration of values around approximately 35 euros. This indicates that most transactions occur at a relatively similar price range, with fewer extreme values.

---

### Coffee Type and Sales Patterns
The second graph illustrates differences in sales patterns across coffee types. Certain beverages such as Cappuccino, Cocoa, Hot Chocolate, and Latte are associated with higher sales values, while Espresso, Cortado, and Americano tend to appear at lower levels. This suggests variation in revenue contribution across coffee types.

---

### Coffee Popularity (Best-Selling Products)
The third graph shows the frequency of coffee purchases by type. Americano with Milk is the most frequently purchased coffee, followed by Latte and Americano. Lower frequencies are observed for Hot Chocolate, Cocoa, and Cortado, indicating lower customer demand for these categories.

---

### Monthly Sales Trends
From the monthly aggregation table, coffee sales vary across different months. Higher sales volumes are observed in March and February, while April shows the lowest level of sales activity. This suggests seasonal variation in customer purchasing behavior.

---

### Weekly Sales Trends
The analysis of weekday sales shows relatively stable patterns throughout the week. However, Sunday exhibits slightly lower sales compared to other days, while Tuesday shows a marginally higher level of activity. Overall, variation across weekdays is minimal.

