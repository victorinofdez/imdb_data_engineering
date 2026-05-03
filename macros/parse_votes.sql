{% macro parse_votes(column) %}
    case
        when upper({{ column }}) like '%M%'
            then (replace(replace(upper({{ column }}), 'M', ''), ',', '')::float * 1000000)::int
        when upper({{ column }}) like '%K%'
            then (replace(replace(upper({{ column }}), 'K', ''), ',', '')::float * 1000)::int
        else replace({{ column }}, ',', '')::int
    end
{% endmacro %}