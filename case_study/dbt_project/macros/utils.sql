{% macro cents_to_euros(column_name) %}
    -- Convierte importes en céntimos a euros con 2 decimales.
    ({{ column_name }} / 100.0)::numeric(12, 2)
{% endmacro %}

{% macro default_currency(column_name) %}
    -- Asigna EUR cuando la moneda viene vacía o nula.
    coalesce(nullif(trim({{ column_name }}), ''), 'EUR')
{% endmacro %}
