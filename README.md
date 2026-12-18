# TSPO PET lateralization

**PET imaging · Statistical analysis · MATLAB · JASP**

Group coursework for *Biomarkers, Precision Medicine & Drug Development*, University of Padua.

This project investigates whether regional TSPO PET measurements differ between the left and right hemispheres in healthy participants, whether functional and structural asymmetry are associated, and whether age, sex or TSPO binding genotype explain laterality.

## Final poster

[![Investigating brain TSPO laterality in PET imaging](poster/Poster_TSPO.png)](poster/Poster_TSPO.png)

[Open the original poster](poster/Poster_TSPO.png) · [Methods and results](docs/methods_and_results.md) · [Aggregate regional results](results/regional_summary.csv)

## Methods

- Calculate PET and structural laterality indices in seven bilateral brain regions.
- Compare regional PET laterality with zero using one-sample t tests and Wilcoxon signed-rank tests.
- Examine structural–functional associations using Spearman correlations.
- Fit Gaussian models with age, sex and binding genotype as covariates.
- Apply Benjamini–Hochberg correction to the respective families of comparisons.

The poster describes **72 initial participants**; the saved analysis uses **70 after two exclusions**. The original coursework used MATLAB and JASP. The published MATLAB entry point uses a consistent laterality convention and provides both test families and adjusted results.

## Main findings

- No statistically significant group-level PET lateralization after correction for multiple comparisons.
- No significant association between corresponding regional structural and functional laterality.
- No significant effects of age, sex or binding genotype on regional PET laterality in the fitted models.

The poster interprets these findings as supporting the pooling of hemispheres in healthy participants. This is a cohort-specific interpretation: the analysis does not establish formal hemispheric equivalence or applicability to patients with neurological disease. Exploratory parietal subgroup patterns are not treated as confirmed effects.

## Contents

- `poster/Poster_TSPO.png` — original final group poster.
- `docs/methods_and_results.md` — study design, analysis methods, conclusions and limitations.
- `results/regional_summary.csv` — seven aggregate regional summaries, with no individual records.
- `matlab/run_analysis.m` — analysis code.
- `data/README.md` — external input instructions.

## Run the analysis

Requires MATLAB with Statistics and Machine Learning Toolbox. Add `matlab` to the MATLAB path, then run:

```matlab
results = run_analysis('/path/to/TSPO_original.xlsx', '/path/to/local_results');
```

The original workbook is required to rerun the analysis and is not distributed. The native JASP project is also excluded because it embeds participant-level data. The poster, methods and aggregate findings can be reviewed without those inputs.

Local execution writes an intermediate `analysis.mat` containing participant-level data. Generated outputs should remain local unless reviewed for sharing.
