-- Receita mensal
SELECT
    EXTRACT(YEAR FROM p.data_pedido) AS ano,
    EXTRACT(MONTH FROM p.data_pedido) AS mes,
    SUM(i.quantidade * i.preco_unitario) AS receita
FROM pedidos p
JOIN itens_pedido i ON i.pedido_id = p.pedido_id
GROUP BY 1, 2
ORDER BY 1, 2;

-- Ranking de clientes por receita
WITH receita_cliente AS (
    SELECT c.cliente_id, c.nome,
           SUM(i.quantidade * i.preco_unitario) AS receita
    FROM clientes c
    JOIN pedidos p ON p.cliente_id = c.cliente_id
    JOIN itens_pedido i ON i.pedido_id = p.pedido_id
    GROUP BY c.cliente_id, c.nome
)
SELECT *, DENSE_RANK() OVER (ORDER BY receita DESC) AS posicao
FROM receita_cliente
ORDER BY posicao;

-- Ticket médio por categoria
SELECT pr.categoria,
       AVG(i.quantidade * i.preco_unitario) AS ticket_medio_item
FROM itens_pedido i
JOIN produtos pr ON pr.produto_id = i.produto_id
GROUP BY pr.categoria
ORDER BY ticket_medio_item DESC;

-- Clientes recorrentes
SELECT c.nome, COUNT(DISTINCT p.pedido_id) AS pedidos
FROM clientes c
JOIN pedidos p ON p.cliente_id = c.cliente_id
GROUP BY c.nome
HAVING COUNT(DISTINCT p.pedido_id) > 1;
