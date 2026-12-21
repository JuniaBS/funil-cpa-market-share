-- Métricas do funil por mês (SQLite / PostgreSQL)
-- Tabela: funil_mensal(mes, mercado, usuarios, novos_usuarios, leads, contas, investimento)

-- 1) Conversões, custos e market share por mês, com o CPA do mês anterior
WITH metricas AS (
    SELECT
        mes,
        1.0 * leads  / usuarios      AS conv_usuario_lead,
        1.0 * contas / leads         AS conv_lead_conta,
        1.0 * investimento / leads   AS cpl,
        1.0 * investimento / contas  AS cpa,
        1.0 * contas / mercado       AS market_share
    FROM funil_mensal
)
SELECT
    metricas.*,
    LAG(cpa) OVER (ORDER BY mes)              AS cpa_mes_anterior,
    cpa / LAG(cpa) OVER (ORDER BY mes) - 1    AS variacao_cpa
FROM metricas
ORDER BY mes;

-- 2) Custo de cada conta adicional entre o primeiro e o último mês
WITH primeiro AS (SELECT * FROM funil_mensal ORDER BY mes LIMIT 1),
     ultimo   AS (SELECT * FROM funil_mensal ORDER BY mes DESC LIMIT 1)
SELECT
    1.0 * ultimo.investimento / ultimo.contas  AS cpa_medio_atual,
    1.0 * (ultimo.investimento - primeiro.investimento)
        / (ultimo.contas - primeiro.contas)    AS custo_por_conta_adicional
FROM primeiro CROSS JOIN ultimo;
