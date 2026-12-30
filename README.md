# Life Insurance Valuation Model

An Excel-based actuarial valuation model that calculates term insurance, whole-life insurance, life annuity values, prospective reserves, sensitivity results, and mortality-model fit outputs.

This project is an educational portfolio case study. It is not a production pricing system, solvency calculation, regulatory valuation, or source of financial advice.

## Contents

- [`Life Insurance Valuation Model.xlsx`](Life%20Insurance%20Valuation%20Model.xlsx) - interactive actuarial model
- [`Life_Insurance_Valuation_Project_Report.pdf`](Life_Insurance_Valuation_Project_Report.pdf) - project overview and methodology
- [`R_Validation/`](R_Validation) - independent R cross-validation script and test data

## Workbook

The workbook contains ten sheets:

| Sheet | Purpose |
|---|---|
| `Dashboard` | Main assumptions and headline outputs |
| `Mortality_Data` | Assured-life and annuitant mortality inputs |
| `Makeham_Model` | Parametric Makeham mortality fit |
| `Life_Table` | Life-table calculations |
| `Term_Insurance` | Term insurance present values and annual net premiums |
| `Whole_Life` | Whole-life insurance present values and annual net premiums |
| `Annuities` | Immediate and due annuity values |
| `Reserves` | Prospective term insurance reserves |
| `Sensitivity` | Interest-rate and mortality-multiplier sensitivity |
| `Validation` | Workbook consistency and calculation checks |

## Saved Dashboard Assumptions

| Input | Saved value |
|---|---:|
| Entry age | 30 |
| Policy term | 20 years |
| Sum assured | Rs 1,000,000 |
| Annual annuity payment | Rs 100,000 |
| Annual effective interest rate | 6% |
| Insurance mortality basis | Table |
| Reserve duration | 5 years |
| Mortality multiplier | 1.0 |

### Saved Valuation Outputs

| Output | Saved value |
|---|---:|
| Term insurance annual net premium | Rs 1,548.39 |
| Term insurance single premium | Rs 18,635.30 |
| Whole-life annual net premium | Rs 5,244.32 |
| Whole-life single premium | Rs 84,793.51 |
| Annuity-immediate single premium | Rs 1,547,721.14 |
| Annuity-due single premium | Rs 1,647,721.14 |
| Prospective reserve at 5 years | Rs 3,371.51 |

## Methodology

- **Term insurance:** Discounts expected death benefits over the selected policy term and applies the equivalence principle to derive the annual net premium.
- **Whole-life insurance:** Applies the same equivalence principle over the modelled lifetime.
- **Annuities:** Uses the annuitant mortality basis to calculate annuity-immediate and annuity-due factors.
- **Reserves:** Calculates prospective reserves as the present value of future benefits less the present value of future premiums.
- **Mortality modelling:** Fits a Makeham mortality curve to assured-life rates for ages 30-85.

The Makeham fit uses:

```text
mu(x) = A + Bc^x
A = 0.000205195557
B = 0.0000396312399
c = 1.09612162
```

## Independent R Validation

The R script recomputes term premiums, whole-life premiums, reserves, and annuity values with annual loops and compares them with the saved Excel results.

Run it from the repository root:

```bash
cd R_Validation
Rscript validation.R
```

The script covers:

- Base assumptions
- A young, short-term case
- An older, long-term case
- A zero-interest-rate case
- A Makeham-mortality case

Five test scenarios are included for independent R cross-validation. The results can be verified by running the supplied R script, with the largest reported difference no greater than Rs 0.00000001.

## Requirements

- Microsoft Excel with formula recalculation enabled
- R 4.x or later for the optional independent validation

## Assumptions and Limitations

- Results depend on the included mortality tables, interest rate, timing conventions, and model assumptions.
- The Makeham fit is an approximation and may differ from the underlying mortality table.
- Reserve timing is defined at the start of year `t + 1`, before that year's premium is paid.
- The raw mortality data source and license were not documented. Confirm permission and provenance before redistributing the CSV files outside this project.
