{# Convertit en date une colonne qui peut être du texte ou un entier AAAAMMJJ, ou déjà un date #}
{% macro convertir_date(colonne) -%}
    coalesce(
        try_convert(date, trim(cast({{ colonne }} as varchar(10))), 112),
        try_convert(date, trim(cast({{ colonne }} as varchar(10))))
    )
{%- endmacro %}
