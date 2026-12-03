-- =========================================
-- PROJETO: BANCO DE DADOS DE EVENTOS
-- SCRIPT: 04 - DQL (CONSULTAS)
-- =========================================

USE projeto_db_eventos;

-- CONSULTAS SIMPLES
-- SELECT ...

SELECT * FROM log_alteracao_preco;

-- CONSULTAS COM JOIN
-- SELECT ...
SELECT l.id_log, li.nome_lote, l.preco_antigo, l.preco_novo, l.alterado_por, l.data_alteracao
FROM log_alteracao_preco l
INNER JOIN lote_ingresso li ON l.id_lote = li.id_lote;

-- CONSULTAS COM AGRUPAMENTO
-- SELECT ... GROUP BY ...

-- CONSULTAS COM SUBCONSULTAS
-- SELECT ...
