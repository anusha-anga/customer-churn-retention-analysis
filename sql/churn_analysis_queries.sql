-- Customer Churn & Retention Analysis
-- Generic SQL examples. Adjust boolean/text literals and date/number handling
-- to match the SQL dialect and exact source column definitions.

-- 1. Overall customer count and churn rate
SELECT
    COUNT(*) AS total_customers,
    SUM(CASE WHEN Churn = 'Yes' THEN 1 ELSE 0 END) AS churned_customers,
    100.0 * SUM(CASE WHEN Churn = 'Yes' THEN 1 ELSE 0 END)
        / NULLIF(COUNT(*), 0) AS churn_rate_pct
FROM telco_customer_churn;

-- 2. Churn by contract type
SELECT
    Contract,
    COUNT(*) AS customers,
    SUM(CASE WHEN Churn = 'Yes' THEN 1 ELSE 0 END) AS churned_customers,
    100.0 * SUM(CASE WHEN Churn = 'Yes' THEN 1 ELSE 0 END)
        / NULLIF(COUNT(*), 0) AS churn_rate_pct
FROM telco_customer_churn
GROUP BY Contract
ORDER BY churn_rate_pct DESC;

-- 3. Churn by payment method
SELECT
    PaymentMethod,
    COUNT(*) AS customers,
    100.0 * SUM(CASE WHEN Churn = 'Yes' THEN 1 ELSE 0 END)
        / NULLIF(COUNT(*), 0) AS churn_rate_pct
FROM telco_customer_churn
GROUP BY PaymentMethod
ORDER BY churn_rate_pct DESC;

-- 4. Churn by internet service
SELECT
    InternetService,
    COUNT(*) AS customers,
    100.0 * SUM(CASE WHEN Churn = 'Yes' THEN 1 ELSE 0 END)
        / NULLIF(COUNT(*), 0) AS churn_rate_pct
FROM telco_customer_churn
GROUP BY InternetService
ORDER BY churn_rate_pct DESC;

-- 5. Tenure cohorts (adjust boundaries if your analysis uses different bands)
SELECT
    CASE
        WHEN tenure <= 12 THEN '0-12 months'
        WHEN tenure <= 24 THEN '13-24 months'
        WHEN tenure <= 48 THEN '25-48 months'
        ELSE '49+ months'
    END AS tenure_cohort,
    COUNT(*) AS customers,
    100.0 * SUM(CASE WHEN Churn = 'Yes' THEN 1 ELSE 0 END)
        / NULLIF(COUNT(*), 0) AS churn_rate_pct
FROM telco_customer_churn
GROUP BY
    CASE
        WHEN tenure <= 12 THEN '0-12 months'
        WHEN tenure <= 24 THEN '13-24 months'
        WHEN tenure <= 48 THEN '25-48 months'
        ELSE '49+ months'
    END
ORDER BY MIN(tenure);

-- 6. Monthly charge bands
SELECT
    CASE
        WHEN MonthlyCharges < 35 THEN 'Below 35'
        WHEN MonthlyCharges < 70 THEN '35-69.99'
        WHEN MonthlyCharges < 100 THEN '70-99.99'
        ELSE '100+'
    END AS monthly_charge_band,
    COUNT(*) AS customers,
    100.0 * SUM(CASE WHEN Churn = 'Yes' THEN 1 ELSE 0 END)
        / NULLIF(COUNT(*), 0) AS churn_rate_pct
FROM telco_customer_churn
GROUP BY
    CASE
        WHEN MonthlyCharges < 35 THEN 'Below 35'
        WHEN MonthlyCharges < 70 THEN '35-69.99'
        WHEN MonthlyCharges < 100 THEN '70-99.99'
        ELSE '100+'
    END;

-- 7. Combined early-tenure / higher-charge segment
SELECT
    COUNT(*) AS customers,
    SUM(CASE WHEN Churn = 'Yes' THEN 1 ELSE 0 END) AS churned_customers,
    100.0 * SUM(CASE WHEN Churn = 'Yes' THEN 1 ELSE 0 END)
        / NULLIF(COUNT(*), 0) AS churn_rate_pct
FROM telco_customer_churn
WHERE tenure BETWEEN 0 AND 12
  AND MonthlyCharges >= 70
  AND MonthlyCharges < 100;
