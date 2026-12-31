{{ config(materialized='table') }}

with staging as (
    select *
    from {{ ref('stg_anatel_ibc') }}
),

with_lag as (
    select
        municipio_ano_id,
        ano,
        codigo_municipio,
        municipio,
        uf,
        ibc,
        cobertura_pop_4g5g,
        densidade_smp,
        hhi_smp,
        densidade_scm,
        hhi_scm,
        adensamento_estacoes,
        fibra,
        cobertura_area_agricultavel,
        lag(ibc) over (partition by codigo_municipio order by ano) as ibc_ano_anterior,
        lag(cobertura_pop_4g5g) over (partition by codigo_municipio order by ano) as cobertura_4g5g_ano_anterior,
        rank() over (partition by ano order by ibc desc) as ranking_ibc_ba_ano
    from staging
)

select
    municipio_ano_id,
    ano,
    codigo_municipio,
    municipio,
    uf,
    ibc,
    ibc_ano_anterior,
    round(ibc - ibc_ano_anterior, 4) as variacao_ibc_anual,
    round(
        case
            when ibc_ano_anterior is not null and ibc_ano_anterior > 0
                then ((ibc - ibc_ano_anterior) / ibc_ano_anterior) * 100.0
            else null
        end,
        2
    ) as variacao_ibc_pct,
    cobertura_pop_4g5g,
    cobertura_4g5g_ano_anterior,
    round((cobertura_pop_4g5g - cobertura_4g5g_ano_anterior) * 100.0, 2) as variacao_cobertura_4g5g_pp,
    densidade_smp,
    hhi_smp,
    densidade_scm,
    hhi_scm,
    adensamento_estacoes,
    fibra,
    case when fibra > 0 then true else false end as possui_fibra,
    cobertura_area_agricultavel,
    ranking_ibc_ba_ano,
    case
        when cobertura_pop_4g5g >= 0.90 then 'Alta (>=90%)'
        when cobertura_pop_4g5g >= 0.70 then 'Media (70%-89%)'
        else 'Baixa (<70%)'
    end as faixa_cobertura_4g5g
from with_lag
