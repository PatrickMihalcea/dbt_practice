{% macro discounted_amount(extended_price_column, discount_percentage_column, scale=2) %}
    round({{ extended_price_column }} * (1 - {{ discount_percentage_column }}), {{ scale }})
{% endmacro %}
