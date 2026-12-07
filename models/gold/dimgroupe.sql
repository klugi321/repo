with groupe as (

    select * from {{ ref('silver_groupe') }}

),

final as (

    select
        id_groupe,
        nom_groupe,
        secteur,
        region

    from groupe

)

select * from final
