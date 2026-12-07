{# T-SQL n'a pas INITCAP : met la première lettre en majuscule, le reste en minuscules #}
{% macro majuscule_initiale(colonne) -%}
    case
        when nullif(trim({{ colonne }}), '') is null then null
        else upper(left(trim({{ colonne }}), 1)) + lower(substring(trim({{ colonne }}), 2, len(trim({{ colonne }}))))
    end
{%- endmacro %}
