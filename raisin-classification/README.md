# Raisin Classification — Bayesian Discriminants, CV, Regression & PCA

*Coursework · Fall 2022*

A from-scratch statistical pattern-recognition study on the public [UCI Raisin dataset](https://archive.ics.uci.edu/dataset/850/raisin) (900 samples, two varieties — *Kecimen* and *Besni* — described by 7 morphological features). Built for a graduate machine-learning course; most of the statistics are implemented directly with NumPy rather than relying on library classifiers.

## What the notebook does

**Part 1 — Gaussian discriminant analysis.** Estimates per-class mean vectors and covariance matrices, derives the log-odds discriminant and likelihood ratio, classifies samples using both **per-class** and **pooled** covariances, and reports confusion matrices and accuracy.

**Part 2 — Cross-validation.** 4-fold cross-validation comparing the per-class and pooled-covariance discriminants, reporting true/false positive/negative rates and accuracy per fold.

**Part 3 — Regression & PCA.** Visualizes `ConvexArea` against each feature, builds a correlation matrix, fits a linear regression model and reports test MSE, then performs PCA (explained-variance + Pareto chart) and fits principal-component regression.

## Data

`Raisin_Dataset.csv` is included. Source: Çınar, İ., Koklu, M. & Tasdemir, Ş. (2020), *Classification of Raisin Grains Using Machine Vision and Artificial Intelligence Methods* — distributed via the UCI Machine Learning Repository.

## Running

```bash
pip install -r requirements.txt
jupyter notebook
```

Open `raisin_bayes_pca_regression.ipynb` and run all cells. Outputs were cleared for a clean diff and regenerate on run. (One cell uses `%matplotlib notebook`; switch to `%matplotlib inline` if your environment doesn't support it.)
