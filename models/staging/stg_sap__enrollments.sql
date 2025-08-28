with source as (
    
    select * from {{ source('dbt_portfolio', 'enrollments') }}

),

columns_renamed as (

    select
        id as enrollment_id,
        customer_id,
        membership_id as product_id,
        location_id,
        CAST(enrolled_at AS TIMESTAMP_NTZ) as enrolled_at,
        CAST(cancelled_at AS TIMESTAMP_NTZ) as cancelled_at,
        is_active
    from source

)

select * from columns_renamed
