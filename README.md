# Data Engineering Portfolio – dbt & Snowflake

## Project Overview
This project demonstrates advanced **data engineering skills** in designing, building, and maintaining robust ELT/ETL pipelines using **dbt**, **Snowflake**, and **Python/SQL**.  

The focus is on transforming raw operational data from multiple sources into **analytics-ready datasets**, while applying **performance optimization**, **data quality enforcement**, and **lineage management best practices**.

Key highlights:
- Efficient handling of **large-scale datasets** with incremental models.
- Modular dbt model architecture from **staging** to **Marts-level**.
- **Performance enhancements** via clustering, partitioning, and incremental builds.
- Ensuring **data integrity, lineage, and maintainability**.
- Applying advanced **ETL/ELT practices** for research and operational data.

---

### 1. Model Architecture & Layering

#### 1.1 Staging Models
- Clean and standardize raw data from sources such as **SAP, Stripe, POS systems**.
- Typically **materialized as views** for lightweight transformations.
- Examples:
  - `stg_sap__customers.sql`
  - `stg_stripe__billing_transactions.sql`

#### 1.2 Intermediate Models
- Encapsulate **reusable transformations** and business logic.
- Often **ephemeral** to reduce warehouse clutter.
- Examples:
  - `int_customers_extended.sql`
  - `int_payments_unioned.sql`

#### 1.3 Marts Models
- Analytics-ready datasets for end users or research teams.
- **Materialized as tables** for faster querying.
- Organized by custom schemas: `finance`, `marketing`.
- Examples:
  - `marts/finance/revenue.sql`
  - `marts/marketing/customers.sql`

---

### 2. Performance Optimization

#### 2.1 Incremental Models
- Handle **large datasets efficiently** by processing only **new or updated rows**.
- Configured with:
  - `materialized='incremental'`
  - `is_incremental()` for conditional filtering
- Supports `unique_key` and selective `merge_update_columns` for updating existing rows.

#### 2.2 Clustering & Partitioning
- **Clustering** improves query performance on high-cardinality columns used in filtering or joins.
- **Partitioning** improves query efficiency for low-cardinality columns (platform-specific: BigQuery, Snowflake).
- Example: clustering tables by `transaction_created_at` for fast time-based queries.

#### 2.3 SQL Best Practices
- Avoid `SELECT *`, filter early, and join efficiently.
- Leverage dbt **multi-threaded execution** to materialize multiple models concurrently.

---

### 3. Data Integrity & Lineage

- Use `ref()` for all model dependencies to maintain **robust lineage**.
- Visualize lineage via:
  - **dbt Cloud** (built-in interactive lineage)
  - **VS Code dbt extensions** (official or Power User)
- Benefits:
  - Detect outdated or broken dependencies.
  - Identify models referencing deprecated tables.
  - Optimize complex dependency chains for maintainability.

---

### 4. Monitoring & Logging

- dbt logs to **console** and `logs/dbt.log`.
- Configurable log formats: `text`, `JSON`, `debug`.
- Control verbosity with `--log-level` and `--log-level-file`.
- Inspect compiled SQL queries in `target/compiled/` for troubleshooting.
- Ephemeral models expand into CTEs, simplifying debugging.

---

## Project Structure
- analyses/ # Analysis scripts
- dbt_packages/ # External dbt dependencies
- logs/ # Logs and query history
- macros/ # Custom macros
- models/ # Staging, Intermediate, and Marts models
- seeds/ # Static reference data
- snapshots/ # Historical snapshots of source tables
- tests/ # Data quality and integrity tests
- target/ # Compiled and materialized models

---

## Getting Started

1. Clone the repository:
   ```bash
   git clone <repo-url>
    ```
2. Install dbt dependencies:
   ```bash
    dbt deps
    ```
3. Configure your profiles.yml for the warehouse (Snowflake/BigQuery/etc.).

4. Run all models:
   ```bash
    dbt run
    ```
5. Run tests:
   ```bash
    dbt test
    ```
6. Generate documentation:
   ```bash
    dbt docs generate
    dbt docs serve
    ```
---

## Tools & Technologies
- **SQL & Python** for data transformation and modeling.  
- **dbt** for workflow orchestration and model materialization.  
- **Snowflake** as the data warehouse.  
- Logging, incremental builds, and schema management demonstrate advanced ELT / ETL engineering practices.  

---

### Resources:
- Learn more about dbt [in the docs](https://docs.getdbt.com/docs/introduction)
- Check out [Discourse](https://discourse.getdbt.com/) for commonly asked questions and answers
- Join the [chat](https://community.getdbt.com/) on Slack for live discussions and support
- Find [dbt events](https://events.getdbt.com) near you
- Check out [the blog](https://blog.getdbt.com/) for the latest news on dbt's development and best practices
