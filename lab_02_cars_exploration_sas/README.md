# Lab 2 – Exploratory Data Analysis and Data Manipulation in SAS

## Objective
This lab focuses on exploratory data analysis of the cars dataset using SAS procedures, including summary statistics, correlation analysis, and visualization.

## Dataset
The analysis uses the built-in `sashelp.cars` dataset, which contains information about various car models including price (MSRP, Invoice), manufacturer (Make), origin, and performance attributes.

## Data Preparation and Inspection
The dataset was copied into a new working dataset `data_cars`. The first 10 observations were printed to inspect the structure. The `PROC CONTENTS` procedure was used to understand variable names, types, and metadata.

## Data Sorting
The data was sorted by `Make` and `Origin` to organize observations for potential grouped analysis and improved readability.

## Feature Engineering
A new variable `TotalPrice` was created by summing `MSRP` and `Invoice`. This variable represents a combined measure of vehicle pricing for further analysis.

## SQL Aggregation Analysis
PROC SQL was used to compute the total MSRP for each car manufacturer (`Make`). This provides insight into the overall pricing contribution of each brand.

## Descriptive Statistics
PROC MEANS was used to compute summary statistics (mean, min, max, standard deviation, and quartiles) for MSRP, Invoice, and TotalPrice. This helps understand the distribution and variability of key financial variables.

## Conclusion
This lab demonstrated basic exploratory data analysis and data manipulation techniques in SAS. Key insights were obtained through data inspection, transformation, aggregation, and visualization. The results provide a foundation for more advanced analytical techniques such as clustering or predictive modeling.
