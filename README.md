# Conectividade Digital na Bahia — Pipeline Anatel & IBGE

Projeto de análise e engenharia de dados combinando indicadores da **Anatel** (IBC 2021–2025, cobrindo os **417 municípios da Bahia**, com **2.085 registros**) e dados do **IBGE** para avaliar cobertura 4G/5G e competitividade regional.

## Arquitetura (Medallion)
- **Bronze:** ingestão e preservação dos dados brutos (concluída).
- **Silver:** limpeza, padronização, validações de qualidade e testes negativos (em andamento).
- **Gold:** modelagem analítica para consumo em SQL e visualização executiva.

## Stack utilizada
- **Python & Pandas** (Google Colab)
- **DuckDB & SQL** (CTEs, joins, agregações e exploração no notebook `02_exploracao_anatel.ipynb`)
- **Looker Studio** para visualização de indicadores

## Links
- Portfólio: [mateuscdev.github.io](https://mateuscdev.github.io/)
- Artigos no Medium: [medium.com/@mateus.cesararaujo](https://medium.com/@mateus.cesararaujo)
- LinkedIn: [linkedin.com/in/mateusca](https://www.linkedin.com/in/mateusca/)
