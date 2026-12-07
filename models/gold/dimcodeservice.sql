with service as (

    select * from {{ ref('silver_servicesantedentaire') }}

),

final as (

    select
        code_service,
        description,
        categorie

    from service

)

select * from final
