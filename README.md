# Goldman Sachs Consumer Finance — Loan Risk & Portfolio Capstone

End-to-end data analytics project (simulated Goldman Sachs Consumer Finance scenario) using **SQL + Power BI + Python (ML)** to analyse loan portfolio health, identify risky segments, and flag potential defaults.

## Quick review (for recruiters)

- **SQL:** [`sql/consumer_finance_analysis.sql`](sql/consumer_finance_analysis.sql) (10 business questions) · [PDF output](sql/sql_capstone.pdf)
- **Dashboard:** [Power BI export (PDF)](power-bi/capstone_powerbi_dashboard.pdf) · [Dashboard notes](reports/Dashboard_Notes.docx)
- **ML notebook:** [`python/Consumer_Finance_Analysis.ipynb`](python/Consumer_Finance_Analysis.ipynb)
- **Reports:** [ML evaluation](reports/Machine%20Learning%20Evaluation%20Report.docx) · [Summary insights](reports/Summary%20Insights%20Report.docx)

## Business problem

Support lending decisions by turning loan data into actionable insights:
- Improve loan approval/risk decisions
- Understand customer risk profiles
- Flag default risk to protect portfolio health and profitability

## Dataset & scope

- 270,299 loan records (demographics, loan details, repayment, region).
- 94,224 loans with final outcomes (**Fully Paid / Charged Off / Default**) used for modelling (80/20 train-test split).
- Raw dataset not included in this repo.

## 1) SQL analysis

Answered 10 business questions (customers by region, outcome distribution, high-risk flags, top states, yearly disbursement trends, loans per customer, interest rates by category/region, purpose-wise default rates, income-band risk, delinquent loans).

📄 [`consumer_finance_analysis.sql`](sql/consumer_finance_analysis.sql) | [`sql_capstone.pdf`](sql/sql_capstone.pdf)

## 2) Power BI dashboard

6-page dashboard: **Portfolio Overview, Customer Risk, Loan Performance by Category, Regional Trends, Repayment & Delinquency, Financial Performance & Forecasting** (KPIs + filters + drill-down analysis).

📄 [Dashboard PDF](power-bi/capstone_powerbi_dashboard.pdf) | [Dashboard notes](reports/Dashboard_Notes.docx)

## 3) Python ML — default risk prediction

- **Model:** HistGradientBoostingClassifier
- **Goal:** flag loans with higher historical repayment risk (decision support)
- **Threshold tuning:**

| Threshold | Precision | Recall | F1 |
|---:|---:|---:|---:|
| 0.15 | 0.268 | 0.784 | 0.400 |
| **0.20 (selected)** | **0.307** | **0.650** | **0.417** |
| 0.25 | 0.350 | 0.493 | 0.409 |
| 0.30 | 0.384 | 0.382 | 0.383 |

- **Result @ 0.20:** ~65% accuracy, **~65% recall** on high-risk loans (2,323 / 3,573 identified), ~31% precision.
- **Top drivers:** interest rate, loan term, issue year, loan grade, loan type, installment, loan amount.

![Confusion matrix](images/loan_risk_confusion_matrix.png)
![Feature importance](images/loan_risk_feature_importance.png)

📄 [Notebook](python/Consumer_Finance_Analysis.ipynb) | [ML Evaluation Report](reports/Machine%20Learning%20Evaluation%20Report.docx) | [Summary Insights](reports/Summary%20Insights%20Report.docx)

## Skills demonstrated

SQL (aggregation, segmentation, risk flags, trends) · Power BI (KPI dashboards, segmentation, storytelling) · Python/pandas/scikit-learn (cleaning, feature prep, model training, threshold tuning, evaluation) · Business insight & risk analysis

## Notes

- Simulated capstone scenario; raw dataset not included.
- Model shows predictive associations from historical outcomes — use as decision support, not as the sole approval rule.

## Author

**Arohi Sharma** — Aspiring Data Analyst  
[LinkedIn](https://www.linkedin.com/in/arohi-sharma-5608713a8) · [GitHub](https://github.com/Aarroohii789)
