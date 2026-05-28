# Data Mining Project

## Introduction

This project consists of eight practical labs performed using SAS. The objective is to apply core data mining and statistical techniques including exploratory data analysis (EDA), data cleaning, visualization, principal component analysis (PCA), decision trees, clustering, and anomaly detection.

Each lab focuses on a different analytical method, demonstrating the full workflow from raw data exploration to advanced machine learning techniques.

## Summary of Labs

The project is divided into the following eight labs:

- **Lab 1:** Basic data loading and summary statistics (SAS CARS dataset)
- **Lab 2:** Data manipulation, feature engineering, SQL aggregation, and visualization
- **Lab 3:** Exploratory data analysis on coffee sales dataset
- **Lab 4:** Data integration and correlation analysis using demographic datasets
- **Lab 5:** Data cleaning, missing value handling, and outlier detection
- **Lab 6:** Principal Component Analysis (PCA) using SASHELP.FISH
- **Lab 7:** Decision tree classification using PROC HPSPLIT
- **Lab 8:** K-Means clustering using PROC FASTCLUS (Iris dataset)

## Lab 1 – Exploratory Data Analysis

This lab introduced basic EDA techniques using the SASHELP.CARS dataset.

Key steps included:
- Loading dataset
- Viewing structure using PROC CONTENTS
- Computing summary statistics using PROC MEANS
- Visualizing distributions using histograms and boxplots

The goal was to understand data distribution and detect initial patterns and outliers.

## Lab 2 – Data Manipulation and SQL Analysis

This lab focused on data transformation and aggregation.

Key operations:
- Feature engineering (TotalPrice = MSRP + Invoice)
- Sorting and filtering data
- SQL-based aggregation by car manufacturer
- Descriptive statistics and visualization of total price distribution

This lab demonstrated how new variables and grouped summaries can enhance data understanding.

## Lab 3 – Coffee Sales EDA

The Coffee Sales dataset was analyzed to identify patterns in customer behavior.

Key analyses included:
- Distribution of sales amounts (Money)
- Frequency analysis of coffee types
- Time-based aggregation (Month and Weekday)
- Visualization using histograms, bar charts, and scatter plots

Findings showed variation in coffee demand across product types and time periods.

## Lab 4 – Data Integration and Correlation Analysis

This lab combined fertility rate and life expectancy datasets.

Key steps:
- Data import and cleaning
- Filtering data for year 2000
- Inner, left, and full joins
- Feature engineering (fertility × life expectancy)
- Correlation analysis and visualization

Findings:
- Negative correlation between fertility rate and life expectancy
- Derived metric is primarily influenced by fertility rate

## Lab 5 – Data Cleaning and Outlier Detection

This lab focused on preprocessing a messy dataset.

Techniques applied:
- Handling missing values using median imputation
- Removing duplicates
- Fixing invalid values (negative salary correction)
- Outlier detection using quartiles (Q3 rule)
- Data type conversion
- Correlation and grouping analysis

This lab demonstrated the importance of data quality before modeling.

## Lab 6 – Principal Component Analysis (PCA)

PCA was performed on SASHELP.FISH dataset.

Key steps:
- Standardization of variables
- PCA computation using PROC PRINCOMP
- Analysis of variance explained by components
- Visualization of principal components

Results:
- PC1 explains ~87.86% variance
- PC2 explains ~8.52%
- First two components explain ~96.38% total variance

Conclusion:
PCA significantly reduces dimensionality while preserving most information.

## Lab 7 – Decision Tree Classification

A decision tree model was built using PROC HPSPLIT on SASHELP.HEART.

Key steps:
- Target variable: Sex
- Predictors: Age, Height, Weight, BP, Cholesterol, Smoking, etc.
- Gini impurity used for splitting
- Cost-complexity pruning applied

Results:
- Height was the most important predictor
- Model accuracy: ~87.6%
- Balanced performance across classes

Conclusion:
Decision trees provide interpretable classification rules with strong predictive performance.

## Lab 8 – K-Means Clustering

K-Means clustering was applied to the Iris dataset using PROC FASTCLUS.

Key steps:
- Standardization not required due to similar scales
- 3 clusters generated
- Cluster summary statistics computed
- Visualization using scatterplot matrix

Findings:
- Petal length and width are key clustering variables
- Three distinct flower groups were identified
- Cluster structure aligns with natural species separation

Conclusion:
K-Means effectively identifies natural groupings in unlabeled data.

## Overall Conclusion

This project demonstrates a complete data mining workflow using SAS. It covers:

- Exploratory Data Analysis
- Data cleaning and preprocessing
- Feature engineering
- Statistical analysis and visualization
- Dimensionality reduction (PCA)
- Supervised learning (Decision Trees)
- Unsupervised learning (Clustering)

The combination of these techniques shows how raw datasets can be transformed into meaningful insights and predictive models.