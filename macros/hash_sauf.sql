{# Hash SHA-256 de toutes les colonnes d'une relation, sauf les colonnes de métadonnées.
   T-SQL n'a pas de hash(* except ...) : la liste des colonnes est lue dans la relation.

   Utilisation : {{ hash_sauf(ref('silver_adherent')) }} as hash_diff
                 {{ hash_sauf(ref('silver_adherent'), except=['nom_complet']) }} as hash_diff

   Les colonnes de métadonnées exclues par défaut sont listées ci-dessous (colonnes_metadonnees) ;
   `except` s'ajoute à cette liste. Comparaison insensible à la casse. #}
{% macro hash_sauf(relation, except=[]) -%}
    {%- set colonnes_metadonnees = ['date_chargement', 'source_fichier', 'date_modification'] -%}
    {%- set exclues = (colonnes_metadonnees + except) | map('lower') | list -%}

    {%- if not execute -%}
        cast(null as varchar(64))
    {%- else -%}
        {%- set morceaux = [] -%}
        {%- for colonne in adapter.get_columns_in_relation(relation) -%}
            {%- if colonne.name | lower not in exclues -%}
                {%- do morceaux.append("coalesce(cast(" ~ adapter.quote(colonne.name) ~ " as varchar(8000)), '')") -%}
            {%- endif -%}
        {%- endfor -%}

        {%- if morceaux | length == 0 -%}
            {{ exceptions.raise_compiler_error("hash_sauf : aucune colonne à hacher après exclusion") }}
        {%- endif -%}

        convert(varchar(64), hashbytes('SHA2_256', concat({{ morceaux | join(", '|', ") }})), 2)
    {%- endif -%}
{%- endmacro %}
