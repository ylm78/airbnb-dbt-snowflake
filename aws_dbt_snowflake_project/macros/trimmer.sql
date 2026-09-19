{% macro trimmer(column_name,node) %}
    {{col | trim | upper()}}
    
{% endmacro %}