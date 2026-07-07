# F1_dbt_snowflake_project-

# F1 Analytics Platform

End-to-end Formula 1 analytics project using **Snowflake**, **dbt**, **Apache Airflow**, and **Power BI**.

This project ingests Formula 1 data, stores it in Snowflake, transforms it with dbt, orchestrates the pipeline with Airflow, and visualizes insights in Power BI.

## Project Overview

The goal of this project is to build a modern data analytics pipeline for Formula 1 racing data.

The dashboard includes insights such as:

- Total races
- Total drivers
- Total constructors
- Total points
- Total wins
- Wins by driver
- Points by race year
- Wins by constructor

## Tech Stack

- **Snowflake** – Cloud data warehouse
- **dbt** – Data transformation and testing
- **Apache Airflow** – Workflow orchestration
- **Power BI** – Dashboard and reporting
- **Python** – Data ingestion and automation
- **SQL** – Data modeling and analysis
- **GitHub** – Version control and project documentation

## Project Structure

```text
f1-analytics-platform/
│
├── airflow_dags/
│   └── f1_dbt_pipeline.py
│
├── data/
│   ├── raw/
│   └── processed/
│
├── dbt_project/
│   ├── analyses/
│   ├── macros/
│   ├── models/
│   │   ├── staging/
│   │   └── marts/
│   ├── seeds/
│   ├── snapshots/
│   ├── tests/
│   ├── dbt_project.yml
│   └── packages.yml
│
├── dashboards/
│
├── ingestion/
│
├── sql/
│
├── README.md
├── requirements.txt
└── .gitignore
```

## Architecture

```text
Raw F1 Data
    ↓
Python / SQL Ingestion
    ↓
Snowflake Cloud Data Warehouse
    ↓
dbt Staging Models
    ↓
dbt Mart Models
    ↓
Power BI Dashboard
    ↓
Business Insights
```

## Data Pipeline

1. Raw Formula 1 data is collected and loaded into Snowflake.
2. dbt creates staging models to clean and standardize the data.
3. dbt creates mart models for reporting and analytics.
4. dbt tests validate data quality.
5. Airflow orchestrates dbt commands such as debug, run, test, and docs generation.
6. Power BI connects to Snowflake and displays the final dashboard.

## Snowflake Setup

Create a Snowflake database, warehouse, and schema before running the project.

Example:

```sql
CREATE WAREHOUSE F1_WH;
CREATE DATABASE F1_ANALYTICS;
CREATE SCHEMA F1_ANALYTICS.RAW;
CREATE SCHEMA F1_ANALYTICS.STAGING;
CREATE SCHEMA F1_ANALYTICS.MARTS;
```

Do not upload Snowflake credentials to GitHub.

Keep credentials in your local dbt profile:

```text
~/.dbt/profiles.yml
```

Example `profiles.yml`:

```yaml
f1_analytics:
  target: dev
  outputs:
    dev:
      type: snowflake
      account: YOUR_ACCOUNT
      user: YOUR_USERNAME
      password: YOUR_PASSWORD
      role: YOUR_ROLE
      warehouse: F1_WH
      database: F1_ANALYTICS
      schema: STAGING
      threads: 4
```

## dbt Commands

From inside the dbt project folder, run:

```bash
dbt debug
```

```bash
dbt run
```

```bash
dbt test
```

```bash
dbt docs generate
```

```bash
dbt docs serve
```

## Airflow Pipeline

The Airflow DAG is located in:

```text
airflow_dags/f1_dbt_pipeline.py
```

The DAG is designed to run dbt commands automatically:

```text
dbt debug → dbt run → dbt test → dbt docs generate
```

Note: Apache Airflow works best on Linux, macOS, Docker, or WSL. Running Airflow directly on Windows may cause dependency issues.

## Power BI Dashboard

Power BI connects directly to Snowflake and visualizes the transformed mart tables.

Dashboard KPIs include:

- Total races
- Total drivers
- Total constructors
- Total points
- Total wins
- Driver performance
- Constructor performance
- Yearly points trend

## Installation

Clone the repository:

```bash
git clone https://github.com/YOUR_USERNAME/f1-analytics-platform.git
cd f1-analytics-platform
```

Create and activate a virtual environment:

```bash
python -m venv venv
```

Windows:

```bash
venv\Scripts\activate
```

macOS/Linux:

```bash
source venv/bin/activate
```

Install dependencies:

```bash
pip install -r requirements.txt
```

## Files Not Included

The following files are intentionally excluded from GitHub:

```text
venv/
logs/
target/
dbt_packages/
.env
profiles.yml
__pycache__/
```

These files may contain local environment settings, generated files, or sensitive credentials.

## Data Notes

The full Snowflake database is not stored in GitHub. Snowflake remains in the cloud.

This repository contains project code, SQL scripts, dbt models, Airflow DAGs, and optional sample data only.

## Future Improvements

- Add Docker support for Airflow
- Add automated CI/CD for dbt tests
- Add more Power BI report pages
- Add data quality monitoring
- Add incremental dbt models
- Add pipeline alerting

## Author

**Vishal**

## License

This project is for learning and portfolio purposes.
