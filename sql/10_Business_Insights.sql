/*
==========================================================
File: 10_Business_Insights.sql

Purpose:
Generate a business summary by comparing loan acceptance
rates across the key customer segments identified during
the analysis.
==========================================================
*/

-- Income Segment Analysis
SELECT
    'Income Segment' AS Driver,
    CASE
        WHEN Income < 50 THEN 'Low Income'
        WHEN Income < 100 THEN 'Medium Income'
        ELSE 'High Income'
    END AS Segment,
    ROUND(100.0 * SUM(Personal_Loan) / COUNT(ID), 2) AS AcceptanceRate
FROM Bank_Personal_Loan_Modelling
GROUP BY
    CASE
        WHEN Income < 50 THEN 'Low Income'
        WHEN Income < 100 THEN 'Medium Income'
        ELSE 'High Income'
    END

UNION ALL

-- Education Analysis
SELECT
    'Education Level',
    CASE
        WHEN Education = 1 THEN 'Undergraduate'
        WHEN Education = 2 THEN 'Graduate'
        WHEN Education = 3 THEN 'Professional'
    END,
    ROUND(100.0 * SUM(Personal_Loan) / COUNT(ID), 2)
FROM Bank_Personal_Loan_Modelling
GROUP BY Education

UNION ALL

-- CD Account Analysis
SELECT
    'CD Account',
    CASE
        WHEN CD_Account = 1 THEN 'Has CD Account'
        ELSE 'No CD Account'
    END,
    ROUND(100.0 * SUM(Personal_Loan) / COUNT(ID), 2)
FROM Bank_Personal_Loan_Modelling
GROUP BY CD_Account

UNION ALL

-- Securities Account Analysis
SELECT
    'Securities Account',
    CASE
        WHEN Securities_Account = 1 THEN 'Has Securities Account'
        ELSE 'No Securities Account'
    END,
    ROUND(100.0 * SUM(Personal_Loan) / COUNT(ID), 2)
FROM Bank_Personal_Loan_Modelling
GROUP BY Securities_Account

UNION ALL

-- Online Banking Analysis
SELECT
    'Online Banking',
    CASE
        WHEN Online = 1 THEN 'Online Banking User'
        ELSE 'Non-Online User'
    END,
    ROUND(100.0 * SUM(Personal_Loan) / COUNT(ID), 2)
FROM Bank_Personal_Loan_Modelling
GROUP BY Online

UNION ALL

-- Credit Card Analysis
SELECT
    'Credit Card',
    CASE
        WHEN CreditCard = 1 THEN 'Has Credit Card'
        ELSE 'No Credit Card'
    END,
    ROUND(100.0 * SUM(Personal_Loan) / COUNT(ID), 2)
FROM Bank_Personal_Loan_Modelling
GROUP BY CreditCard

ORDER BY Driver, AcceptanceRate DESC;