/*
==========================================================
File: 09_Credit_Card_Analysis.sql

Purpose:
Analyze personal loan acceptance based on customers'
credit card ownership.
==========================================================
*/

SELECT
    CASE
        WHEN CreditCard = 1 THEN 'Has Credit Card'
        ELSE 'No Credit Card'
    END AS CreditCardStatus,

    COUNT(ID) AS TotalCustomers,

    SUM(Personal_Loan) AS LoanCustomers,

    ROUND(
        100.0 * SUM(Personal_Loan) / COUNT(ID),
        2
    ) AS AcceptanceRate

FROM Bank_Personal_Loan_Modelling

GROUP BY
    CASE
        WHEN CreditCard = 1 THEN 'Has Credit Card'
        ELSE 'No Credit Card'
    END

ORDER BY
    AcceptanceRate DESC;