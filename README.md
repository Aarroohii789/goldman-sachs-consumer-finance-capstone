# Goldman Sachs Consumer Finance — Loan Risk & Portfolio Capstone

End-to-end data analytics capstone (simulated Goldman Sachs Consumer Finance scenario) combining **SQL**, **Power BI**, and **Python (Machine Learning)** to analyse loan portfolio health, customer risk, and default patterns.

## Business problem

Goldman Sachs Consumer Finance needs data-driven support to:
- Improve loan approval and risk decisions
- Understand customer risk profiles
- Predict/flag default risk to protect portfolio health and profitability

## Dataset & scope

- **Dataset:** customer demographics, loan applications/approvals, repayment performance, and regional data (raw dataset not included in this repo).
- **Scale:** 270,299 loan records total.
- **Modelling set:** 94,224 loans with a final outcome (**Fully Paid / Charged Off / Default**) used for the risk model (80/20 train-test split).

## 1) SQL analysis (`sql/`)

SQL queries answer 10 business questions:

1. Unique customers by region with average annual income / loan amount and default rate
2. Loan status distribution (approval/repayment outcomes)
3. High default-risk flags (low grade + lower income + higher loan amount)
4. Top states by repayment success (with minimum volume filter) and avg loan amount
5. Yearly disbursement trends and fastest-growing loan purposes (2015–2019 growth)
6. Average loans per customer and repayment-history summary
7. Average interest rate by loan purpose and by region
8. Most common loan purposes and their default rates
9. Income bands vs loan amount and default rate
10. Delinquent/high-risk loans (e.g., Late 31–120 days)

**Files:** [`sql/consumer_finance_analysis.sql`](sql/consumer_finance_analysis.sql) · [`sql/sql_capstone.pdf`](sql/sql_capstone.pdf)

## 2) Power BI dashboard (`power-bi/`)

Multi-page dashboard covering:
- **Loan Portfolio Overview** — total loans/amount, avg loan size, approval/default rates, trends
- **Customer Risk Analysis** — credit/income risk segmentation, high-risk customers, repayment rate
- **Loan Performance by Category** — volume, interest rate, default rate by loan type/purpose
- **Regional Loan Trends** — state/region approval vs default, growth, high-risk regions
- **Loan Repayment & Delinquency** — repayment rate, delinquency %, time to repayment, late-payment spikes
- **Financial Performance & Forecasting** — revenue/interest income, NPL ratio, portfolio stability

**Files:** [`power-bi/capstone_powerbi_dashboard.pdf`](power-bi/capstone_powerbi_dashboard.pdf) · [`reports/Dashboard_Notes.docx`](reports/Dashboard_Notes.docx)

## 3) Python ML — loan risk prediction (`python/`)

Built a classification model to flag loans with higher historical repayment risk.

- **Model:** `HistGradientBoostingClassifier`
- **Target:** high-risk vs fully paid (from final loan outcomes)
- **Features used (examples):** loan amount, funded amount, term, interest rate, installment, grade, employment length, home ownership, annual income, verification status, purpose, DTI, delinquency, inquiries, open accounts, revolving balance/utilisation, total accounts, loan type, issue year.
- **Threshold tuning (test set):**

| Threshold | Precision | Recall | F1 |
|---:|---:|---:|---:|
| 0.15 | 0.268 | 0.784 | 0.400 |
| 0.20 | 0.307 | 0.650 | 0.417 |
| 0.25 | 0.350 | 0.493 | 0.409 |
| 0.30 | 0.384 | 0.382 | 0.383 |

- **Selected threshold:** **0.20** (better balance for catching high-risk loans)
- **Result (threshold 0.20):** ~65% accuracy, **~65% recall** for high-risk loans (2,323 of 3,573 flagged), ~31% precision (false positives expected).

### Model visuals

![Confusion matrix](images/loan_risk_confusion_matrix.png)

![Feature importance](images/loan_risk_feature_importance.png)

**Top drivers (permutation importance):** interest rate, loan term, issue year, loan grade, loan type, installment, loan amount.

**Files:** [`python/Consumer_Finance_Analysis.ipynb`](python/Consumer_Finance_Analysis.ipynb) · [`reports/Machine Learning Evaluation Report.docx`](reports/Machine%20Learning%20Evaluation%20Report.docx) · [`reports/Summary Insights Report.docx`](reports/Summary%20Insights%20Report.docx)

## Repository structure

```text
.
├── sql/                 # SQL queries + PDF output
├── python/              # ML notebook
├── images/              # Model charts
├── power-bi/            # Dashboard export (PDF)
├── reports/             # ML evaluation, summary insights, dashboard notes
└── docs/                # Project brief
```

## Notes / limitations

- Capstone/portfolio project using a **simulated** business scenario; raw dataset not included.
- The model predicts **historical repayment-risk patterns** (predictive associations), not causal reasons or loan-approval decisions. It should be used as decision support, not alone.
- Large/generated artifacts (`.pkl`, predictions CSV) omitted to keep the repo focused.

## Author

**Arohi Sharma** — Data Analyst  
LinkedIn: https://www.linkedin.com/in/arohi-sharma-5608713a8
