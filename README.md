# Crescer ficou caro: funil, CPA e market share

Uma fintech de conta digital para pequenas empresas ganhou participação em um mercado que encolheu, mas passou a pagar **três vezes mais por conta aberta**. Este projeto investiga de onde veio esse custo e o que seria preciso para chegar a 6% de market share.

**Tecnologias:** Python (pandas, NumPy, Matplotlib) e SQL

> **Sobre os dados:** esta é uma análise de dados fictícios, feita para estudo. A empresa não existe, e os números não representam o setor financeiro real. Aqui, *lead* é quem começou o cadastro no site.

## Principais achados

| Indicador | abr/21 | abr/22 |
|---|---:|---:|
| Market share | 4,1% | 5,5% |
| Investimento mensal | R$ 250 mil | R$ 974 mil |
| CPA (custo por conta aberta) | R$ 114 | R$ 363 |
| Usuário → lead | 0,71% | 0,78% |
| Lead → conta | 29,6% | 22,8% |

**1. O investimento cresceu muito mais que o resultado.** Ele subiu 289%, contra 23% das contas abertas.

![Índice de investimento, contas e mercado](img/01_indice.png)

**2. O tráfego ficou caro.** O custo por usuário explica cerca de 86% da alta do CPA, e a queda de lead → conta, 23%. A melhora de usuário → lead compensou 8%.

![Decomposição da alta do CPA](img/02_decomposicao_cpa.png)

**3. Usar o CPA médio subestima o investimento.** A estimativa simples indica R$ 83 mil a mais por mês para chegar a 6%. Pelo custo da conta *adicional*, a estimativa fica entre R$ 250 mil e R$ 570 mil.

![Cenários de investimento](img/04_cenarios.png)

## Recomendação

Melhorar o fechamento antes de aumentar o investimento. Levar lead → conta de 22,8% para cerca de 24,8% bastaria para os 6%, com o mesmo tráfego. Em paralelo, abrir o custo por canal para descobrir onde o tráfego encareceu.

## Método

- **Decomposição logarítmica** do CPA em custo por usuário e duas taxas de conversão
- **Custo marginal** estimado por regressão linear, comparação ponta a ponta e elasticidade constante

## Limitações

- São 13 meses de dados: as regressões mostram associação, não causa (R² de 0,51 e 0,35).
- Não há dados por canal de mídia.
- Um lead pode virar conta no mês seguinte, então a conversão mensal é uma aproximação.
- A decomposição compara só o primeiro e o último mês.

## O que há no repositório

| Arquivo | Conteúdo |
|---|---|
| [`analise.ipynb`](analise.ipynb) | Análise completa em Python, com os gráficos |
| [`sql/metricas.sql`](sql/metricas.sql) | Métricas do funil e custo por conta adicional em SQL |
| [`dados/funil_mensal.csv`](dados/funil_mensal.csv) | Base mensal, de abr/2021 a abr/2022 |

## Como rodar

```bash
pip install -r requirements.txt
jupyter notebook analise.ipynb
```
