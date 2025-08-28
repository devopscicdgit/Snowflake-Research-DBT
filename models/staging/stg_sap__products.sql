with source as (
    select * from {{ source('dbt_portfolio', 'products') }}
),

columns_renamed as (

    select
        id as product_id,
        name as product_name,
        monthly_cost_usd,
        access_level,
        max_classes_per_month,
        is_family_plan,
        is_active
    from source

),

type_casts_applied as (

    select
        product_id,
        product_name,
        monthly_cost_usd,
        access_level,
        try_cast(max_classes_per_month as int) as max_classes_per_month,
        is_family_plan,
        is_active as product_is_active
    from columns_renamed

)

select * from type_casts_applied
