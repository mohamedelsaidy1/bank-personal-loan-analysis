/*
==========================================================
File: 06_CD_Account_Analysis.sql

Purpose:
Analyze personal loan acceptance based on whether
customers hold a Certificate of Deposit (CD) Account.
==========================================================
*/

SELECT
    CASE
        WHEN CD_Account = 1 THEN 'Has CD Account'
        ELSE 'No CD Account'
    END AS CDAccountStatus,

    COUNT(ID) AS TotalCustomers,

    SUM(Personal_Loan) AS LoanCustomers,

    ROUND(
        100.0 * SUM(Personal_Loan) / COUNT(ID),
        2
    ) AS AcceptanceRate

FROM Bank_Personal_Loan_Modelling

GROUP BY
    CASE
        WHEN CD_Account = 1 THEN 'Has CD Account'
        ELSE 'No CD Account'
    END

ORDER BY
    AcceptanceRate DESC;