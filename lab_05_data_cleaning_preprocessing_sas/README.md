# Lab 5 – Data Cleaning, Missing Values, and Outlier Detection in SAS

## Objective
The objective of this lab is to perform data cleaning and preprocessing on a messy dataset. The tasks include handling missing values, correcting invalid data, detecting and removing duplicates, treating outliers, and performing exploratory analysis to understand relationships between variables.

## Dataset

The dataset used in this lab is `messy_dataset.csv`, which contains employee-related information such as Salary, Age, Performance Score, Department, and Joining Date.

This dataset includes missing values, inconsistent formats, invalid entries, and outliers, making it suitable for data cleaning and preprocessing exercises.

## Data Inspection

Initial steps included:
- Viewing the first 10 observations using PROC PRINT
- Checking variable structure using PROC CONTENTS
- Identifying missing values using PROC MEANS (NMISS)
- Understanding data distribution using PROC MEANS and PROC FREQ

## Duplicate Handling

Duplicate records were identified using PROC SORT with `NODUPKEY`. Duplicate rows were stored separately for review and removed from the main dataset.

This step ensures data integrity and prevents bias in analysis.

## Handling Missing Values

Missing values were handled using multiple strategies:

- Numerical variables (Salary, Age, Performance Score) were imputed using the median to reduce the effect of outliers.
- The median was chosen instead of the mean due to high variance in Salary.
- The Department variable was imputed with the category `"Missing"` where applicable.
- Rows with invalid or missing Joining Date values (including `"Not available"`) were removed because imputation could distort temporal analysis.

Additionally, Age and Performance Score were converted from character to numeric format to enable statistical computations.

## Data Cleaning and Transformation

Several transformations were applied:

- Negative Salary values were corrected using absolute value conversion.
- Date variables were converted into proper SAS date format.
- Invalid text entries such as inconsistent "Not Available" values were standardized and removed.

## Outlier Detection and Removal

Outliers in Salary were identified using statistical summaries and percentiles.

- A boxplot and histogram were used for visual detection.
- PROC UNIVARIATE was used to calculate percentiles.
- Values above the third quartile (Q3 / P75) were considered outliers and removed.

This approach reduces the impact of extreme values on further analysis.

## Aggregated Analysis

PROC SQL was used to explore relationships between variables:

- Salary and Performance Score were analyzed across Joining Date
- Salary and Performance Score were grouped by Age
- Salary and Performance Score were analyzed by Department

These aggregations help identify trends across different employee groups.

## Correlation Analysis

PROC CORR was used to analyze relationships between numerical variables including Salary, Age, and Performance Score.

This helps identify linear relationships between employee attributes.

## Key Findings

- Missing values were successfully handled using appropriate imputation and deletion strategies.
- Salary contained significant variability and required outlier removal to improve data quality.
- A weak to moderate relationship exists between Salary and Performance Score.
- Age shows limited correlation with Salary and Performance Score.
- Department-level analysis shows variation in average salaries across different departments.

## Reflection

During this lab, several issues were encountered:

### Issues Found
- Difficulty in replacing missing values correctly due to incorrect dataset referencing.
- Challenges in identifying outliers without manually hardcoding thresholds.

### Solutions
- Missing value issues were resolved by explicitly referencing the correct dataset and using median-based imputation.
- Outliers were handled using quartile-based rules (values above Q3 were removed instead of hardcoding limits).

### Importance
These steps are essential to ensure data quality before analysis. Proper handling of missing values, outliers, and inconsistencies prevents biased results and ensures reliable statistical conclusions.

## Conclusion

This lab demonstrated comprehensive data preprocessing techniques in SAS, including missing value handling, duplicate removal, outlier detection, and exploratory data analysis. The cleaned dataset provides a reliable foundation for further statistical or predictive modeling.