/*
==========================================================
File: 02_Income_Analysis.sql

Purpose:
Analyze personal loan acceptance across different
customer income segments.
==========================================================
*/

SELECT
    CASE
        WHEN Income < 50 THEN 'Low Income'
        WHEN Income < 100 THEN 'Medium Income'
        ELSE 'High Income'
    END AS IncomeSegment,

    COUNT(ID) AS TotalCustomers,

    SUM(Personal_Loan) AS LoanCustomers,

    ROUND(
        100.0 * SUM(Personal_Loan) / COUNT(ID),
        2
    ) AS AcceptanceRate

FROM Bank_Personal_Loan_Modelling

GROUP BY
    CASE
        WHEN Income < 50 THEN 'Low Income'
        WHEN Income < 100 THEN 'Medium Income'
        ELSE 'High Income'
    END

ORDER BY AcceptanceRate DESC;