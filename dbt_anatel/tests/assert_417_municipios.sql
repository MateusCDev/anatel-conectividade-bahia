-- Garante que cada ano (2021-2025) tenha exatamente 417 municípios distintos da Bahia
-- e que o total do mart seja 417 municípios distintos e 2.085 registros.
with por_ano as (
    select
        ano,
        count(distinct codigo_municipio) as municipios_distintos,
        count(*) as total_registros
    from {{ ref('mart_conectividade_bahia') }}
    group by ano
),

total_geral as (
    select
        cast(null as integer) as ano,
        count(distinct codigo_municipio) as municipios_distintos,
        count(*) as total_registros
    from {{ ref('mart_conectividade_bahia') }}
)

select *
from por_ano
where municipios_distintos != 417
   or total_registros != 417

union all

select *
from total_geral
where municipios_distintos != 417
   or total_registros != 2085
