{{ config(severity='warn') }}

-- Anomalie voulue : L0091 (remboursé supérieur au réclamé)
with lignes as (

    select * from {{ ref('silver_prestationsantedentaireligne') }}

),

final as (

    select
        id_ligne,
        montant_reclame,
        montant_rembourse

    from lignes

    where montant_rembourse > montant_reclame

)

select * from final
