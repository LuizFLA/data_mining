# Lab 4 – Data Integration, Transformation, and Correlation Analysis in SAS

## Dataset Selection

The datasets used in this lab were obtained from Kaggle:

- Fertility Rate Dataset:  
https://www.kaggle.com/datasets/uom190346a/health-and-demographics-dataset  

- Life Expectancy Dataset:  
https://www.kaggle.com/datasets/omarsobhy14/fertility-rate-per-country  

These datasets contain country-level demographic and health indicators, including fertility rates and life expectancy values across different years. The year 2000 was selected for consistent comparison across datasets.

## Data Import
Both datasets were imported into SAS using PROC IMPORT. The fertility dataset and life expectancy dataset were loaded as separate SAS tables for further processing and analysis.

## Data Cleaning and Preparation

Data preprocessing steps included:

- Filtering the life expectancy dataset to retain only records from the year 2000.
- Extracting fertility rate values for the year 2000.
- Removing invalid or missing values (e.g., fertility or life expectancy values ≤ 0).
- Standardizing country names for merging datasets.

These steps ensured data consistency before performing joins and analysis.

## Data Integration

Three types of joins were performed using PROC SQL:

- **Inner Join:** Retains only countries present in both datasets.
- **Left Join:** Retains all fertility dataset records and matching life expectancy values.
- **Full Join:** Intended to combine all records from both datasets for completeness.

The inner join dataset was primarily used for further analysis to ensure data consistency.

## Feature Engineering

A new variable was created:

- `product_of_fert_life_expec` = Fertility Rate × Life Expectancy

This metric was introduced to explore potential combined effects of fertility and longevity across countries.

## Descriptive Statistics

PROC MEANS was used to compute statistical summaries (mean, standard deviation, median, quartiles, minimum, maximum, variance, and percentiles) for:

- Fertility Rate (2000)
- Life Expectancy
- Derived Product Metric

These statistics help describe the distribution and variability of the dataset variables.

## Frequency Analysis

PROC FREQ was applied to the dataset to analyze categorical distributions and observe the frequency of observations across grouped values.

## Relationship Analysis

Scatter plots were used to analyze relationships between variables:

- Fertility Rate vs Life Expectancy: shows a negative correlation.
- Fertility Rate vs Product Metric: shows a strong relationship driven primarily by fertility rate.
- Life Expectancy vs Product Metric: shows weak or no clear correlation.

These plots help understand dependency and interaction between variables.

## Key Findings and Interpretation

- Countries with higher life expectancy tend to have lower fertility rates, indicating a negative correlation between the two variables.
- The derived metric (fertility rate × life expectancy) is strongly influenced by fertility rate, showing a strong relationship with fertility but not with life expectancy.
- Life expectancy alone does not show a strong correlation with the derived metric.
- Overall, fertility rate appears to be the dominant factor influencing the constructed variable.

## Conclusion

This lab demonstrated data integration, cleaning, and exploratory analysis using SAS. By combining two demographic datasets, key relationships between fertility rate and life expectancy were analyzed. The results confirm a negative correlation between these variables and show that the constructed metric is primarily driven by fertility rate rather than life expectancy.