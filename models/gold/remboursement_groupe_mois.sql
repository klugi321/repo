with fait as (

    select * from {{ ref('faitprestationligne') }}

),

groupe as (

    select * from {{ ref('dimgroupe') }}

),

date as (

    select * from {{ ref('dimdate') }}

),

-- Agrégation : remboursements par groupe et par mois
final as (

    select
        fait.id_groupe,
        groupe.nom_groupe,
        date.annee,
        date.mois,
        date.nom_mois,

        count(*) as nb_lignes,
        sum(fait.montant_reclame) as montant_reclame,
        sum(fait.montant_rembourse) as montant_rembourse,
        sum(fait.montant_non_rembourse) as montant_non_rembourse

    from fait

    left join groupe
        on fait.id_groupe = groupe.id_groupe

    inner join date
        on fait.date_key = date.date_key

    group by
        fait.id_groupe,
        groupe.nom_groupe,
        date.annee,
        date.mois,
        date.nom_mois

)

select * from final
