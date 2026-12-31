{{ config(materialized='view') }}

with source as (
    select *
    from {{ source('bronze', 'ibc_municipios_originais') }}
),

cleaned as (
    select
        cast(trim("Código Município") as varchar) || '_' || cast(trim("Ano") as varchar) as municipio_ano_id,
        cast(trim("Ano") as integer) as ano,
        cast(trim("Código Município") as integer) as codigo_municipio,
        trim("Município") as municipio,
        trim("UF") as uf,
        cast(replace(trim("IBC"), ',', '.') as double) as ibc,
        cast(replace(trim("Cobertura Pop. 4G5G"), ',', '.') as double) as cobertura_pop_4g5g,
        cast(replace(trim("Densidade SMP"), ',', '.') as double) as densidade_smp,
        cast(trim("HHI SMP") as integer) as hhi_smp,
        cast(replace(trim("Densidade SCM"), ',', '.') as double) as densidade_scm,
        cast(trim("HHI SCM") as integer) as hhi_scm,
        cast(replace(trim("Adensamento Estações"), ',', '.') as double) as adensamento_estacoes,
        cast(replace(trim("Fibra"), ',', '.') as double) as fibra,
        case
            when nullif(nullif(trim("Cobertura área agricultável"), ''), '-') is null then null
            when cast(trim("Ano") as integer) = 2025
                then cast(replace(trim("Cobertura área agricultável"), ',', '.') as double) / 100.0
            else cast(replace(trim("Cobertura área agricultável"), ',', '.') as double)
        end as cobertura_area_agricultavel
    from source
    where trim("UF") = 'BA'
      and cast(trim("Ano") as integer) between 2021 and 2025
)

select *
from cleaned
