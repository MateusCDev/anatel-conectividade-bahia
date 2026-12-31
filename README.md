# Conectividade Digital na Bahia — Pipeline Anatel & IBGE

Projeto de análise e engenharia de dados combinando indicadores da **Anatel** (IBC 2021–2025, cobrindo os **417 municípios da Bahia**, com **2.085 registros**) e dados do **IBGE** para avaliar cobertura 4G/5G e competitividade regional.

## Arquitetura (Medallion)
- **Bronze:** ingestão e preservação dos dados brutos (concluída).
- **Silver:** limpeza, padronização, validações de qualidade e testes negativos (em andamento).
- **Gold:** modelagem analítica para consumo em SQL e visualização executiva.

## Stack utilizada
- **Python & Pandas** (Google Colab)
- **DuckDB & SQL** (CTEs, joins, agregações e exploração no notebook `02_exploracao_anatel.ipynb`)
- **dbt-core & dbt-duckdb** (transformação, testes de qualidade e documentação em `dbt_anatel/`)
- **Looker Studio** para visualização de indicadores

## Camada dbt (`dbt_anatel/`)
A pasta `dbt_anatel/` implementa as transformações SQL sobre o arquivo DuckDB/Parquet local usando `dbt-core` e `dbt-duckdb`, sem alterar os notebooks existentes:

- **`models/staging/sources.yml` (Bronze):** mapeia `data/bronze/ibc_municipios_originais.parquet` (dados brutos do IBC da Anatel, 27.850 linhas).
- **`models/staging/stg_anatel_ibc.sql` (Silver — `view`):** faz limpeza, conversão de vírgula para ponto, tipagem, normalização da escala de `Cobertura área agricultável` em 2025, tratamento de `'-'` como `NULL`, criação da chave `municipio_ano_id` e filtro para a Bahia (`UF = 'BA'`, 2021–2025).
- **`models/marts/mart_conectividade_bahia.sql` (Gold — `table`):** referencia `stg_anatel_ibc` via `ref()` e calcula variação anual do IBC (absoluta e percentual), variação da cobertura 4G/5G (p.p.), flag `possui_fibra`, `faixa_cobertura_4g5g` e `ranking_ibc_ba_ano`.
- **Qualidade de dados:** testes `not_null`, `unique` e `accepted_values` em `schema.yml`, além do teste singular `tests/assert_417_municipios.sql` garantindo os 417 municípios da Bahia em cada ano (2.085 registros no total).

### Como rodar localmente
Com o ambiente virtual ativado e os dados Bronze em `data/bronze/ibc_municipios_originais.parquet`:

```bash
cd dbt_anatel
dbt debug --profiles-dir .
dbt build --profiles-dir .
dbt docs generate --profiles-dir .
dbt docs serve --profiles-dir .
```

## Links
- Portfólio: [mateuscdev.github.io](https://mateuscdev.github.io/)
- Artigos no Medium: [medium.com/@mateus.cesararaujo](https://medium.com/@mateus.cesararaujo)
- LinkedIn: [linkedin.com/in/mateusca](https://www.linkedin.com/in/mateusca/)
