/*
Project: Mortgage Operations Analytics
Component: Data Quality Assessment
Purpose: Validate data completeness, uniqueness,
         referential integrity and business consistency.
Dataset: Synthetic mortgage operations data.
*/

USE MortgageOperationsTraining;
GO

SET NOCOUNT ON;

-- 1. Application data completeness

SELECT
    COUNT(*) AS TotalApplications,
    COUNT(*) - COUNT(CreditScore) AS MissingCreditScores,
    COUNT(*) - COUNT(DebtToIncomePct) AS MissingDTI,
    COUNT(*) - COUNT(LoanAmount) AS MissingLoanAmounts,
    COUNT(*) - COUNT(PropertyValue) AS MissingPropertyValues,
    CAST(
        100.0 * (COUNT(*) - COUNT(CreditScore))
        / NULLIF(COUNT(*), 0)
        AS DECIMAL(10,2)
    ) AS MissingCreditScorePct
FROM dbo.Applications;


-- 2. Duplicate application identifiers

SELECT
    ApplicationID,
    COUNT(*) AS DuplicateCount
FROM dbo.Applications
GROUP BY ApplicationID
HAVING COUNT(*) > 1;

SELECT
    ApplicationNumber,
    COUNT(*) AS DuplicateCount
FROM dbo.Applications
GROUP BY ApplicationNumber
HAVING COUNT(*) > 1;


-- 3. Referential integrity

SELECT
    COUNT(*) AS TotalApplications,
    SUM(CASE WHEN c.CustomerID IS NULL
        THEN 1 ELSE 0 END) AS MissingCustomers,
    SUM(CASE WHEN b.BranchID IS NULL
        THEN 1 ELSE 0 END) AS MissingBranches
FROM dbo.Applications a
LEFT JOIN dbo.Customers c
    ON a.CustomerID = c.CustomerID
LEFT JOIN dbo.Branches b
    ON a.BranchID = b.BranchID;


-- 4. Application and decision reconciliation

SELECT
    a.ApplicationStatus,
    COUNT(*) AS ApplicationCount,
    SUM(CASE WHEN d.ApplicationID IS NULL
        THEN 1 ELSE 0 END) AS MissingDecisionCount
FROM dbo.Applications a
LEFT JOIN dbo.Decisions d
    ON a.ApplicationID = d.ApplicationID
GROUP BY a.ApplicationStatus
ORDER BY ApplicationCount DESC;


-- 5. Funding date consistency

SELECT
    ApplicationStatus,
    COUNT(*) AS ApplicationCount,
    COUNT(FundedDate) AS PopulatedFundingDates,
    COUNT(*) - COUNT(FundedDate) AS MissingFundingDates
FROM dbo.Applications
GROUP BY ApplicationStatus
ORDER BY ApplicationCount DESC;


-- 6. Missing credit scores by loan type

SELECT
    LoanType,
    COUNT(*) AS TotalApplications,
    COUNT(*) - COUNT(CreditScore) AS MissingCreditScores,
    CAST(
        100.0 * (COUNT(*) - COUNT(CreditScore))
        / NULLIF(COUNT(*), 0)
        AS DECIMAL(10,2)
    ) AS MissingCreditScorePct
FROM dbo.Applications
GROUP BY LoanType
ORDER BY MissingCreditScorePct DESC;


-- 7. Channel standardization assessment

SELECT
    Channel AS OriginalChannel,
    UPPER(TRIM(Channel)) AS StandardizedChannel,
    DATALENGTH(Channel) AS OriginalByteLength,
    COUNT(*) AS ApplicationCount
FROM dbo.Applications
GROUP BY
    Channel,
    UPPER(TRIM(Channel)),
    DATALENGTH(Channel)
ORDER BY StandardizedChannel;


-- 8. Financial and chronological consistency

SELECT
    SUM(CASE WHEN LoanAmount <= 0
        THEN 1 ELSE 0 END) AS InvalidLoanAmounts,
    SUM(CASE WHEN PropertyValue <= 0
        THEN 1 ELSE 0 END) AS InvalidPropertyValues,
    SUM(CASE WHEN CreditScore NOT BETWEEN 300 AND 850
        THEN 1 ELSE 0 END) AS InvalidCreditScores,
    SUM(CASE WHEN FundedDate < ApplicationDate
        THEN 1 ELSE 0 END) AS InvalidFundingDates
FROM dbo.Applications;