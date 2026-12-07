with prestationsantedentaire as (

    select * from {{ source('dbo', 'prestationsantedentaire') }}

),

final as (

    select
        trim(NO_PREST) as id_prestation,
        trim(NO_ADH) as id_adherent,
        nullif(trim(NO_PAC), '') as id_personne_a_charge,
        try_convert(date, trim(DT_SERV)) as date_service

    from prestationsantedentaire

)

select * from final
