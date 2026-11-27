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
(p_pontos INT)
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
        SET v_percentual = 0.10;
    ELSEIF p_pontos >= 200 THEN
        SET v_pencentual = 0.05;
    ELSE
        SET V_percentual = 0;
    END IF;
    RETURN p_valor * v_percentual;
END $$
DELIMITER ;

-- 4. FUNCTION situacao_estoque


-- 5. TESTAR TODAS EM SELECT