# Goldman Sachs Consumer Finance — Loan Risk & Portfolio Capstone

End-to-end data analytics capstone (simulated Goldman Sachs Consumer Finance scenario): SQL analysis, Power BI dashboarding, and Python machine learning to understand loan portfolio health, customer risk, and default patterns.

## Objective

- Improve loan approval/risk decisions with data-driven insights
- Identify customer and loan segments with higher default risk
- Track portfolio, repayment, and regional performance

## What’s included

| Area | Work |
|---|---|
| **SQL** | 10 business questions on customers, approval/default rates, risk flags, repayment, interest rates, categories, income bands, and delinquency |
| **Power BI** | Multi-page dashboard (portfolio overview, customer risk, category performance, regional trends, repayment/delinquency, financial performance) |
| **Python (ML)** | Data prep + loan risk classification (HistGradientBoostingClassifier), threshold tuning, confusion matrix, and feature importance |

## Key results

- **Data scope:** 270,299 loan records; 94,224 loans with final outcomes (Fully Paid / Charged Off / Default) used for modelling.
- **Model:** HistGradientBoostingClassifier (80/20 train-test split).
- **Threshold:** selected **0.20** to improve high-risk recall.
- **Performance (threshold 0.20):** ~65% accuracy, **~65% recall** for high-risk loans (2,323 of 3,573 flagged), ~31% precision for high-risk loans.
- **Top risk drivers (permutation importance):** interest rate, loan term, issue year, loan grade, loan type, installment, loan amount.

> Predicts historical repayment-risk patterns (predictive associations), not causal reasons or approval decisions. Use as decision-support, not alone.

## Repository structure

```text
.
├── sql/
│   ├── consumer_finance_analysis.sql
│   └── sql_capstone.pdf
├── python/
│   └── Consumer_Finance_Analysis.ipynb
├── images/
│   ├── loan_risk_confusion_matrix.png
│   └── loan_risk_feature_importance.png
├── power-bi/
│   └── capstone_powerbi_dashboard.pdf
├── reports/
│   ├── Machine Learning Evaluation Report.docx
│   ├── Summary Insights Report.docx
│   └── Dashboard_Notes.docx
└── docs/
    └── project-brief.md
```

## SQL questions covered

1. Unique customers by region + average income/loan context  
2. Approval/repayment outcome distribution  
3. High default-risk flags (low grade/income + high loan amount)  
4. Top states by repayment performance  
5. Yearly disbursement trends + fast-growing categories  
6. Average loans per customer + repayment history  
7. Average interest rate by category/region  
8. Most common loan purposes and default rates  
9. Income bands vs default/loan patterns  
10. Delinquent/high-risk loans (late payments)

## Files

- SQL: [`sql/consumer_finance_analysis.sql`](sql/consumer_finance_analysis.sql) · [`sql/sql_capstone.pdf`](sql/sql_capstone.pdf)
- Notebook: [`python/Consumer_Finance_Analysis.ipynb`](python/Consumer_Finance_Analysis.ipynb)
- Dashboard: [`power-bi/capstone_powerbi_dashboard.pdf`](power-bi/capstone_powerbi_dashboard.pdf)
- Reports: [`reports/`](reports/)

## Notes

- Capstone/portfolio project (simulated business scenario). Raw dataset not included.
- Large/generated artifacts (`.pkl`, predictions CSV) omitted to keep the repo focused.

## Author

**Arohi Sharma**
