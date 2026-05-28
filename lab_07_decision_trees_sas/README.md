# Lab - Decision Tree Classification using PROC HPSPLIT in SAS

## Objective
The objective of this lab is to build a decision tree classifier using SAS PROC HPSPLIT. The model is used to predict the gender (Sex) of individuals from the SASHELP.Heart dataset based on demographic, clinical, and lifestyle variables. The study includes tree growing using Gini impurity, cost-complexity pruning, and evaluation of model performance.

## Dataset

The dataset used in this lab is `SASHELP.HEART`.

This dataset contains health and demographic information about individuals, including:

- Sex (target variable)
- AgeAtStart
- Height
- Weight
- Systolic and Diastolic blood pressure
- Cholesterol status
- Smoking status
- Weight status
- Death cause

For this analysis, rows with missing values in `DeathCause` were removed to ensure data consistency.


## Data Preparation

The dataset was filtered to remove observations with missing values in the `DeathCause` variable. This ensures that categorical predictors used in the model are complete and valid.

PROC PRINT was used to verify the structure of the cleaned dataset before modeling.

## Decision Tree Model

A decision tree classifier was built using PROC HPSPLIT.

- Target variable: `Sex` (Male / Female)
- Predictor variables:
  - AgeAtStart
  - Height
  - Weight
  - Systolic
  - Diastolic
  - Chol_Status
  - BP_Status
  - Weight_Status
  - Smoking_Status
  - DeathCause

The model uses:
- **Gini impurity** as the splitting criterion
- **Cost-complexity pruning** to avoid overfitting and simplify the tree

## Tree Structure and Splitting Variables

The decision tree identifies **Height** as the most important variable for classification.

### Key splits:

- The first split is based on Height (~64.975 inches), separating males and females effectively.
- Individuals below this threshold are more likely to be female, while those above are more likely to be male.
- Further splits refine the classification using Height, Weight, and Smoking Status.

### Additional observations:
- Lower height ranges are strongly associated with females.
- Higher height ranges are strongly associated with males.
- Smoking status and weight contribute to finer separation in deeper nodes.

## Gini Impurity Interpretation

Gini impurity measures how mixed the classes are within a node:

- A value of **0** indicates a pure node (only one class present).
- A value close to **0.5** indicates maximum impurity (classes are evenly mixed).

The decision tree uses Gini impurity to select splits that best separate Male and Female classes at each node.

## Cost-Complexity Pruning

Cost-complexity pruning was applied to reduce overfitting.

- Large trees tend to overfit training data.
- Very small trees may underfit and miss important patterns.

The pruning process evaluates the trade-off between tree size and misclassification error. Cross-validation results suggest that a moderately sized tree provides the best balance between accuracy and interpretability.

## Model Performance

The final pruned decision tree achieved strong classification performance:

- Accuracy: approximately 87.6%
- Error rate: approximately 12.4%

### Class-level performance:
- Female recall: 84.5%
- Male recall: 90.2%
- Female precision: 87.4%
- F1-score: 85.8%

These results indicate that the model performs slightly better at identifying males than females.

## Confusion Matrix Interpretation

The confusion matrix shows:

- 723 females correctly classified
- 954 males correctly classified

This demonstrates that the model has strong predictive performance overall, with relatively balanced classification accuracy across both classes.

## Cost-Complexity Analysis

The cost-complexity plot shows the relationship between tree size (alpha parameter) and misclassification error.

- Smaller alpha values produce larger trees with higher complexity.
- Larger alpha values produce simpler trees with fewer nodes.

The analysis shows that:
- Very small trees underfit the data.
- Very large trees overfit the data.
- A moderately sized tree provides the best generalization performance.

## Final Tree Characteristics

- Initial tree size: approximately 196 leaves
- Final pruned tree: approximately 16 leaves
- Maximum depth: 7 levels

The pruning process significantly reduced complexity while maintaining strong predictive accuracy.

## Conclusion

This lab demonstrated the application of decision tree classification using PROC HPSPLIT in SAS. The model successfully identified Height as the most important predictor of gender, with additional contributions from weight and smoking status.

Cost-complexity pruning improved model generalization by reducing overfitting while maintaining high accuracy. The final model provides a good balance between interpretability and predictive performance.