/*
==========================================================
File: 04_Family_Analysis.sql

Purpose:
Analyze personal loan acceptance across different
family sizes.
==========================================================
*/

SELECT
    Family AS FamilySize,

    COUNT(ID) AS TotalCustomers,

    SUM(Personal_Loan) AS LoanCustomers,

    ROUND(
        100.0 * SUM(Personal_Loan) / COUNT(ID),
        2
    ) AS AcceptanceRate

FROM Bank_Personal_Loan_Modelling

GROUP BY
    Family

ORDER BY
    AcceptanceRate DESC;