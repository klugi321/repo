{# Post-hook : applique le Dynamic Data Masking de Fabric aux colonnes qui déclarent
   config.meta.masque dans leur fichier YAML. Nécessaire à chaque run, car dbt recrée les tables
   (materialized: table), ce qui efface les masques. #}
{% macro appliquer_masques() -%}
    {%- if execute -%}
        {%- set instructions = [] -%}
        {%- for nom_colonne, colonne in model.columns.items() -%}
            {%- set meta = colonne.get('meta') or {} -%}
            {%- set meta_config = (colonne.get('config') or {}).get('meta') or {} -%}
            {%- set masque = meta.get('masque') or meta_config.get('masque') -%}
            {%- if masque -%}
                {%- do instructions.append("alter table " ~ this ~ " alter column " ~ adapter.quote(nom_colonne) ~ " add masked with (function = '" ~ masque ~ "')") -%}
            {%- endif -%}
        {%- endfor -%}
        {{ instructions | join(';\n') }}
    {%- else -%}
        select 1
    {%- endif -%}
{%- endmacro %}
