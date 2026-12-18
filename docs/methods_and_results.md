# Methods and results

## Study question and materials

The group coursework examines regional TSPO PET laterality in healthy participants. The inputs consist of left/right regional PET distribution-volume measurements (Vt), corresponding regional brain volumes, age, sex and TSPO binding genotype (HAB or MAB).

The seven regions are the thalamus, putamen, cerebellum, and occipital, temporal, parietal and frontal lobes. The poster describes 72 initial participants. Two data rows were excluded in the saved analysis, leaving 70 for the numerical summaries.

The original analysis materials include MATLAB scripts, a saved JASP analysis and the final poster. The public repository provides the poster, MATLAB entry point, methods and aggregate regional findings. It does not contain participant-level inputs or the native JASP file.

## Laterality indices

For each region, the functional laterality index is:

```text
LI_PET = (Vt_left - Vt_right) / (Vt_left + Vt_right)
```

Structural laterality is defined analogously using regional volumes:

```text
LI_volume = (Volume_left - Volume_right) / (Volume_left + Volume_right)
```

Positive values indicate a larger left-side value; negative values indicate a larger right-side value. The published MATLAB entry point uses fractional indices consistently.

## Statistical analysis

| Question | Method |
| --- | --- |
| Does regional PET laterality differ from zero? | One-sample t tests and Wilcoxon signed-rank tests |
| Are structural and functional laterality associated? | Spearman correlation for each corresponding regional pair |
| Are demographic or binding-genotype variables associated with PET laterality? | Gaussian models with age, sex and genotype |
| How are multiple comparisons addressed? | Benjamini–Hochberg false discovery rate adjustment within each test family |

The coursework's selected primary test is the t test for the parietal region and the Wilcoxon test for the other six regions. The code also exports both complete test families. The selected tests should not be interpreted as a uniform rule based solely on normality.

The Wilcoxon approximation includes continuity correction to align with the saved JASP results. Small numerical differences can arise because JASP stores inputs rounded to six decimal places, while MATLAB reads the original workbook precision.

## Aggregate results

[Regional summary CSV](../results/regional_summary.csv) contains one row per brain region, not one row per participant.

- All seven selected primary tests have Benjamini–Hochberg adjusted q values above 0.05.
- No corresponding-region structural–functional correlation is significant after correction.
- No regional overall covariate model is significant at the 0.05 level; the individual age, sex and genotype coefficients are also not significant.

For the parietal region, the selected t-test p value is approximately 0.066. The alternative Wilcoxon test has an unadjusted p value of approximately 0.047, but its adjusted q value is approximately 0.267 across the seven regional Wilcoxon comparisons. It therefore does not support a corrected significant regional effect.

### CSV column definitions

- `region`, `n`: brain region and analysis sample size.
- `mean_LI`: group mean PET laterality index, on the fractional scale.
- `historical_primary_test`: selected coursework test (`t` or `wilcoxon`).
- `primary_p`, `primary_q_BH`: raw p value and adjusted q value for the selected primary test.
- `structure_function_rho`: Spearman correlation between regional PET and volume laterality.
- `structure_function_p`, `structure_function_q_BH`: raw and adjusted association significance.
- `glm_overall_p`: overall p value for the regional Gaussian covariate model; this column is unadjusted.

## Conclusions and limitations

The final poster reports no significant group-level PET lateralization, no structural–functional association, and no effect of age, sex or binding genotype on PET asymmetry. It interprets those findings as supporting the pooling of hemispheres in healthy participants.

The results provide no robust evidence of regional TSPO PET asymmetry in this cohort. Failure to detect asymmetry is not proof of hemispheric equivalence, and the findings do not establish a general clinical recommendation.

The poster identifies small subgroups and unavailable handedness information as limitations. Its parietal subgroup patterns are exploratory. Proposed next steps include studying pathological populations, improving subgroup balance, and collecting motor/language dominance information.

## Reproducibility

The poster is preserved unchanged. The numerical summaries use the original workbook precision and the documented 70-participant analysis sample. The MATLAB entry point implements the reported regional analyses using a consistent sign convention; the original participant-level workbook is required to rerun it.

No new numerical analysis was performed for this documentation update.
