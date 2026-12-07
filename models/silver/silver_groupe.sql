with groupe as (

    select * from {{ source('dbo', 'groupe') }}

),

final as (

    select
        trim(id_groupe) as id_groupe,
        {{ majuscule_initiale('nom_groupe') }} as nom_groupe,
        {{ majuscule_initiale('secteur') }} as secteur,
        {{ majuscule_initiale('region') }} as region

    from groupe

)

select * from final
