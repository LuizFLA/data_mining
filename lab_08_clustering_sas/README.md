# Lab – K-Means Clustering using PROC FASTCLUS in SAS

## Objective
The objective of this lab is to perform unsupervised clustering using the K-Means algorithm (PROC FASTCLUS in SAS) on the Iris dataset. The goal is to group observations into clusters based on similarity in flower measurements and analyze cluster structure and separation.

## Dataset

The dataset used in this lab is `SASHELP.IRIS`.

It contains measurements of iris flowers, including:

- SepalLength
- SepalWidth
- PetalLength
- PetalWidth
- Species (not used in clustering)

These numerical features describe morphological characteristics of flowers and are suitable for clustering analysis.

## Methodology

K-Means clustering was performed using PROC FASTCLUS with the following configuration:

- Number of clusters: 3
- Maximum iterations: 100
- Variables used:
  - SepalLength
  - SepalWidth
  - PetalLength
  - PetalWidth

The algorithm partitions the dataset into clusters by minimizing the distance between observations and cluster centroids.

## Initial Cluster Centroids (Seeds)

SAS automatically selects initial cluster centroids before iterative optimization begins. These seeds represent initial prototypes of flower groups.

### Cluster 1
- Very large sepal length
- Wide sepals
- Very large petals

→ Represents large-flower type observations.

### Cluster 2
- Moderate sepal length
- Very wide sepals
- Very small petals

→ Represents flowers with wide sepals but very small petals.

### Cluster 3
- Smaller sepal length
- Narrow sepals
- Medium petal size

→ Represents medium-sized flowers with balanced characteristics.

## Cluster Formation Results

After iterative reassignment, FASTCLUS grouped observations into three distinct clusters.

### Cluster Characteristics:

- **Cluster 1:** Large petals and long sepals; relatively small cluster size.
- **Cluster 2:** Very small petals and wide sepals; compact and well-separated group.
- **Cluster 3:** Medium-sized flowers with balanced morphological features; largest and most diverse cluster.

Each cluster represents a distinct pattern in flower morphology.

## Cluster Summary Statistics

PROC MEANS was used to compute descriptive statistics within each cluster.

Results show:

- Cluster-specific means differ significantly across all variables.
- Cluster 1 has the largest petal dimensions.
- Cluster 2 has the smallest petal dimensions but widest sepals.
- Cluster 3 represents intermediate values across all features.

## Interpretation of Clusters

- **Cluster 1:** Represents large-flowered iris types with high petal and sepal dimensions.
- **Cluster 2:** Represents small-flowered iris types with very small petals and wide sepals.
- **Cluster 3:** Represents medium-sized flowers with balanced morphological characteristics.

Overall, petal measurements contribute more strongly to cluster separation than sepal measurements.

## Cluster Separation

The initial centroid distances were large, indicating strong separation between starting cluster seeds.

This suggests that:
- Clusters are well-initialized
- The dataset contains clearly distinguishable groups
- K-Means convergence is stable and meaningful

Large centroid separation improves clustering quality and interpretability.

## Conclusion

This lab demonstrated the application of K-Means clustering using PROC FASTCLUS in SAS. The Iris dataset was successfully partitioned into three meaningful clusters based on morphological measurements.

Petal dimensions were found to be the most influential variables in distinguishing clusters. The resulting clustering structure provides clear separation between flower types and demonstrates the effectiveness of unsupervised learning for pattern discovery.