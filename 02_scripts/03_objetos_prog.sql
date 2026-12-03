-- =========================================
-- PROJETO: BANCO DE DADOS DE EVENTOS
-- SCRIPT: 03 - OBJETOS PROGRAMÁVEIS
-- =========================================

USE projeto_db_eventos;

-- PROCEDURES
-- Criar procedures neste arquivo


DELIMITER $$

CREATE PROCEDURE sp_registrar_item_pedido_v2
(
    IN p_id_pedido INT,
    IN p_id_lote INT,
    IN p_quantidade INT
)
BEGIN
    DECLARE v_qtd INT;
    DECLARE v_preco DECIMAL(10,2);

    IF NOT EXISTS (
        SELECT 1
        FROM lote_ingresso
        WHERE id_lote = p_id_lote
    ) THEN
        SIGNAL SQLSTATE '45000'
        SET MESSAGE_TEXT = 'Lote não encontrado';
    END IF;

    SELECT qtd_disponivel,
           preco_unitario
    INTO v_qtd,
         v_preco
    FROM lote_ingresso
    WHERE id_lote = p_id_lote;

    IF v_qtd < p_quantidade THEN
        SIGNAL SQLSTATE '45000'
        SET MESSAGE_TEXT = 'Ingressos insuficientes no lote';
    END IF;

    INSERT INTO item_pedido
    (
        id_pedido,
        id_lote,
        quantidade,
        preco_unitario_pago,
        subtotal
    )
    VALUES
    (
        p_id_pedido,
        p_id_lote,
        p_quantidade,
        v_preco,
        p_quantidade * v_preco
    );

    UPDATE pedido
    SET valor_total =
        valor_total + (p_quantidade * v_preco)
    WHERE id_pedido = p_id_pedido;

END$$

DELIMITER ; 
CALL sp_registrar_item_pedido_v2(2, 2, 1);

CALL sp_registrar_item_pedido_v2(2, 2, 999);

-- FUNCTIONS
-- Criar functions neste arquivo
DELIMITER $$

CREATE FUNCTION fn_calcular_taxa_servico(valor_base DECIMAL(10,2))
RETURNS DECIMAL(10,2)
DETERMINISTIC
BEGIN
    DECLARE taxa DECIMAL(10,2);

    IF valor_base <= 200.00 THEN
        SET taxa = valor_base * 0.10;
    ELSE
        SET taxa = valor_base * 0.08;
    END IF;

    RETURN taxa;
END$$

DELIMITER ;

SELECT fn_calcular_taxa_servico(500.00);
SELECT fn_calcular_taxa_servico(160.00);
SELECT valor_total, fn_calcular_taxa_servico(valor_total) AS taxa_calculada
FROM pedido;

DELIMITER $$

CREATE FUNCTION fn_percentual_ocupacao(idEvento INT)
RETURNS DECIMAL(5,2)
DETERMINISTIC
BEGIN
    DECLARE capacidade INT;
    DECLARE vendidos INT;
    DECLARE percentual DECIMAL(5,2);

    SELECT l.capacidade_maxima
    INTO capacidade
    FROM evento e
    INNER JOIN local l ON e.id_local = l.id_local
    WHERE e.id_evento = idEvento;

    SELECT COALESCE(SUM(ip.quantidade), 0)
    INTO vendidos
    FROM lote_ingresso li
    INNER JOIN item_pedido ip
        ON li.id_lote = ip.id_lote
    WHERE li.id_evento = idEvento;

    SET percentual = (vendidos / capacidade) * 100;

    RETURN ROUND(percentual, 2);
END$$

--- TRIGGER 
-- Criar functions neste arquivo
DELIMITER ;

SELECT id_evento, id_evento,fn_percentual_ocupacao(id_evento) AS percentual_ocupacao
FROM evento;
SELECT fn_percentual_ocupacao(4) AS percentual_ocupacao;

DELIMITER $$

DROP TRIGGER IF EXISTS trg_baixar_ingressos_lote;

DELIMITER $$

CREATE TRIGGER trg_baixar_ingressos_lote
AFTER INSERT ON item_pedido
FOR EACH ROW
BEGIN
    UPDATE lote_ingresso
    SET qtd_disponivel = GREATEST(0, qtd_disponivel - NEW.quantidade)
    WHERE id_lote = NEW.id_lote;
END$$

DELIMITER ;

SELECT id_lote, nome_lote, qtd_disponivel
FROM lote_ingresso
WHERE id_lote = 1;

INSERT INTO item_pedido
(id_pedido, id_lote, quantidade, preco_unitario_pago, subtotal)
VALUES
(1, 1, 2, 35.00, 100.00);

SELECT id_lote, nome_lote, qtd_disponivel
FROM lote_ingresso
WHERE id_lote = 2;
   
INSERT INTO item_pedido
(id_pedido, id_lote, quantidade, preco_unitario_pago, subtotal)
VALUES
(1, 2, 5, 80.00, 400.00);

 VIEWS
-- Criar functions neste arquivo
CREATE VIEW vw_relatorio_eventos AS
SELECT
    e.id_evento,
    e.titulo AS evento,
    o.nome_razao_social AS organizador,
    COALESCE(SUM(ip.quantidade), 0) AS total_ingressos_vendidos,
    COALESCE(SUM(ip.subtotal), 0) AS receita_bruta,
    COALESCE(SUM(ip.subtotal), 0) - COALESCE(SUM(p.taxa_servico), 0) AS receita_liquida
FROM evento e
INNER JOIN organizador o
    ON e.id_organizador = o.id_organizador
LEFT JOIN lote_ingresso li
    ON e.id_evento = li.id_evento
LEFT JOIN item_pedido ip
    ON li.id_lote = ip.id_lote
LEFT JOIN pedido p
    ON ip.id_pedido = p.id_pedido
GROUP BY
    e.id_evento,
    e.titulo,
    o.nome_razao_social;
    
    SELECT * FROM vw_relatorio_eventos
ORDER BY receita_bruta DESC;

CREATE OR REPLACE VIEW vw_participantes_eventos AS
SELECT
    pa.id_participante,
    pa.nome_completo,
    pa.cpf,
    pa.email,
    e.id_evento,
    e.titulo AS evento,
    li.nome_lote AS lote_adquirido,
    p.id_pedido,
    p.status AS status_pedido,
    ip.quantidade,
    ip.subtotal
FROM participante pa
INNER JOIN pedido p
    ON pa.id_participante = p.id_participante
INNER JOIN item_pedido ip
    ON p.id_pedido = ip.id_pedido
INNER JOIN lote_ingresso li
    ON ip.id_lote = li.id_lote
INNER JOIN evento e
    ON li.id_evento = e.id_evento;
    
    SELECT * FROM vw_participantes_eventos;




