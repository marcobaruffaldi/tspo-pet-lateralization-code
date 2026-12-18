# TSPO PET lateralization

MATLAB analysis for the Biomarker, Precision Medicine & Drug Development coursework project, University of Padua.

## Analysis

The script calculates PET and structural laterality indices in seven bilateral regions. It performs one-sample t tests, Wilcoxon signed-rank tests, Spearman correlations, and generalized linear models with age, sex and genotype. Multiple comparisons use the Benjamini–Hochberg correction. Positive laterality indicates a larger left-side value.

## Run

MATLAB with Statistics and Machine Learning Toolbox is required. Add `matlab` to the MATLAB path, then call:

```matlab
results = run_analysis('/path/to/TSPO_original.xlsx', '/path/to/local_results');
```

The original participant-level workbook is required and is not included. Outputs are created locally and can include participant-level intermediate data; review them before sharing.

## Contents

This repository includes MATLAB code and input instructions. Participant-level workbooks, JASP projects and saved analysis outputs are not distributed. Reproducing numerical results requires access to the original input workbook.
