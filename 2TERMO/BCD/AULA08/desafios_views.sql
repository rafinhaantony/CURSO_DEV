-- Parte A — Básico Fundamentos
-- 1. Crie vw_produtos_ativos.
CREATE VIEW vw_produtos_ativos_desafios AS
SELECT nome, preco
FROM produto
WHERE ativo = TRUE;

-- 2. Consulte apenas produtos da view com preço maior que R$ 10,00.
SELECT * FROM vw_produtos_ativos_desafios
WHERE preco > 10.00;

-- 3. Liste todas as views do banco.
SELECT TABLE_NAME FROM information_schema.VIEWS
WHERE TABLE_SCHEMA = DATABASE();

-- 4. Exiba a definição de vw_produtos_ativos.
SHOW CREATE VIEW vw_produtos_ativos_desafios;

-- Parte B — Relacionamentos Intermediário
-- 5. Crie vw_produtos_categorias usando INNER JOIN.
CREATE VIEW vw_produtos_categoria_desafio AS
SELECT p.id_produto, p.nome AS Nome_Produto, p.preco, ca.nome AS Categoria
FROM produto AS p
INNER JOIN categoria AS ca
ON ca.id_categoria = p.id_categoria;

-- 6. Crie vw_pedidos_clientes.
CREATE VIEW vw_pedidos_clientes_desafio AS
SELECT p.nome AS Produto, p.valor_total, p.status_pedido, cl.id_cliente, cl.nome_cliente AS Cliente
FROM pedido p
INNER JOIN cliente AS CL;

-- 7. Consulte somente pedidos FINALIZADOS pela view.
SELECT * FROM vw_pedidos_clientes_desafio
WHERE status_pedido = 'FINALIZADO';

-- 8. Crie uma view com pedido, produto, quantidade, preço unitário e
-- subtotal.

-- Parte C — Relatórios Intermediário/
-- Avançado

-- 9. Crie vw_vendas_por_produto com SUM e GROUP BY.

-- 10. Liste os produtos pelo maior faturamento.

-- 11. Crie uma view que apresente todos os clientes e a quantidade de
-- pedidos, inclusive zero.

-- 12. Descubra, pela view anterior, clientes que nunca compraram.

-- Parte D — Manutenção

-- 13. Use CREATE OR REPLACE para acrescentar id_categoria em uma
-- view.

-- 14. Crie uma view simples e teste uma atualização permitida pelo SGBD.

-- 15. Crie uma view de produtos ativos com WITH CHECK OPTION e
-- analise seu efeito.

-- 16. Remova uma view de teste com DROP VIEW IF EXISTS.