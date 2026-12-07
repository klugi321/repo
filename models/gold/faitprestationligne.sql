with ligne as (

    select * from {{ ref('silver_prestationsantedentaireligne') }}

),

prestation as (

    select * from {{ ref('silver_prestationsantedentaire') }}

),

adherent as (

    select * from {{ ref('silver_adherent') }}

),

assure as (

    select * from {{ ref('dimassure') }}

),

-- Grain : une ligne de prestation
-- L'assuré est la personne à charge si présente, sinon l'adhérent
final as (

    select
        ligne.id_ligne,
        ligne.id_prestation,
        ligne.no_ligne,
        prestation.id_adherent,
        coalesce(prestation.id_personne_a_charge, prestation.id_adherent) as id_assure,
        adherent.id_groupe,
        ligne.code_service,
        year(prestation.date_service) * 10000 + month(prestation.date_service) * 100 + day(prestation.date_service) as date_key,
        prestation.date_service,
        ligne.statut,
        ligne.montant_reclame,
        ligne.montant_rembourse,
        ligne.montant_reclame - ligne.montant_rembourse as montant_non_rembourse,

        case
            when ligne.montant_rembourse > ligne.montant_reclame then 1
            else 0
        end as indicateur_montant_incoherent,

        datediff(year, assure.date_naissance, prestation.date_service)
            - case
                when dateadd(year, datediff(year, assure.date_naissance, prestation.date_service), assure.date_naissance) > prestation.date_service then 1
                else 0
            end as age_au_service

    from ligne

    inner join prestation
        on ligne.id_prestation = prestation.id_prestation

    left join adherent
        on prestation.id_adherent = adherent.id_adherent

    left join assure
        on coalesce(prestation.id_personne_a_charge, prestation.id_adherent) = assure.id_assure

)

select * from final
