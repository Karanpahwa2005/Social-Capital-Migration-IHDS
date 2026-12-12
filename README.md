# Ties that Bind, or Push Away: Econometric Evidence on Social Capital and Migration

**Karan Pahwa & Aishaani Bajaj**

This repository contains the paper, Stata analysis code, figures, tables, and supporting materials for our Research Seminar project, **“Ties that Bind, or Push Away: Econometric Evidence on Social Capital and Migration.”**

## Overview

This study examines the relationship between household social capital and non-resident household-member status in India using two rounds of the **India Human Development Survey (IHDS)**: IHDS-I (2004–05) and IHDS-II (2011–12).

After cleaning, harmonisation, and cross-wave matching, we construct a balanced panel of **21,114 households**, corresponding to **42,228 household-wave observations**.

Household social capital is measured using a harmonised index reflecting participation in nine types of community and associational organisations.

## Methodology

The empirical analysis includes:

- Pooled linear probability models
- Household fixed-effects models
- First-difference estimation
- Rural–urban heterogeneity analysis
- Alternative social-capital measures
- Baseline social-capital robustness analysis

The household fixed-effects model is used as the preferred specification, allowing the analysis to account for time-invariant differences between households.

## Main Findings

The results indicate a negative association between household social capital and non-resident-member status.

In the preferred household fixed-effects specification, the estimated coefficient on the social-capital index is **−0.0607 (p = 0.003)**. A 0.1-point increase in the social-capital index is therefore associated with approximately a **0.61 percentage-point lower probability** of a household reporting a non-resident member.

The relationship also differs substantially between rural and urban households. The estimated association is small and statistically insignificant among rural households but considerably stronger among urban households. A formal test confirms that the rural and urban coefficients are statistically different (**p = 0.004**).

These results are interpreted as **associations rather than causal effects**.

## Repository Structure

```text
social-capital-migration-ihds/
│
├── paper/
│   └── Final research paper
│
├── code/
│   ├── README.md
│   └── Final_Analysis.do
│
├── figures/
│   ├── Figure1_Social_Capital_By_Wave.png
│   └── Figure2_Migration_By_Wave.png
│
├── tables/
│   ├── Table1_Descriptive_Statistics.csv
│   ├── Table2_Migration_Transitions.csv
│   ├── Table3_Social_Capital_Changes.csv
│   └── FINAL_REGRESSION_RESULTS.txt
│
├── .gitignore
└── README.md
```

## Data

The analysis uses:

- **India Human Development Survey I (IHDS-I), 2004–05**
- **India Human Development Survey II (IHDS-II), 2011–12**

The raw and derived IHDS microdata are **not distributed through this repository**. Researchers wishing to reproduce or extend the analysis should obtain the appropriate IHDS datasets from an authorised source.

The public Stata analysis code begins from the prepared balanced-panel analysis dataset. Intermediate and derived household-level datasets are not included.

## Code

The empirical analysis was conducted in **Stata**.

The `code/Final_Analysis.do` file contains the final analysis used to produce the descriptive statistics, regression models, robustness checks, and figures reported in the paper.

Users wishing to run the analysis should follow the instructions contained in `code/README.md`.

## Authors

**Karan Pahwa — Co-author**  
**Aishaani Bajaj — Co-author**

This research project was completed collaboratively. Both authors contributed to the development of the research project and preparation of the final paper. Authorship of the research paper is shared equally.

## Citation

If referring to this work, please cite:

> Pahwa, K., & Bajaj, A. (2026). *Ties that Bind, or Push Away: Econometric Evidence on Social Capital and Migration*. Research Seminar Term Paper.

## Disclaimer

This project was completed as an academic Research Seminar paper. The empirical findings document associations between organisational social capital and household non-resident-member status and should not be interpreted as establishing causal effects.
