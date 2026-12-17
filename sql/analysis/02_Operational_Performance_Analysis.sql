
/*
Project: Mortgage Operations Analytics
Component: Operational Performance Analysis
Purpose: Establish organizational performance metrics,
         application trends and mature application backlog.
Dataset: Synthetic mortgage operations data.
*/

USE MortgageOperationsTraining;
GO

SET NOCOUNT ON;

DECLARE @ReportingDate DATE = '2026-09-30';
DECLARE @MaturityThreshold INT = 15;


-- 1. Organizational performance summary

SELECT
    COUNT(*) AS TotalApplications,
    SUM(CASE WHEN ApplicationStatus = 'Funded'
        THEN 1 ELSE 0 END) AS FundedApplications,
    SUM(CASE WHEN ApplicationStatus = 'Denied'
        THEN 1 ELSE 0 END) AS DeniedApplications,
    SUM(CASE WHEN ApplicationStatus = 'Approved'
        THEN 1 ELSE 0 END) AS ApprovedApplications,
    SUM(CASE WHEN ApplicationStatus = 'Withdrawn'
        THEN 1 ELSE 0 END) AS WithdrawnApplications,
    SUM(CASE WHEN ApplicationStatus = 'In Review'
        THEN 1 ELSE 0 END) AS ApplicationsInReview,
    CAST(
        100.0 * SUM(CASE WHEN ApplicationStatus = 'Funded'
            THEN 1 ELSE 0 END)
        / NULLIF(COUNT(*), 0)
        AS DECIMAL(10,2)
    ) AS FundingRatePct
FROM dbo.Applications
WHERE ApplicationDate <= @ReportingDate;


-- 2. Monthly application performance

SELECT
    DATEFROMPARTS(
        YEAR(ApplicationDate),
        MONTH(ApplicationDate),
        1
    ) AS ApplicationMonth,
    COUNT(*) AS TotalApplications,
    SUM(CASE WHEN ApplicationStatus = 'Funded'
        THEN 1 ELSE 0 END) AS FundedApplications,
    SUM(CASE WHEN ApplicationStatus = 'Denied'
        THEN 1 ELSE 0 END) AS DeniedApplications,
    SUM(CASE WHEN ApplicationStatus = 'In Review'
        THEN 1 ELSE 0 END) AS ApplicationsInReview,
    CAST(
        100.0 * SUM(CASE WHEN ApplicationStatus = 'Funded'
            THEN 1 ELSE 0 END)
        / NULLIF(COUNT(*), 0)
        AS DECIMAL(10,2)
    ) AS FundingRatePct
FROM dbo.Applications
WHERE ApplicationDate <= @ReportingDate
GROUP BY
    YEAR(ApplicationDate),
    MONTH(ApplicationDate)
ORDER BY ApplicationMonth;


-- 3. Performance by loan type

SELECT
    LoanType,
    COUNT(*) AS TotalApplications,
    SUM(CASE WHEN ApplicationStatus = 'Funded'
        THEN 1 ELSE 0 END) AS FundedApplications,
    SUM(CASE WHEN ApplicationStatus = 'Denied'
        THEN 1 ELSE 0 END) AS DeniedApplications,
    CAST(
        100.0 * SUM(CASE WHEN ApplicationStatus = 'Funded'
            THEN 1 ELSE 0 END)
        / NULLIF(COUNT(*), 0)
        AS DECIMAL(10,2)
    ) AS FundingRatePct
FROM dbo.Applications
WHERE ApplicationDate <= @ReportingDate
GROUP BY LoanType
ORDER BY TotalApplications DESC;


-- 4. Mature application performance
-- Business days exclude weekends and the application date.
-- The reporting date is included.

;WITH Calendar AS (
    SELECT
        DATEADD(
            DAY,
            value,
            (SELECT MIN(ApplicationDate)
             FROM dbo.Applications)
        ) AS CalendarDate
    FROM GENERATE_SERIES(
        0,
        DATEDIFF(
            DAY,
            (SELECT MIN(ApplicationDate)
             FROM dbo.Applications),
            @ReportingDate
        )
    )
),
BusinessCalendar AS (
    SELECT CalendarDate
    FROM Calendar
    WHERE DATEDIFF(DAY, '19000101', CalendarDate) % 7
        BETWEEN 0 AND 4
),
ApplicationAge AS (
    SELECT
        a.ApplicationID,
        a.ApplicationStatus,
        COUNT(b.CalendarDate) AS BusinessDays
    FROM dbo.Applications a
    LEFT JOIN BusinessCalendar b
        ON b.CalendarDate > a.ApplicationDate
        AND b.CalendarDate <= @ReportingDate
    WHERE a.ApplicationDate <= @ReportingDate
    GROUP BY
        a.ApplicationID,
        a.ApplicationStatus
),
MatureApplications AS (
    SELECT *
    FROM ApplicationAge
    WHERE BusinessDays >= @MaturityThreshold
)
SELECT
    COUNT(*) AS MatureApplications,
    SUM(CASE WHEN ApplicationStatus = 'In Review'
        THEN 1 ELSE 0 END) AS MatureApplicationsInReview,
    SUM(CASE WHEN ApplicationStatus = 'Funded'
        THEN 1 ELSE 0 END) AS MatureFundedApplications,
    CAST(
        100.0 * SUM(CASE WHEN ApplicationStatus = 'In Review'
            THEN 1 ELSE 0 END)
        / NULLIF(COUNT(*), 0)
        AS DECIMAL(10,2)
    ) AS MatureBacklogRatePct,
    CAST(
        100.0 * SUM(CASE WHEN ApplicationStatus = 'Funded'
            THEN 1 ELSE 0 END)
        / NULLIF(COUNT(*), 0)
        AS DECIMAL(10,2)
    ) AS MatureFundingRatePct
FROM MatureApplications;