with source as (
    
    select * from {{ source('dbt_portfolio', 'locations') }}

),

columns_renamed as (

    select
        id as location_id,
        name as location_name,
        opened_at as date_opened,
        tax_rate
    from source

)

select * from columns_renamed
