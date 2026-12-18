# Input data

Participant-level data are not distributed. Place the original TSPO workbook at `data/TSPO_original.xlsx` locally, or pass its path to `run_analysis(dataFile, outputDir)`.

The analysis expects the original workbook layout: headers start in row 2, 72 data rows and 32 columns. It uses age, sex, genotype, and left/right PET and volume measurements. The two exclusions are defined in the MATLAB source.
