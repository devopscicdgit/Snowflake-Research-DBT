<div align="center">

# Data Engineering Portfolio – dbt & Snowflake

Transforming raw operational data into analytics-ready, governed, high-quality datasets using dbt, Snowflake, and robust engineering practices.

[![dbt Core](https://img.shields.io/badge/dbt-core-orange.svg)](https://docs.getdbt.com/) [![Snowflake](https://img.shields.io/badge/warehouse-snowflake-29b5e8.svg)](https://www.snowflake.com/) [![Status](https://img.shields.io/badge/status-initial__setup-lightgrey.svg)](#1-overview) [![Tests](https://img.shields.io/badge/tests-pending-yellow.svg)](#5-testing-strategy) [![CI](https://img.shields.io/badge/ci-planned-inactive.svg)](#8-cicd-pipeline)

</div>

---

## 1. Overview

This repository showcases end‑to‑end ELT design: ingestion → standardization → business logic → curated marts → analytics consumption. It emphasizes scalability, test coverage, performance tuning, governance, and operational excellence.

Key Capabilities:
- Layered model architecture (staging → intermediate → marts)
- Incremental builds for large, append-oriented facts
- Data contracts (column definitions & types) and quality tests
- Performance optimization (clustering, pruning, ephemeral models)
- Governance (PII tagging, metadata classification, access patterns)
- CI/CD validation & doc artifact generation

---

## 2. Architecture (Conceptual)

```
External Apps ──> Raw Source Tables (sources.yml) ──> Staging (stg_ views)
        │                                                     │
        └─────────────────────────────────────────────────────┘
                               ↓
                      Intermediate (int_ ephemeral/views)
                               ↓
                     Domain Marts (finance, marketing)
                               ↓
                       BI / ML / APIs / Metrics
```

Data Flow Summary: Sources are standardized in staging, reusable business logic lives in intermediate, and domain-aligned marts provide stable interfaces for downstream tools.

---

## 3. Layering & Conventions

| Layer        | Prefix  | Purpose                                | Typical Materialization |
|--------------|---------|----------------------------------------|--------------------------|
| Sources       | N/A     | External raw tables (defined in YAML)  | External                |
| Staging       | stg_    | Standardize & rename fields            | View                    |
| Intermediate  | int_    | Reusable aggregations & logic          | Ephemeral/View          |
| Marts         | (none)  | Curated domain tables & facts          | Table                   |

Naming: snake_case; domain folders under `models/marts/`. Avoid `select *` in marts—explicit schemas enable contracts.

---

## 4. Environments & Deployment

Environments: dev (exploration) | qa (validation) | prod (governed).

Branching: feature/<topic> → PR → CI (dbt build) → merge → deployment.

Environment-aware config example:
```jinja
{{ config(materialized = 'table' if target.name == 'prod' else 'view') }}
```

Promotion Checklist:
1. All tests green (generic + singular).
2. Docs regenerated; lineage verified.
3. Row count deltas acceptable vs prior build.
4. Performance baseline unchanged (no major regressions).

---

## 5. Testing Strategy

Layers:
- Source: freshness, `not_null`, `unique` primary keys.
- Staging: relationships, accepted values.
- Intermediate: logic invariants (e.g., tenure ≥ 0).
- Marts: contracts + uniqueness of grain; metrics sanity (amount_usd > 0).

Contracts Example:
```yaml
models:
  - name: revenue
    config:
      contract: {enabled: true}
    columns:
      - name: transaction_id
        data_type: integer
        tests: [unique, not_null]
```

Recommended Packages: `dbt_utils`, `dbt_expectations`, `elementary` (observability).

Coverage Goal: ≥90% of columns have at least one test (type or quality).

---

## 6. Governance & Security

PII Tagging Example:
```yaml
columns:
  - name: email_address
    meta: {pii: true, sensitivity: high}
```

Metadata (`meta:`): owner, sensitivity, retention_days.

Access:
- Staging restricted to engineering roles.
- Marts granted read to analytics/BI roles.

Auditing:
- Monitor `manifest.json` diffs in CI.
- Track failed tests & freshness warnings; alert via Slack.

Data Masking: Implement Snowflake dynamic data masking for PII columns based on role.

---

## 7. Performance Tuning

Patterns:
- Incremental for large append-only facts (define `unique_key`).
- Clustering by time/entity keys (`transaction_created_at`, `customer_id`).
- Minimize `select *`; prune unused columns early.
- Use ephemeral models for small logic to avoid storage overhead.

Monitoring:
- Query history review for top-consuming marts.
- Schedule periodic `dbt build --select state:modified+` for faster CI.

Backfill Safety: Use adjustable time-window filters; run isolated validation before promoting.

---

## 8. CI/CD Pipeline (Example)

```yaml
name: dbt-build
on: [pull_request]
jobs:
  validate:
    runs-on: ubuntu-latest
    steps:
      - uses: actions/checkout@v4
      - uses: actions/setup-python@v5
        with:
          python-version: '3.11'
      - run: pip install dbt-snowflake dbt-utils dbt-expectations elementary-data
      - run: dbt deps
      - run: dbt build --fail-fast --warn-error
      - run: dbt docs generate
      - name: Upload artifacts
        uses: actions/upload-artifact@v4
        with:
          name: dbt-docs
          path: target/
```

Enhancements: Row-count diff script; Slack notification; anomaly scan (elementary); docs site publish.

---

## 9. Operational Playbook

Backfill:
1. Create branch; widen incremental filter or force `--full-refresh`.
2. Validate row counts vs historical snapshot.
3. Merge after QA and monitoring.

Add Source:
1. Extend `sources.yml` (add freshness + loaded_at_field).
2. Create staging model (rename, cast, keys).
3. Add tests/docs.
4. Integrate into intermediate & marts.
5. Update exposures/metrics.

Incident Response:
- Pause dependent dashboards; run targeted rebuild; document RCA in changelog.

Versioning: Semantic (MAJOR.MINOR.PATCH) aligned with contract changes.

---

## 10. Packages & Macros

Suggested Packages: `dbt_utils`, `dbt_expectations`, `elementary`, future metrics layer integration.

Macro Ideas:
- `surrogate_key(columns)` (wrapper around dbt_utils).
- `safe_cast(column, type)`.
- `normalize_email(email)`.

Organization: Utility macros in `macros/util_*.sql`; domain-specific macros grouped by folder.

---

## 11. Future Roadmap

- Metrics layer adoption (semantic standardization)
- Snapshots for SCD dimensions (product attributes, pricing)
- Full contracts across marts with diff alerts
- Column-level lineage visualization integration
- Observability KPIs (freshness lag, test failure rate)
- BI exposures + ML feature registry
- Automatic archival/deprecation workflow

---

## 12. Changelog (Template)

| Version | Date       | Summary                               | Author |
|---------|------------|---------------------------------------|--------|
| 1.0.0   | 2025-10-01 | Initial project structure             | you    |
| 1.1.0   | TBD        | Added tests & contracts               | you    |
| 1.2.0   | TBD        | Introduced metrics layer & snapshots  | you    |

---

## 13. Maintainers

Primary: you (Data Engineering)
Backup: <add teammate or distribution list>

---

## 14. Quick Start

```bash
git clone <repo-url>
cd Snowflake-Research-DBT
dbt deps
dbt build
dbt docs generate && dbt docs serve
```

Run only changed models:
```bash
dbt build --select state:modified+
```

Generate lineage docs artifact:
```bash
dbt docs generate
```

---

## 15. Resources

- dbt Docs: https://docs.getdbt.com/
- Discourse: https://discourse.getdbt.com/
- Community Slack: https://community.getdbt.com/
- Events: https://events.getdbt.com
- Blog: https://blog.getdbt.com/

---

Happy modeling!

