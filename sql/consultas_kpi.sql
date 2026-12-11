-- Consultas dos 5 KPIs — Dashboard de Exames
-- Tabela de origem: exames_ficticios.csv importada como `exames_ficticios` (ver `schema.sql`)
-- (colunas: id_exame, id_paciente_ficticio, data_coleta, setor, exame,
--  unidade, valor, valor_referencia, alterado, tempo_liberacao_horas, status)

-- Q1 — Volume de exames por dia e por setor
SELECT data_coleta, setor, COUNT(*) AS volume
FROM exames_ficticios
GROUP BY data_coleta, setor
ORDER BY data_coleta, setor;

-- Q2 — Tempo médio de liberação (geral e por setor)
SELECT setor,
       ROUND(AVG(tempo_liberacao_horas), 1) AS tempo_medio_horas,
       ROUND(MAX(tempo_liberacao_horas), 1) AS tempo_maximo_horas
FROM exames_ficticios
GROUP BY setor
ORDER BY tempo_medio_horas DESC;

-- Q3 — Taxa de resultados alterados (geral e por exame)
SELECT exame,
       COUNT(*) AS total,
       SUM(CASE WHEN alterado = 'sim' THEN 1 ELSE 0 END) AS alterados,
       ROUND(100.0 * SUM(CASE WHEN alterado = 'sim' THEN 1 ELSE 0 END) / COUNT(*), 1) AS pct_alterados
FROM exames_ficticios
GROUP BY exame
ORDER BY pct_alterados DESC;

-- Q4 — Top 5 exames mais solicitados
SELECT exame, COUNT(*) AS total
FROM exames_ficticios
GROUP BY exame
ORDER BY total DESC
LIMIT 5;

-- Q5 — Retrabalho / atraso: exames liberados acima de 24h (SLA)
SELECT setor, COUNT(*) AS acima_de_24h,
       ROUND(100.0 * COUNT(*) / (SELECT COUNT(*) FROM exames_ficticios), 1) AS pct_do_total
FROM exames_ficticios
WHERE tempo_liberacao_horas > 24
GROUP BY setor
ORDER BY acima_de_24h DESC;
