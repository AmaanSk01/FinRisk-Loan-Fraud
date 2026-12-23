-- FinRisk loan default & fraud-risk analysis
-- Author: Amaan Shaikh | Portfolio/demo project
-- Data: 8,500 simulated loans only. No real customer, bank or employer data.
-- Assumes a demo table: loans(loan_id, credit_band, loan_purpose, loan_amount,
--   interest_rate, term_months, income_band, risk_score, defaulted, fraud_flag)

-- 1) Data-quality checks
SELECT
    COUNT(*) AS loan_count,
    COUNT(DISTINCT loan_id) AS distinct_loans,
    SUM(CASE WHEN loan_amount IS NULL OR loan_amount <= 0 THEN 1 ELSE 0 END) AS invalid_amounts,
    SUM(CASE WHEN risk_score NOT BETWEEN 0 AND 100 THEN 1 ELSE 0 END) AS invalid_risk_scores
FROM loans;

-- 2) Portfolio summary with explicit denominators
SELECT
    COUNT(*) AS simulated_loans,
    SUM(loan_amount) AS simulated_exposure,
    AVG(loan_amount) AS average_loan_amount,
    100.0 * AVG(defaulted) AS default_rate_pct,
    100.0 * AVG(fraud_flag) AS fraud_review_flag_rate_pct
FROM loans;

-- 3) Default and fraud-review rates by credit band and purpose
SELECT
    credit_band,
    loan_purpose,
    COUNT(*) AS loans,
    SUM(loan_amount) AS exposure,
    100.0 * AVG(defaulted) AS default_rate_pct,
    100.0 * AVG(fraud_flag) AS fraud_review_flag_rate_pct,
    AVG(risk_score) AS average_risk_score
FROM loans
GROUP BY credit_band, loan_purpose
HAVING COUNT(*) >= 30
ORDER BY default_rate_pct DESC;

-- 4) Risk-score deciles: is the simulated score rank-ordering defaults?
WITH scored AS (
    SELECT *, NTILE(10) OVER (ORDER BY risk_score) AS risk_decile FROM loans
)
SELECT
    risk_decile,
    COUNT(*) AS loans,
    MIN(risk_score) AS min_score,
    MAX(risk_score) AS max_score,
    100.0 * AVG(defaulted) AS default_rate_pct
FROM scored
GROUP BY risk_decile
ORDER BY risk_decile;

-- 5) Approval-threshold simulator (scenario analysis on demo data)
SELECT
    threshold,
    COUNT(*) AS assessed,
    SUM(CASE WHEN risk_score <= threshold THEN 1 ELSE 0 END) AS approved,
    100.0 * AVG(CASE WHEN risk_score <= threshold THEN defaulted END)
        AS default_rate_among_approved_pct
FROM loans
CROSS JOIN (SELECT 40 AS threshold UNION ALL SELECT 55 UNION ALL SELECT 65 UNION ALL SELECT 80) t
GROUP BY threshold
ORDER BY threshold;

-- 6) Review queue: high risk plus fraud flag (flags are not proof of fraud)
SELECT loan_id, credit_band, loan_purpose, loan_amount, risk_score
FROM loans
WHERE fraud_flag = 1 AND risk_score >= 70
ORDER BY risk_score DESC, loan_amount DESC
LIMIT 100;
