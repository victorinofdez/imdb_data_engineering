{% macro parse_duration_min(column) %}
    case
        when {{ column }} like '%h%m%'
            then (regexp_substr({{ column }}, '(\\d+)h', 1, 1, 'e')::int * 60)
                + regexp_substr({{ column }}, '(\\d+)m', 1, 1, 'e')::int
        when {{ column }} like '%h'
            then regexp_substr({{ column }}, '(\\d+)h', 1, 1, 'e')::int * 60
        when {{ column }} like '%m'
            then regexp_substr({{ column }}, '(\\d+)m', 1, 1, 'e')::int
        else null
    end
{% endmacro %}