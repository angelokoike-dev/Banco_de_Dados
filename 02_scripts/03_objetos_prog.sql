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

