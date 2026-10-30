-- this is the another example that we are taking about, and 
{{% macro clean_department(column_name) %}
    INITCAP(TRIM({{ column_name }}))
{% endmacro %}


{{% macro clean_employee(column_name) %}
    UPPER(TRIM({{ column_name }}))
{% endmacro %}