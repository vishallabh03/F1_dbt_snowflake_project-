from datetime import datetime, timedelta
from pathlib import Path

from airflow import DAG
from airflow.operators.bash import BashOperator


# Change this path if your dbt project is somewhere else inside Airflow
DBT_PROJECT_DIR = r"D:\Vishal Books\dbt and snowflake f1 project\f1-analytics-platform\f1_dbt_project"

default_args = {
    "owner": "vishal",
    "depends_on_past": False,
    "retries": 1,
    "retry_delay": timedelta(minutes=2),
}

with DAG(
    dag_id="f1_dbt_snowflake_pipeline",
    description="Run F1 dbt models, tests, and docs generation on Snowflake",
    default_args=default_args,
    start_date=datetime(2026, 1, 1),
    schedule="@daily",
    catchup=False,
    tags=["f1", "dbt", "snowflake"],
) as dag:

    dbt_debug = BashOperator(
        task_id="dbt_debug",
        bash_command=f"""
        cd {DBT_PROJECT_DIR}
        dbt debug
        """,
    )

    dbt_deps = BashOperator(
        task_id="dbt_deps",
        bash_command=f"""
        cd {DBT_PROJECT_DIR}
        dbt deps
        """,
    )

    dbt_seed = BashOperator(
        task_id="dbt_seed",
        bash_command=f"""
        cd {DBT_PROJECT_DIR}
        dbt seed
        """,
    )

    run_staging = BashOperator(
        task_id="run_staging_models",
        bash_command=f"""
        cd {DBT_PROJECT_DIR}
        dbt run --select staging
        """,
    )

    test_staging = BashOperator(
        task_id="test_staging_models",
        bash_command=f"""
        cd {DBT_PROJECT_DIR}
        dbt test --select staging
        """,
    )

    run_marts = BashOperator(
        task_id="run_mart_models",
        bash_command=f"""
        cd {DBT_PROJECT_DIR}
        dbt run --select marts
        """,
    )

    test_marts = BashOperator(
        task_id="test_mart_models",
        bash_command=f"""
        cd {DBT_PROJECT_DIR}
        dbt test --select marts
        """,
    )

    generate_docs = BashOperator(
        task_id="generate_dbt_docs",
        bash_command=f"""
        cd {DBT_PROJECT_DIR}
        dbt docs generate
        """,
    )

    dbt_debug >> dbt_deps >> dbt_seed >> run_staging >> test_staging >> run_marts >> test_marts >> generate_docs