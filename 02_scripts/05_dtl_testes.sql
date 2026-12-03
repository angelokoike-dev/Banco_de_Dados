-- =========================================
-- PROJETO: BANCO DE DADOS DE EVENTOS
-- SCRIPT: 05 - TESTES
-- =========================================

USE projeto_db_eventos;

-- TESTES DE INSERÇÃO
-- INSERT ...
INSERT INTO organizador
(tipo_pessoa, nome_razao_social, documento, email, telefone)
VALUES
('PF', 'João da Silva', '123.456.789-01', 'joao.silva@email.com', '(11) 99999-1111'),

('PF', 'Bete Oliveira', '987.654.321-00', 'maria.oliveira@email.com', '(11) 98888-2222'),

('PJ', 'Tech Solutions LTDA', '12.345.678/0001-90', 'contato@techsolutions.com.br', '(11) 3777-3333'),

('PJ', 'Eventos Brasil SA', '98.765.432/0001-10', 'atendimento@eventosbrasil.com.br', '(11) 3666-4444');


-- TESTES DE ATUALIZAÇÃO
-- UPDATE ...
UPDATE pedido
    SET valor_total =
        valor_total + (p_quantidade * v_preco)
    WHERE id_pedido = p_id_pedido;

-- TESTES DE EXCLUSÃO
-- DELETE ...
DELETE FROM local
WHERE id_local = 3;

-- TESTES DE CONSULTAS
-- SELECT ...
  USE Gestao_Eventos;
   
   SELECT  o.id_organizador, o.nome_razao_social
            FROM organizador o
LEFT JOIN evento e
    ON o.id_organizador = e.id_organizador
WHERE e.id_evento IS NULL; 

-- TESTES DE PROCEDURES
-- CALL ...
CALL sp_registrar_item_pedido_v2(2, 2, 1);

CALL sp_registrar_item_pedido_v2(2, 2, 999)

-- TESTES DE TRIGGERS
-- Verificar funcionamento ...
SELECT id_lote, nome_lote, preco_unitario
FROM lote_ingresso
WHERE id_lote = 1;

UPDATE lote_ingresso
SET preco_unitario = 75.00
WHERE id_lote = 1;
