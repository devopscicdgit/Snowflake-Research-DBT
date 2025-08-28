-- macros/generate_schema_name.sql
{% macro generate_schema_name(custom_schema_name, node) -%}
    {# If a schema is defined in dbt_project.yml or model-level config, use it directly #}
    {% if custom_schema_name is not none %}
        {{ custom_schema_name | trim }}
    {% else %}
        {{ target.schema }}
    {% endif %}
{%- endmacro %}
