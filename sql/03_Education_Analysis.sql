/*
==========================================================
File: 03_Education_Analysis.sql

Purpose:
Analyze personal loan acceptance across different
education levels.
==========================================================
*/

SELECT
    CASE
        WHEN Education = 1 THEN 'Undergraduate'
        WHEN Education = 2 THEN 'Graduate'
        WHEN Education = 3 THEN 'Professional'
    END AS EducationLevel,

    COUNT(ID) AS TotalCustomers,

    SUM(Personal_Loan) AS LoanCustomers,

    ROUND(
        100.0 * SUM(Personal_Loan) / COUNT(ID),
        2
    ) AS AcceptanceRate

FROM Bank_Personal_Loan_Modelling

GROUP BY
    CASE
        WHEN Education = 1 THEN 'Undergraduate'
        WHEN Education = 2 THEN 'Graduate'
        WHEN Education = 3 THEN 'Professional'
    END

ORDER BY AcceptanceRate DESC;