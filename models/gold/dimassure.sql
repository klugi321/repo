with adherent as (

    select * from {{ ref('silver_adherent') }}

),

personneacharge as (

    select * from {{ ref('silver_personneacharge') }}

),

-- Fusion des adhérents et des personnes à charge
assure_adherent as (

    select
        id_adherent as id_assure,
        id_adherent,
        id_groupe,
        nom_complet,
        prenom,
        nom,
        date_naissance,
        'Adhérent' as type_assure

    from adherent

),

assure_personneacharge as (

    select
        personneacharge.id_personne_a_charge as id_assure,
        personneacharge.id_adherent,
        adherent.id_groupe,
        personneacharge.nom_complet,
        personneacharge.prenom,
        personneacharge.nom,
        personneacharge.date_naissance,
        personneacharge.lien as type_assure

    from personneacharge

    left join adherent
        on personneacharge.id_adherent = adherent.id_adherent

),

final as (

    select * from assure_adherent

    union all

    select * from assure_personneacharge

)

select * from final
