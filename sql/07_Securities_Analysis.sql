/*
==========================================================
File: 07_Securities_Analysis.sql

Purpose:
Analyze personal loan acceptance based on whether
customers have a Securities Account.
==========================================================
*/

SELECT
    CASE
        WHEN Securities_Account = 1 THEN 'Has Securities Account'
        ELSE 'No Securities Account'
    END AS SecuritiesAccountStatus,

    COUNT(ID) AS TotalCustomers,

    SUM(Personal_Loan) AS LoanCustomers,

    ROUND(
        100.0 * SUM(Personal_Loan) / COUNT(ID),
        2
    ) AS AcceptanceRate

FROM Bank_Personal_Loan_Modelling

GROUP BY
    CASE
        WHEN Securities_Account = 1 THEN 'Has Securities Account'
        ELSE 'No Securities Account'
    END

ORDER BY
    AcceptanceRate DESC;