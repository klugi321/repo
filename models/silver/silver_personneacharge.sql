with personneacharge as (

    select * from {{ source('dbo', 'personneacharge') }}

),

final as (

    select
        trim(id_personne_a_charge) as id_personne_a_charge,
        trim(id_adherent) as id_adherent,
        {{ majuscule_initiale('prenom') }} as prenom,
        {{ majuscule_initiale('nom') }} as nom,
        {{ majuscule_initiale('prenom') }} + ' ' + {{ majuscule_initiale('nom') }} as nom_complet,
        {{ convertir_date('date_naissance') }} as date_naissance,

        case upper(trim(lien))
            when 'C' then 'Conjoint'
            when 'E' then 'Enfant'
            else 'Inconnu'
        end as lien

    from personneacharge

)

select * from final
