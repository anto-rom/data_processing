{% macro generate_schema_name(custom_schema, node) -%}
    {#- Devuelve el esquema tal cual, sin el prefijo del esquema destino. -#}
    {%- if custom_schema is none -%}
        {{ target.schema }}
    {%- else -%}
        {{ custom_schema | trim }}
    {%- endif -%}
{%- endmacro %}
