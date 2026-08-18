-- Verificações de qualidade antes das análises

-- Pedidos sem cliente válido
SELECT p.id_pedido
FROM pedidos p
LEFT JOIN clientes c ON c.id_cliente = p.id_cliente
WHERE c.id_cliente IS NULL;

-- Itens sem produto válido
SELECT i.id_pedido, i.id_produto
FROM itens_pedido i
LEFT JOIN produtos pr ON pr.id_produto = i.id_produto
WHERE pr.id_produto IS NULL;

-- Quantidades ou preços inválidos
SELECT *
FROM itens_pedido
WHERE quantidade <= 0 OR preco_unitario <= 0;

-- Duplicidades na chave de negócio
SELECT id_pedido, id_produto, COUNT(*) AS ocorrencias
FROM itens_pedido
GROUP BY id_pedido, id_produto
HAVING COUNT(*) > 1;
