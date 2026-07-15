/*
==========================================================
File: 01_Executive_Overview.sql

Purpose:
Calculate the main KPIs used in the Executive Overview
dashboard page.
==========================================================
*/

SELECT
    COUNT(ID) AS TotalCustomers,
    SUM(Personal_Loan) AS LoanCustomers,
    ROUND(
        100.0 * SUM(Personal_Loan) / COUNT(ID),
        2
    ) AS LoanAcceptanceRate,
    ROUND(
        AVG(Income),
        2
    ) AS AvgIncome,
    ROUND(
        AVG(Mortgage),
        2
    ) AS AvgMortgage
FROM Bank_Personal_Loan_Modelling;