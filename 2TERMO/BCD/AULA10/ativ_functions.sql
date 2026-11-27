-- ATIVIDADE AMPLIADA - AULAS 14 E 15

-- 1. FUNCTION calcular_total_item
DELIMITER $$
CREATE FUNCTION calcular_total_item
(
    p_preco DECIMAL(10,2), p_quantidade INT
)
RETURNS DECIMAL(10,2)
DETERMINISTIC
BEGIN
    RETURN p_preco * p_quantidade;
END $$
DELIMITER ;

SELECT nome, preco, calcular_total_item(preco, 5) AS Total_5_Unidades
FROM produto;

-- 2. FUNCTION classificar_fidelidade
DELIMITER $$
CREATE FUNCTION classificar_fidelidade
(
    p_pontos INT
)
RETURNS varchar(20)
DETERMINISTIC
BEGIN
    IF p_pontos >= 500 THEN
        RETURN 'OURO';
    ELSEIF p_pontos >= 200 THEN
        RETURN 'PRATA';
    ELSE 
        RETURN 'BRONZE';
    END IF;
END $$
DELIMITER ;

SELECT nome, pontos_fidelidade, classificar_fidelidade (pontos_fidelidade) AS Nivel
FROM cliente;

-- 3. FUNCTION calcular_desconto
DELIMITER $$
CREATE FUNCTION calcular_desconto
(
    p_valor DECIMAL(10,2),
    p_pontos INT
)
RETURNS DECIMAL(10,2)
DETERMINISTIC
BEGIN
    DECLARE v_percentual DECIMAL (5,2);
    IF p_pontos >= 500 THEN
        SET v_percentual = 0.15;
    ELSEIF p_pontos >= 200 THEN
        SET v_pencentual = 0.13;
    ELSE
        SET V_percentual = 0;
    END IF;
    RETURN p_valor * v_percentual;
END $$
DELIMITER ;

SELECT calcular_desconto(200.00, 1200) AS valor_desconto;

-- 4. FUNCTION situacao_estoque
DELIMITER $$
CREATE FUNCTION SITUACAO_ESTOQUE
(
    p_quantidade INT
)
RETURNS VARCHAR(20)
DETERMINISTIC
BEGIN
    IF p_quantidade = 0 THEN
        RETURN 'SEM ESSTOQUE';
    ELSEIF p_quantidade <= 10 THEN
        RETURN 'ESTOQUE BAIXO';
    ELSE
        RETURN 'ESTOQUE NORMAL';
    END IF
END $$
DELIMITER

SELECT id_produto, situacao_estoque(quantidade) AS situacao_estoque FROM estoque;

-- 5. TESTAR TODAS EM SELECT