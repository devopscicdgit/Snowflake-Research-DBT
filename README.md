<div align="center">

# Data Engineering Portfolio – dbt & Snowflake

Transforming raw operational data into analytics-ready, governed, high-quality datasets using dbt, Snowflake, and robust engineering practices.

<p> <img alt="dbt Core" src="https://img.shields.io/badge/dbt-Core-orange?logo=dbt&logoColor=white"> <img alt="Snowflake Adapter" src="https://img.shields.io/badge/dbt-Adapter__Snowflake-29B5E8?logo=snowflake&logoColor=white"> <img alt="Warehouse Snowflake" src="https://img.shields.io/badge/Data_Warehouse-Snowflake-29B5E8?logo=snowflake&logoColor=white"> <img alt="Language SQL" src="https://img.shields.io/badge/Language-SQL-blue?logo=postgresql&logoColor=white"> <img alt="Templating Jinja2" src="https://img.shields.io/badge/Templating-Jinja2-CC0000?logo=jinja&logoColor=white"> <img alt="Version Control Git" src="https://img.shields.io/badge/VCS-Git-FA7343?logo=git&logoColor=white"> <img alt="CI Planned" src="https://img.shields.io/badge/CI-GitHub_Actions_(planned)-lightgrey?logo=github-actions&logoColor=white"> </p>

</div>



## Purpose

- Convert raw Snowflake operational tables into curated finance and marketing marts.
- Standardize column naming, types, and semantics.
- Provide reusable intermediate transformations (payments union, customer enrichment).
- Establish clear lineage and a foundation for data quality tests and contracts.

## Repository Structure

- [dbt_project.yml](vscode-file://vscode-app/c:/Tools/Microsoft%20VS%20Code/resources/app/out/vs/code/electron-browser/workbench/workbench.html): global settings, default view materialization, domain schemas.
- [models](vscode-file://vscode-app/c:/Tools/Microsoft%20VS%20Code/resources/app/out/vs/code/electron-browser/workbench/workbench.html)
    - `staging/` (`stg_*`): source normalization.
    - `intermediate/` (`int_*`): reusable logic (includes ephemeral).
    - `marts/finance`, `marts/marketing`: final tables.
- [macros](vscode-file://vscode-app/c:/Tools/Microsoft%20VS%20Code/resources/app/out/vs/code/electron-browser/workbench/workbench.html): schema naming macro.
- Documentation YAML [_staging__models.yml](vscode-file://vscode-app/c:/Tools/Microsoft%20VS%20Code/resources/app/out/vs/code/electron-browser/workbench/workbench.html), domain model YAMLs.
- [tests](vscode-file://vscode-app/c:/Tools/Microsoft%20VS%20Code/resources/app/out/vs/code/electron-browser/workbench/workbench.html) (empty), [logs](vscode-file://vscode-app/c:/Tools/Microsoft%20VS%20Code/resources/app/out/vs/code/electron-browser/workbench/workbench.html), [target](vscode-file://vscode-app/c:/Tools/Microsoft%20VS%20Code/resources/app/out/vs/code/electron-browser/workbench/workbench.html) (compiled artifacts), placeholders [seeds](vscode-file://vscode-app/c:/Tools/Microsoft%20VS%20Code/resources/app/out/vs/code/electron-browser/workbench/workbench.html), [snapshots](vscode-file://vscode-app/c:/Tools/Microsoft%20VS%20Code/resources/app/out/vs/code/electron-browser/workbench/workbench.html).

## Workflow Overview
```mermaid
flowchart LR

  Raw[Raw Snowflake Schema] --> STG[Staging Views]

  STG --> INT["Intermediate (views / ephemeral)"]

  INT --> MARTS[Marts Tables]

  MARTS --> Consumers[Analytics / BI]
```

## Local Development

- Configure Snowflake profile.
- Build: `dbt run` (models) or `dbt build` (models + tests when added).
- Narrow scope: `dbt run --select +models/marts/finance`.
- Inspect compiled SQL in [compiled](vscode-file://vscode-app/c:/Tools/Microsoft%20VS%20Code/resources/app/out/vs/code/electron-browser/workbench/workbench.html).

## CI/CD

- Planned GitHub Actions: install adapter, `dbt deps` (once packages exist), `dbt build --warn-error`, generate docs, publish artifacts.
- Future: manifest diff, freshness checks, test coverage badge.

## Extensibility

- Add `packages.yml` (e.g. `dbt_utils`, `dbt_expectations`).
- Introduce tests, contracts, snapshots (SCD), metrics/exposures, PII meta tags, clustering strategy refinements.

## Conventions & Standards

- Prefixes: `stg_`, `int_`; marts unprefixed.
- Snake_case columns; avoid `SELECT *` in marts.
- Always use `ref()`/`source()` for dependencies.
- Ephemeral for small reusable logic.

## Troubleshooting

- Missing data: review staging views.
- Incremental gaps: full-refresh incremental model.
- Ephemeral “skipped” in run output: expected.
- Lineage: `dbt ls --select <model>+`.
- Docs mismatch: re-run `dbt docs generate`.

## Changelog

- Version 1.0.0 initial setup; increment on breaking schema/contract changes.

## License / Ownership

- License: TBD.
- Primary owner: Data Engineering team; add secondary maintainer + escalation channel in future revisions.