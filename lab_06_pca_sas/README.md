# Lab – Principal Component Analysis (PCA) in SAS

## Objective
The objective of this lab is to perform Principal Component Analysis (PCA) on a dataset from SASHELP in order to reduce dimensionality, identify key patterns in the data, and analyze how much variance is captured by the principal components.

## Dataset Selection

The dataset used in this lab is `SASHELP.Fish`.

This dataset contains measurements of different fish species, including:

- Species (categorical variable)
- Weight
- Length1, Length2, Length3
- Height
- Width

The dataset is suitable for PCA because it contains multiple continuous numeric variables that describe similar physical characteristics of fish.

## Data Preparation and Cleaning

Several preprocessing steps were applied:

- Removed observations with missing or zero values in the `Weight` variable.
- Removed duplicate observations using PROC SORT with NODUPKEY.
- Selected only valid numeric variables for analysis.

These steps ensure that PCA is performed on clean and reliable data.

## Data Standardization

Before applying PCA, variables were standardized using PROC STANDARD to ensure all variables have:

- Mean = 0
- Standard deviation = 1

This step is essential because PCA is sensitive to scale differences between variables.

## Principal Component Analysis

PCA was performed using PROC PRINCOMP on the standardized variables:

- Weight
- Height
- Length1
- Length2
- Length3
- Width

The analysis produced principal components (PC1, PC2, etc.), where:
- PC1 explains the largest proportion of variance
- PC2 explains the second largest proportion
- Remaining components contribute significantly less variance

## Variance Explained

The PCA results show that:

- PC1 explains approximately 87.86% of the total variance
- PC2 explains approximately 8.52% of the variance
- Together, PC1 and PC2 explain approximately 96.38% of the total variance

This indicates that most of the information in the dataset can be represented using only two principal components.

## Interpretation of Results

- PC1 captures the majority of variance and represents a combined effect of all physical measurements of fish.
- PC2 captures additional variation not explained by PC1.
- Remaining components contribute minimal additional information.

This indicates strong dimensionality reduction potential, as most variability is concentrated in the first two components.

## Dimensionality Reduction Insight

Using PCA, the dataset can be effectively reduced from six variables to two principal components without significant loss of information.

This reduces:
- Computational complexity
- Redundancy between variables
- Dimensionality for visualization and modeling

In small datasets (like this one), the impact is limited, but in high-dimensional datasets, PCA becomes highly valuable.

## Key Findings

- PC1 dominates the variance structure of the dataset.
- PC2 adds limited but useful additional information.
- Most original variables contribute similarly to PC1, indicating strong correlation between fish measurements.
- PCA effectively reduces the dataset from 6 dimensions to 2 meaningful components.

## Conclusion

This lab demonstrated the application of Principal Component Analysis (PCA) using SAS. The results show that most variability in the fish dataset is captured by the first two principal components, making PCA an effective technique for dimensionality reduction and data visualization.