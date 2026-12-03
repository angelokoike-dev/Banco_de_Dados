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
USE Gestao_Eventos; 
 
 SELECT pa.nome_completo, COUNT(pe.id_pedido) AS total_pedidos, SUM(pe.valor_total) AS valor_faturado, AVG(pe.valor_total) AS ticket_medio
          FROM participante pa
INNER JOIN pedido pe
    ON pa.id_participante = pe.id_participante
GROUP BY
    pa.nome_completo;

-- CONSULTAS COM SUBCONSULTAS
-- SELECT ...
SELECT l.id_log, li.nome_lote, l.preco_antigo, l.preco_novo, l.alterado_por, l.data_alteracao
FROM log_alteracao_preco l
INNER JOIN lote_ingresso li ON l.id_lote = li.id_lote;
