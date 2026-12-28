# Customer Churn & Retention Analysis

## Project Overview
This project analyses customer churn for a telecommunications business using customer contract, service, tenure and billing attributes. The objective is to identify customer segments associated with higher churn and support retention-focused business decisions.

## Project Files
- `data/Telco-Customer-Churn.csv` — original dataset.
- `data/Telco-Customer-Churn_cleaned.csv` — working/cleaned dataset.
- `sql/churn_analysis_queries.sql` — SQL examples for churn analysis.
- `powerbi/customer-churn-dashboard.pbix` — Power BI report.

> **Data quality note:** The uploaded source and cleaned CSV versions both contain 7,043 rows and 11 blank `TotalCharges` values. The cleaned file therefore does not yet resolve those missing values. Validate the treatment before using this dataset for further analysis.

## Analysis Areas
- Overall churn and retention
- Churn by contract type, payment method and internet service
- Tenure cohorts
- Monthly charge bands and customer segments

## Reported Findings — Revalidate Before Use
Earlier project notes report an overall churn rate of 26.54%, month-to-month contract churn of 42.71%, churn among customers with 0–12 months tenure of 47.44%, Fiber optic churn of 41.89%, and Electronic check churn of 45.29%. These figures are recorded project results and should be checked against the final Power BI model and source data before being used in formal reporting or a resume.

## Tools
- SQL
- Microsoft Power BI
- CSV data

## Repository Structure
```text
customer-churn-retention-analysis/
├── data/
│   └── README.md
├── powerbi/
├── sql/
│   └── churn_analysis_queries.sql
└── README.md
```

## Notes
Please verify dataset source attribution and licence before redistributing the CSV files publicly. This repository is a portfolio project; findings are descriptive associations and do not establish causation.
