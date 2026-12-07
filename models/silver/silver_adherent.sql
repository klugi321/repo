with adherent as (

    select * from {{ source('dbo', 'adherent') }}

),

final as (

    select
        trim(id_adherent) as id_adherent,
        trim(id_groupe) as id_groupe,
        {{ majuscule_initiale('prenom') }} as prenom,
        {{ majuscule_initiale('nom') }} as nom,
        {{ majuscule_initiale('prenom') }} + ' ' + {{ majuscule_initiale('nom') }} as nom_complet,
        {{ convertir_date('date_naissance') }} as date_naissance

    from adherent

)

select * from final
