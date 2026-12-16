USE finbank;
SELECT table_name, column_name
FROM information_schema.columns
WHERE table_schema = 'finbank'
  AND (column_name LIKE '%credit%'
    OR column_name LIKE '%score%'
    OR column_name LIKE '%fico%');
    
 
SELECT
    region,
    COUNT(DISTINCT customer_id)        AS unique_customers,
    ROUND(AVG(annual_inc), 0)          AS avg_annual_income,
    ROUND(AVG(loan_amount), 0)         AS avg_loan_amount,
    ROUND(100 * SUM(is_default) / COUNT(*), 2) AS default_rate_pct
FROM loan_full
GROUP BY region
ORDER BY unique_customers DESC;   


USE finbank;
SELECT loan_status, COUNT(*) AS loans,
       ROUND(100 * COUNT(*) / SUM(COUNT(*)) OVER (), 2) AS pct_of_loans
FROM loan_full
GROUP BY loan_status
ORDER BY loans DESC;



USE finbank;
WITH flagged AS (
  SELECT loan_id, grade, annual_inc, loan_amount, is_default,
         (grade IN ('E','F','G')) + (annual_inc < 40000) + (loan_amount > 20000) AS risk_flags
  FROM loan_full
)
SELECT risk_flags, COUNT(*) AS loans,
       ROUND(100 * AVG(is_default), 2) AS default_rate_pct
FROM flagged
GROUP BY risk_flags
ORDER BY risk_flags;

SELECT loan_id, state, grade, annual_inc, loan_amount, loan_status
FROM loan_full
WHERE grade IN ('E','F','G') AND annual_inc < 40000 AND loan_amount > 20000
ORDER BY loan_amount DESC
LIMIT 20;



USE finbank;
SELECT state,
       COUNT(*) AS total_loans,
       ROUND(100 * SUM(loan_status = 'Fully Paid')
             / SUM(loan_status IN ('Fully Paid','Charged Off','Default')), 2) AS repayment_success_pct,
       ROUND(AVG(loan_amount), 0) AS avg_loan_amount
FROM loan_full
GROUP BY state
HAVING COUNT(*) >= 1000
ORDER BY repayment_success_pct DESC
LIMIT 5;



USE finbank;
SELECT issue_year, COUNT(*) AS loans_issued, SUM(loan_amount) AS total_amount
FROM loan_full
GROUP BY issue_year
ORDER BY issue_year;

WITH p AS (
  SELECT purpose, COUNT(*) AS total_loans,
         SUM(CASE WHEN issue_year = 2015 THEN loan_amount ELSE 0 END) AS amt_2015,
         SUM(CASE WHEN issue_year = 2019 THEN loan_amount ELSE 0 END) AS amt_2019
  FROM loan_full
  GROUP BY purpose
  HAVING COUNT(*) >= 1000
)
SELECT purpose, total_loans, amt_2015, amt_2019,
       ROUND(100 * (amt_2019 - amt_2015) / NULLIF(amt_2015, 0), 1) AS growth_pct_2015_to_2019
FROM p
ORDER BY growth_pct_2015_to_2019 DESC;



USE finbank;
SELECT COUNT(*) AS total_loans,
       COUNT(DISTINCT customer_id) AS customers,
       ROUND(COUNT(*) / COUNT(DISTINCT customer_id), 2) AS avg_loans_per_customer
FROM loan_full;

SELECT loan_status, COUNT(*) AS loans,
       ROUND(100 * COUNT(*) / SUM(COUNT(*)) OVER (), 2) AS pct_of_loans
FROM loan_full
GROUP BY loan_status
ORDER BY loans DESC;


USE finbank;
SELECT purpose, ROUND(100 * AVG(int_rate), 2) AS avg_int_rate_pct, COUNT(*) AS loans
FROM loan_full
GROUP BY purpose
ORDER BY avg_int_rate_pct DESC;

SELECT region, ROUND(100 * AVG(int_rate), 2) AS avg_int_rate_pct, COUNT(*) AS loans
FROM loan_full
GROUP BY region
ORDER BY avg_int_rate_pct DESC;

SELECT purpose, region, ROUND(100 * AVG(int_rate), 2) AS avg_int_rate_pct, COUNT(*) AS loans
FROM loan_full
GROUP BY purpose, region
ORDER BY purpose, region;


USE finbank;
SELECT purpose,
       COUNT(*) AS loans,
       SUM(is_default) AS defaults,
       ROUND(100 * SUM(is_default) / COUNT(*), 2) AS default_rate_pct,
       ROUND(100 * SUM(is_default)
             / SUM(loan_status IN ('Fully Paid','Charged Off','Default')), 2) AS default_rate_resolved_pct
FROM loan_full
GROUP BY purpose
ORDER BY loans DESC;



USE finbank;
SELECT CASE WHEN annual_inc < 30000  THEN '1. Under 30K'
            WHEN annual_inc < 60000  THEN '2. 30K-60K'
            WHEN annual_inc < 100000 THEN '3. 60K-100K'
            ELSE '4. 100K+' END AS income_band,
       COUNT(*) AS loans,
       ROUND(AVG(loan_amount), 0) AS avg_loan_amount,
       ROUND(100 * SUM(is_default) / COUNT(*), 2) AS default_rate_pct
FROM loan_full
GROUP BY income_band
ORDER BY income_band;



USE finbank;
SELECT table_name, column_name
FROM information_schema.columns
WHERE table_schema = 'finbank'
  AND (column_name LIKE '%miss%' OR column_name LIKE '%delinq%'
    OR column_name LIKE '%late%' OR column_name LIKE '%pay%' OR column_name LIKE '%pymnt%');

SELECT loan_id, state, grade, loan_amount, loan_status
FROM loan_full
WHERE loan_status = 'Late (31-120 days)'
ORDER BY loan_amount DESC
LIMIT 20;

USE finbank;

SELECT
    region,
    COUNT(DISTINCT customer_id) AS unique_customers,
    ROUND(AVG(annual_inc), 0) AS avg_annual_income,
    ROUND(AVG(loan_amount), 0) AS avg_loan_amount,
    ROUND(100 * SUM(is_default) / COUNT(*), 2) AS default_rate_pct
FROM loan_full
GROUP BY region
ORDER BY unique_customers DESC;



USE finbank;

WITH flagged AS (
  SELECT loan_id, grade, annual_inc, loan_amount, is_default,
         (grade IN ('E','F','G')) + (annual_inc < 40000) + (loan_amount > 20000) AS risk_flags
  FROM loan_full
)
SELECT risk_flags, COUNT(*) AS loans,
       ROUND(100 * AVG(is_default), 2) AS default_rate_pct
FROM flagged
GROUP BY risk_flags
ORDER BY risk_flags;