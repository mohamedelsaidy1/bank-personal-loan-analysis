/*
==========================================================
File: 08_Online_Banking_Analysis.sql

Purpose:
Analyze personal loan acceptance based on customers'
online banking usage.
==========================================================
*/

SELECT
    CASE
        WHEN Online = 1 THEN 'Online Banking User'
        ELSE 'Non-Online User'
    END AS OnlineBankingStatus,

    COUNT(ID) AS TotalCustomers,

    SUM(Personal_Loan) AS LoanCustomers,

    ROUND(
        100.0 * SUM(Personal_Loan) / COUNT(ID),
        2
    ) AS AcceptanceRate

FROM Bank_Personal_Loan_Modelling

GROUP BY
    CASE
        WHEN Online = 1 THEN 'Online Banking User'
        ELSE 'Non-Online User'
    END

ORDER BY
    AcceptanceRate DESC;