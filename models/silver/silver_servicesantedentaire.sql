with servicesantedentaire as (

    select * from {{ source('dbo', 'servicesantedentaire') }}

),

final as (

    select
        trim(code_service) as code_service,
        trim(description) as description,
        coalesce(nullif(trim(categorie), ''), 'Non classé') as categorie

    from servicesantedentaire

)

select * from final
