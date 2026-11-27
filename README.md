# TCAS65 Round 3: When did previous graduates finish school?

A concise statistical analysis using Base R and official TCAS65 Round 3 applicant data.

## Key finding

**74.43% of applicants who had graduated before the current cohort graduated just one academic year earlier.**

| Graduation group | Applicants |
|---|---:|
| Current cohort (2564) | 85,187 |
| One year earlier (2563) | 19,949 |
| Two years earlier (2562) | 4,220 |
| Before 2562 | 2,634 |
| Total | 111,990 |

Of 26,803 previous graduates, 19,949 graduated one year earlier. The share is calculated as 19,949 / 26,803 × 100.

![TCAS65 Round 3 chart](tcas65_reapplicants.png)

## Method

The R script uses vector filtering, aggregation and percentage calculations to compare graduation cohorts. Base R generates the chart without external packages.

Run from the repository root:

```sh
Rscript tcas65_reapplicants.R
```

## Interpretation

The largest group of previous graduates in TCAS65 Round 3 had finished school one academic year before the current cohort. This suggests a useful starting audience for guidance aimed at applicants from previous years. Graduation year alone cannot establish whether an applicant previously enrolled in university or withdrew from a program.

## Data source

[myTCAS — TCAS65 Round 3 statistics, announced 13 May 2022, p. 2](https://assets.mytcas.com/d/TCAS65-demo-round-3-action-17may65.pdf).
