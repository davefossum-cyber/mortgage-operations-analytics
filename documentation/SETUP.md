# Technical Setup and Reproduction Guide

## 1. Viewing the Portfolio

The dashboard screenshots in the main README can be viewed
without installing any software.

To explore the interactive Power BI report:

1. Install Microsoft Power BI Desktop.
2. Download powerbi/Mortgage_Operations_Analytics.pbix.
3. Open the file in Power BI Desktop.

The report contains imported synthetic data. A SQL Server
connection is not required to explore the existing dashboards.

## 2. Development Environment

The project was developed using:

- Windows
- SQL Server 2025 Developer Edition
- SQL Server Management Studio
- Microsoft Power BI Desktop
- Python 3.14
- Visual Studio Code
- Jupyter Notebooks
- Microsoft ODBC Driver 18 for SQL Server
- Git and GitHub

## 3. Database Setup

Install SQL Server and SQL Server Management Studio.

Execute the following database creation script:

sql/database/01_Create_MortgageOperationsTraining.sql

The project uses the following connection configuration:

| Setting | Value |
|---|---|
| Server | localhost |
| Database | MortgageOperationsTraining |
| Authentication | Windows Authentication |

The database contains synthetic mortgage operations and
workforce planning data.

Additional analytical SQL scripts are available in sql/analysis/.

## 4. Python Environment

Install the required Python packages:

```bash
python -m pip install pandas numpy matplotlib scipy statsmodels scikit-learn seaborn pyodbc sqlalchemy ipykernel
```

The notebooks are located in python/notebooks/.

Recommended execution order:

1. 01_Python_Data_Fundamentals.ipynb
2. 07_Business_Forecasting_and_Resource_Planning.ipynb

Execute notebooks from within the repository directory
structure.

The notebooks connect to the local SQL Server database and
generate analytical results for Power BI.

The analytical CSV exports are included in:

data/PowerBI_Exports/

Existing exports are provided so that users can explore the
Power BI report without rerunning the Python analysis.

## 5. Power BI Refresh Configuration

To refresh the Power BI report:

1. Open the PBIX file in Power BI Desktop.
2. Select Home > Transform data.
3. Locate the ExportFolder Power Query parameter.
4. Set the parameter to the local data/PowerBI_Exports directory.
5. Configure the SQL Server connection if necessary.
6. Select Close & Apply.
7. Refresh the report.

The default CSV directory is:

C:\MortgageAnalytics\PowerBI_Exports

All 12 analytical CSV connections use the ExportFolder
parameter.

## 6. Row-Level Security Demonstration

The Power BI model includes dynamic branch-level security.

To demonstrate security, select Modeling > View as,
select Dynamic Branch Security, and enter a test identity.

| Test Identity | Authorized Branches |
|---|---|
| manager1@example.com | Branch 1 |
| manager2@example.com | Branch 2 |
| regional@example.com | Branches 1-4 |
| unknown@example.com | None |

Organization-wide aggregate benchmarks are intentionally
available to authorized users.

Static executive commentary contains synthetic organization-wide
findings and is not dynamically restricted by row-level security.

The PBIX file is a portfolio demonstration, not a secure
production distribution mechanism.

## 7. Automated Reporting

The automated reporting script is located at:

python/automation/08_Automated_Operational_Reporting.py

Execute it using:

```bash
python python/automation/08_Automated_Operational_Reporting.py
```

The script generates:

- Organization performance summaries
- Branch performance reports
- Management exception reports
- Execution and error logs

The script supports scheduled execution using Windows
Task Scheduler.

## 8. Validation and Known Limitations

- Dashboard calculations and analytical outputs were validated
  during development.
- Dynamic row-level security was tested using Power BI Desktop.
- Automated reporting was tested through manual execution
  and Windows Task Scheduler.
- Power BI CSV source parameterization and refresh were tested
  in the development environment.
- Notebook export instructions were reconstructed and reviewed,
  but complete clean-environment execution remains unverified.
- Package compatibility may vary across Python versions.
- All datasets, forecasts, and financial projections are synthetic.
- Predictive models are not intended for actual lending decisions.

No proprietary employer data or actual customer information
is included.