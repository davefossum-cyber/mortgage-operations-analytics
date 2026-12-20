# Mortgage Operations Analytics

## Executive Overview

An end-to-end business analytics portfolio demonstrating how
complex operational data can be transformed into actionable
business insights, executive recommendations, and measurable
financial opportunities.

This project integrates SQL Server, Python, statistical analysis,
predictive modeling, Power BI, and automated reporting to address
realistic mortgage operations business challenges.

The emphasis is on business decision support rather than
technology demonstration alone.

All data is synthetic and was developed specifically for this
independent portfolio project.

## Key Business Findings

| Business Area | Analytical Finding |
|---|---|
| Operational Performance | Identified a branch backlog rate of 1.91% compared with 1.28% across other branches. |
| Statistical Investigation | Identified exploratory statistical evidence of elevated branch backlog (p = 0.0352). |
| Predictive Analytics | Identified loan-to-value ratio as the strongest observed predictor of application denial. |
| Customer Segmentation | Identified six application segments with denial rates ranging from 3.37% to 25.57%. |
| Demand Forecasting | Achieved a mean absolute percentage error of 4.81% on held-out test data. |
| Workforce Planning | Identified a baseline requirement for six phased additional hires. |
| Financial Optimization | Identified $18,619 in potential labor cost savings compared with an overtime-only strategy. |

## 1. Executive Performance Monitoring

Developed an interactive executive dashboard covering 10,000
mortgage applications across eight operational branches.

Capabilities include:

- Executive KPI monitoring
- Application volume and funding trends
- Branch performance benchmarking
- Loan type analysis
- Interactive filtering and drill-through
- Dynamic row-level security
- Organization-wide performance benchmarks

![Executive Summary](images/01_Executive_Summary.png)

## 2. Operational Performance Investigation

Investigated elevated application backlog at an individual
branch to determine whether further management investigation
was warranted.

Analytical methods include:

- Data quality assessment
- Business-day application aging
- Two-proportion hypothesis testing
- Fisher's exact test
- Multiple comparison adjustments
- Statistical power and sample size analysis
- Loan type composition analysis
- Expected versus observed backlog analysis

The findings support targeted operational investigation rather
than immediate corrective action based solely on statistical
significance.

![Operational Performance](images/02_Operational_Performance.png)

## 3. Predictive Risk and Segmentation

Evaluated factors associated with mortgage application denial
and identified distinct application profiles.

Analytical methods include:

- Logistic regression
- Odds ratio interpretation
- Predictive model comparison
- ROC-AUC evaluation
- Classification threshold analysis
- Confusion matrix evaluation
- K-means clustering
- Silhouette analysis
- Chi-square testing

The full logistic regression model achieved an AUC of 0.6927,
compared with 0.6939 for a simplified loan-to-value-only model.

Additional predictors did not improve observed test-set AUC,
demonstrating the importance of evaluating model complexity
against actual predictive performance.

![Predictive Risk](images/03_Predictive_Risk.png)

## 4. Demand Forecasting and Workforce Planning

Developed a six-month application demand forecast incorporating
mortgage interest rates, seasonality, marketing expenditure,
branch differences, and historical trends.

### Interest Rate Scenarios

| Scenario | Mortgage Rate | Recommended New Hires | Potential Labor Savings |
|---|---:|---:|---:|
| Baseline | 6.24% | 6 | $18,619 |
| Moderate Decline | 5.74% | 9 | $30,170 |
| Significant Decline | 5.24% | 12 | $47,219 |

Savings represent modeled incremental labor cost reductions
relative to an overtime-only staffing strategy.

The analysis integrates demand forecasting with workforce
capacity, staffing requirements, overtime costs, hiring costs,
and phased hiring recommendations.

![Demand Forecasting](images/04_Demand_Forecasting.png)

## 5. Automated Operational Reporting

Developed a standalone Python reporting process that:

- Connects directly to SQL Server
- Extracts operational application data
- Calculates organizational and branch performance metrics
- Identifies management exceptions
- Generates date-stamped CSV reports
- Records execution activity and errors
- Supports scheduled execution through Windows Task Scheduler

## Technical Architecture

```text
SQL Server
    |
    v
Python Data Extraction and Transformation
    |
    v
Statistical Analysis and Predictive Modeling
    |
    v
Analytical CSV Exports
    |
    v
Power BI Semantic Model and Dashboards
    |
    v
Executive Insights and Business Recommendations
```

SQL Server also supplies operational data directly to Power BI
and the automated Python reporting process.

## Technologies and Analytical Skills

| Category | Technologies and Methods |
|---|---|
| Database | SQL Server, T-SQL, SSMS |
| Programming | Python, pandas, NumPy |
| Statistics | SciPy, statsmodels, hypothesis testing |
| Predictive Analytics | scikit-learn, regression, classification, clustering |
| Forecasting | Multivariate regression, scenario modeling |
| Visualization | Power BI, DAX, Power Query, Matplotlib |
| Data Modeling | Semantic models, relationships, dimensional modeling |
| Security | Dynamic row-level security |
| Automation | Python scripting, logging, Windows Task Scheduler |
| Development | VS Code, Jupyter Notebooks, Git, GitHub |
| AI | AI-assisted analytical development and validation |

## Repository Structure

| Directory | Contents |
|---|---|
| sql/ | Database creation and analytical SQL scripts |
| python/notebooks/ | Statistical analysis, predictive modeling, and forecasting |
| python/automation/ | Automated operational reporting |
| powerbi/ | Interactive Power BI report and visual theme |
| data/ | Analytical CSV exports |
| images/ | Dashboard screenshots |
| documentation/ | Technical documentation and setup instructions |

## Viewing the Power BI Report

The interactive Power BI report is available in the powerbi
directory.

Download Mortgage_Operations_Analytics.pbix and open it using
Microsoft Power BI Desktop.

The report contains imported data, allowing users to explore
the existing dashboards without rebuilding the SQL database.

Refreshing the report requires configuring the SQL Server
connection and the ExportFolder Power Query parameter.

## Data Governance and Analytical Limitations

- All data is synthetic.
- No proprietary employer data or actual customer information
  is included.
- Statistical findings are exploratory and should not be
  interpreted as proof of causation.
- Predictive models are educational demonstrations and are
  not validated for actual lending decisions.
- Forecasts and financial projections depend on modeled
  assumptions and require operational validation.
- AI-assisted development was used alongside human review
  and analytical validation.
- Notebook export instructions have been reconstructed and
  reviewed but have not undergone a complete clean-environment
  execution test.

## About This Project

This independent portfolio demonstrates the integration of
business execution, operational analysis, statistical reasoning,
predictive analytics, financial evaluation, and executive
communication.

The objective is to demonstrate how analytical tools can support
management decisions, operational improvements, and strategic
business execution.
