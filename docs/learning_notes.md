# Retail Sales Analytics - Learning Notes

## Project 1 – Data Loading

### Objective
Load the dataset and understand its structure.

### Commands Learned
- import pandas as pd
- import numpy as np
- pd.read_csv()
- df.head()
- df.shape
- df.columns
- df.dtypes
- df.info()
- df.describe()
- df.isnull().sum()
- df.duplicated().sum()
- df.sample()

### What I Learned
- Loaded the Superstore dataset.
- The dataset contains 9,994 rows and 21 columns.
- Learned how to inspect the dataset structure.
- Learned how to identify missing values and duplicates.

---

## Project 2 – Data Cleaning

### Objective
Prepare the dataset for analysis.

### Commands Learned
- df.isnull().sum()
- df.isnull().sum().sum()
- df.duplicated().sum()
- df.drop_duplicates()
- df.to_csv()

### What I Learned
- Checked missing values.
- Checked duplicate records.
- Removed duplicate rows.
- Saved the cleaned dataset.