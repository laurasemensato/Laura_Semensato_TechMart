-- =====================================================================
-- HOMOLOGAÇÃO TÉCNICA: TECHMART CORPORATE SYSTEMS (db_techmart)
-- CANDIDATO(A): Laura Nunes Semensato
-- TURMA: 1°DEV | DATA: 09/12
-- ARQUIVO: 03_sprint3_ddl.sql
-- ===================================================================== 
USE db_techmart;

-- 1. PROCEDURE: Aplicar desconto por categoria
DROP PROCEDURE IF EXISTS sp_aplicar_desconto_categoria;
DELIMITER //
CREATE PROCEDURE sp_aplicar_desconto_categoria(
    IN p_id_categoria INT,
    IN p_desconto DECIMAL(5,2)
)
BEGIN
    IF p_desconto <= 0 OR p_desconto > 100 THEN
        SIGNAL SQLSTATE '45000'
        SET MESSAGE_TEXT = 'Erro: A porcentagem de desconto deve ser maior que 0 e menor ou igual a 100.';
    END IF;

    UPDATE produtos
    SET preco_unitario = preco_unitario - (preco_unitario * (p_desconto / 100))
    WHERE id_categoria = p_id_categoria;
END //
DELIMITER ;

-- 2. TRIGGER: Registrar alteração de preço no log de auditoria
DROP TRIGGER IF EXISTS trg_aplicar_desconto_e_log;
DROP TRIGGER IF EXISTS trg_log_alteracao_preco;
DELIMITER //
CREATE TRIGGER trg_log_alteracao_preco
AFTER UPDATE ON produtos
FOR EACH ROW
BEGIN
    IF OLD.preco_unitario <> NEW.preco_unitario THEN
        INSERT INTO log_auditoria_operacoes (tipo_operacao, frase_descritiva, usuario_banco)
        VALUES (
            'ALTERAÇÃO DE PREÇO',
            CONCAT('Alteração de preço no produto ID ', NEW.id_produto, ' (', NEW.nome_produto, '): de R$ ', OLD.preco_unitario, ' para R$ ', NEW.preco_unitario),
            USER()
        );
    END IF;
END //
DELIMITER ;

-- 3. FUNCTION: Classificar fidelidade do cliente
DROP FUNCTION IF EXISTS fn_classificar_fidelidade_cliente;
DELIMITER //
CREATE FUNCTION fn_classificar_fidelidade_cliente (
    p_id_cliente INT
)
RETURNS VARCHAR(50)
DETERMINISTIC
BEGIN
    DECLARE v_total_gasto DECIMAL(10,2);
    DECLARE v_selo VARCHAR(50);

    SELECT COALESCE(SUM(valor_total), 0) INTO v_total_gasto
    FROM pedidos
    WHERE id_cliente = p_id_cliente;

    IF v_total_gasto > 10000 THEN
        SET v_selo = 'Diamante';
    ELSEIF v_total_gasto >= 2000 AND v_total_gasto <= 10000 THEN
        SET v_selo = 'Ouro';
    ELSEIF v_total_gasto > 0 AND v_total_gasto < 2000 THEN
        SET v_selo = 'Prata';
    ELSE
        SET v_selo = 'PROSPECT (SEM COMPRAS)';
    END IF;

    RETURN v_selo;
END //
DELIMITER ;

-- 4. TRIGGER: Barreira de estoque antes de inserir item no pedido
DROP TRIGGER IF EXISTS trg_fu_barreira_estoque;
DROP TRIGGER IF EXISTS trg_bi_barreira_estoque;
DELIMITER //
CREATE TRIGGER trg_bi_barreira_estoque
BEFORE INSERT ON itens_pedido
FOR EACH ROW  
BEGIN 
    DECLARE v_estoque_atual INT;
    
    SELECT estoque INTO v_estoque_atual
    FROM produtos
    WHERE id_produto = NEW.id_produto;

    IF NEW.quantidade > v_estoque_atual THEN 
        SIGNAL SQLSTATE '45000'
        SET MESSAGE_TEXT = 'Erro: Quantidade solicitada excede o estoque disponível na prateleira.';
    END IF;
