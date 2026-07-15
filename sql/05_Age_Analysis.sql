/*
==========================================================
File: 05_Age_Analysis.sql

Purpose:
Analyze personal loan acceptance across different
age groups.
==========================================================
*/

SELECT
    CASE
        WHEN Age < 30 THEN 'Under 30'
        WHEN Age BETWEEN 30 AND 39 THEN '30-39'
        WHEN Age BETWEEN 40 AND 49 THEN '40-49'
        WHEN Age BETWEEN 50 AND 59 THEN '50-59'
        ELSE '60+'
    END AS AgeGroup,

    COUNT(ID) AS TotalCustomers,

    SUM(Personal_Loan) AS LoanCustomers,

    ROUND(
        100.0 * SUM(Personal_Loan) / COUNT(ID),
        2
    ) AS AcceptanceRate

FROM Bank_Personal_Loan_Modelling

GROUP BY
    CASE
        WHEN Age < 30 THEN 'Under 30'
        WHEN Age BETWEEN 30 AND 39 THEN '30-39'
        WHEN Age BETWEEN 40 AND 49 THEN '40-49'
        WHEN Age BETWEEN 50 AND 59 THEN '50-59'
        ELSE '60+'
    END

ORDER BY
    AcceptanceRate DESC;