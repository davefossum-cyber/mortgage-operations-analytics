from datetime import datetime

print("Mortgage Operational Performance Report")
print("Report execution started:", datetime.now())


import logging
from pathlib import Path

Log_Folder = Path(__file__).resolve().parent / "Logs"

Log_Folder.mkdir(exist_ok=True)

logging.basicConfig(
    filename=Log_Folder / "Operational_Reporting.log",
    level=logging.INFO,
    format="%(asctime)s - %(levelname)s - %(message)s"
)
try:

    logging.info("Operational reporting process started")
    import pandas as pd
    from sqlalchemy import create_engine
    from sqlalchemy.engine import URL

    connection_url = URL.create(
        "mssql+pyodbc",
        host="localhost",
        database="MortgageOperationsTraining",
        query={
            "driver": "ODBC Driver 18 for SQL Server",
            "TrustServerCertificate": "yes"
        }
    )

    engine = create_engine(connection_url)

    df_Applications = pd.read_sql(
        "SELECT * FROM dbo.Applications",
        engine
    )

    print("Applications retrieved:", len(df_Applications))

    Total_Applications = len(df_Applications)

    Funded_Applications = (
        df_Applications["ApplicationStatus"] == "Funded"
    ).sum()

    Denied_Applications = (
        df_Applications["ApplicationStatus"] == "Denied"
    ).sum()

    In_Review = (
        df_Applications["ApplicationStatus"] == "In Review"
    ).sum()

    Funding_Rate = Funded_Applications / Total_Applications

    print("\nORGANIZATIONAL PERFORMANCE SUMMARY")
    print("----------------------------------")
    print(f"Total Applications: {Total_Applications:,}")
    print(f"Funded Applications: {Funded_Applications:,}")
    print(f"Denied Applications: {Denied_Applications:,}")
    print(f"Applications In Review: {In_Review:,}")
    print(f"Funding Rate: {Funding_Rate:.2%}")

    import numpy as np

    Reporting_Date = np.datetime64("2026-09-30", "D")

    Application_Dates = pd.to_datetime(
        df_Applications["ApplicationDate"]
    ).to_numpy(dtype="datetime64[D]")

    df_Applications["ApplicationAgeDays"] = np.busday_count(
        Application_Dates + np.timedelta64(1, "D"),
        Reporting_Date + np.timedelta64(1, "D")
    )

    df_Applications["IsMature"] = (
        df_Applications["ApplicationAgeDays"] >= 15
    )

    df_Applications["IsMatureBacklog"] = (
        df_Applications["IsMature"]
        & (df_Applications["ApplicationStatus"] == "In Review")
    )

    Branch_Summary = df_Applications.groupby(
        "BranchID", as_index=False
    ).agg(
        TotalApplications=("ApplicationID", "count"),
        MatureApplications=("IsMature", "sum"),
        MatureBacklog=("IsMatureBacklog", "sum")
    )

    Branch_Summary["BacklogRate"] = (
        Branch_Summary["MatureBacklog"]
        / Branch_Summary["MatureApplications"]
    )

    Organization_Backlog_Rate = (
        Branch_Summary["MatureBacklog"].sum()
        / Branch_Summary["MatureApplications"].sum()
    )

    Branch_Summary["PerformanceFlag"] = np.where(
        Branch_Summary["BacklogRate"] > Organization_Backlog_Rate,
        "Review Required",
        "Within Benchmark"
    )

    print("\nBRANCH PERFORMANCE SUMMARY")
    print(Branch_Summary.round(4).to_string(index=False))

    print(f"\nOrganization Backlog Rate: {Organization_Backlog_Rate:.2%}")

    Branch_Summary["ExpectedBacklog"] = (
        Branch_Summary["MatureApplications"]
        * Organization_Backlog_Rate
    )

    Branch_Summary["ExcessBacklog"] = (
        Branch_Summary["MatureBacklog"]
        - Branch_Summary["ExpectedBacklog"]
    )

    Exception_Report = Branch_Summary[
        Branch_Summary["PerformanceFlag"] == "Review Required"
    ].copy()

    Exception_Report = Exception_Report.sort_values(
        "ExcessBacklog",
        ascending=False
    )

    print("\nMANAGEMENT EXCEPTION REPORT")

    print(
        Exception_Report[
            [
                "BranchID",
                "MatureApplications",
                "MatureBacklog",
                "BacklogRate",
                "ExpectedBacklog",
                "ExcessBacklog"
            ]
        ].round(4).to_string(index=False)
    )

    from pathlib import Path

    Output_Folder = Path(__file__).resolve().parent / "Reports"

    Output_Folder.mkdir(exist_ok=True)

    Report_Date = datetime.now().strftime("%Y-%m-%d")

    Organization_Summary = pd.DataFrame({
        "ReportingDate": [str(Reporting_Date)],
        "TotalApplications": [Total_Applications],
        "FundedApplications": [Funded_Applications],
        "DeniedApplications": [Denied_Applications],
        "ApplicationsInReview": [In_Review],
        "FundingRate": [Funding_Rate],
        "MatureApplications": [Branch_Summary["MatureApplications"].sum()],
        "MatureBacklog": [Branch_Summary["MatureBacklog"].sum()],
        "BacklogRate": [Organization_Backlog_Rate]
    })

    Organization_Summary.to_csv(
        Output_Folder / f"Organization_Summary_{Report_Date}.csv",
        index=False
    )

    Branch_Summary.to_csv(
        Output_Folder / f"Branch_Performance_{Report_Date}.csv",
        index=False
    )

    Exception_Report.to_csv(
        Output_Folder / f"Management_Exceptions_{Report_Date}.csv",
        index=False
    )

    print("\nREPORTS SUCCESSFULLY EXPORTED")
    print(f"Output location: {Output_Folder}")


    logging.info(
        f"Applications processed: {Total_Applications}"
    )

    logging.info(
        f"Branches flagged for review: {len(Exception_Report)}"
    )

    logging.info(
        f"Organization backlog rate: {Organization_Backlog_Rate:.2%}"
    )

    logging.info("All three reports successfully exported")

    logging.info("Operational reporting process completed")
except Exception as e:
    logging.exception("Operational reporting process failed")
    print(f"Report execution failed: {e}")
    raise