END // 
DELIMITER ;

-- 5. TRIGGER: Baixa de estoque, atualização do pedido e log
DROP TRIGGER IF EXISTS trg_ai_baixa_atualizar_pedido;
DELIMITER //
CREATE TRIGGER trg_ai_baixa_atualizar_pedido
AFTER INSERT ON itens_pedido
FOR EACH ROW 
BEGIN
    UPDATE produtos
    SET estoque = estoque - NEW.quantidade
    WHERE id_produto = NEW.id_produto;

    UPDATE pedidos
    SET valor_total = valor_total + (NEW.quantidade * NEW.preco_unitario)
    WHERE id_pedido = NEW.id_pedido;

    INSERT INTO log_auditoria_operacoes (tipo_operacao, frase_descritiva, usuario_banco)
    VALUES (
        'BAIXA DE ESTOQUE',
        CONCAT('Baixa de ', NEW.quantidade, ' unidade(s) do produto ID ', NEW.id_produto, ' no pedido ID ', NEW.id_pedido),
        USER()
    );
END // 
DELIMITER ;

-- 6. TRIGGER: Estorno ao deletar item do pedido
DROP TRIGGER IF EXISTS trg_ai_deletar_pedido;
DROP TRIGGER IF EXISTS trg_ad_deletar_item_pedido;
DELIMITER //
CREATE TRIGGER trg_ad_deletar_item_pedido
AFTER DELETE ON itens_pedido
FOR EACH ROW 
BEGIN
    UPDATE produtos
    SET estoque = estoque + OLD.quantidade
    WHERE id_produto = OLD.id_produto;

    UPDATE pedidos
    SET valor_total = valor_total - (OLD.quantidade * OLD.preco_unitario)
    WHERE id_pedido = OLD.id_pedido;

    INSERT INTO log_auditoria_operacoes (tipo_operacao, frase_descritiva, usuario_banco)
    VALUES (
        'ESTORNO DE ITEM',
        CONCAT('Estorno: devolução de ', OLD.quantidade, ' unidade(s) do produto ID ', OLD.id_produto, ' do pedido ID ', OLD.id_pedido),
        USER()
    );
END // 
DELIMITER ;

-- 7. CONTROLE DE ACESSO (DCL)
-- 7.1 Administrador do Banco
CREATE USER IF NOT EXISTS 'admin_dba'@'localhost' IDENTIFIED BY 'Dba@Tech2026';
GRANT ALL PRIVILEGES ON db_techmart.* TO 'admin_dba'@'localhost' WITH GRANT OPTION;

-- 7.2 Gerente Comercial
CREATE USER IF NOT EXISTS 'gerente_comercial'@'localhost' IDENTIFIED BY 'Gerente@2026';
GRANT SELECT ON db_techmart.* TO 'gerente_comercial'@'localhost';
GRANT INSERT, UPDATE, DELETE ON db_techmart.produtos TO 'gerente_comercial'@'localhost';
GRANT EXECUTE ON PROCEDURE db_techmart.sp_aplicar_desconto_categoria TO 'gerente_comercial'@'localhost';
GRANT EXECUTE ON FUNCTION db_techmart.fn_classificar_fidelidade_cliente TO 'gerente_comercial'@'localhost';

-- 7.3 Operador de Caixa (PDV)
CREATE USER IF NOT EXISTS 'operador_pdv'@'localhost' IDENTIFIED BY 'Pdv@2026';
GRANT SELECT ON db_techmart.produtos TO 'operador_pdv'@'localhost';
GRANT SELECT ON db_techmart.clientes TO 'operador_pdv'@'localhost';
GRANT SELECT, INSERT ON db_techmart.pedidos TO 'operador_pdv'@'localhost';
GRANT SELECT, INSERT ON db_techmart.itens_pedido TO 'operador_pdv'@'localhost';

FLUSH PRIVILEGES;


