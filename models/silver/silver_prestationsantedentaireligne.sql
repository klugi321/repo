with prestationsantedentaireligne as (

    select * from {{ source('dbo', 'prestationsantedentaireligne') }}

),

-- Dédoublonnage sur id_ligne (anomalie L0025)
dedoublonne as (

    select
        *,
        row_number() over (
            partition by trim(id_ligne)
            order by id_prestation, no_ligne
        ) as rn

    from prestationsantedentaireligne

),

final as (

    select
        trim(id_ligne) as id_ligne,
        trim(id_prestation) as id_prestation,
        no_ligne,
        trim(code_service) as code_service,

        -- Montants convertis des cents en dollars
        cast(cast(montant_reclame as decimal(18, 2)) / 100.0 as decimal(12, 2)) as montant_reclame,
        cast(cast(montant_rembourse as decimal(18, 2)) / 100.0 as decimal(12, 2)) as montant_rembourse,

        case upper(trim(statut))
            when 'P' then 'Payée'
            when 'R' then 'Refusée'
            else 'Inconnu'
        end as statut

    from dedoublonne

    where rn = 1

)

select * from final
