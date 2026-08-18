CREATE TABLE clientes (
    cliente_id INTEGER PRIMARY KEY,
    nome VARCHAR(100),
    regiao VARCHAR(30)
);

CREATE TABLE produtos (
    produto_id INTEGER PRIMARY KEY,
    produto VARCHAR(100),
    categoria VARCHAR(50)
);

CREATE TABLE pedidos (
    pedido_id INTEGER PRIMARY KEY,
    cliente_id INTEGER REFERENCES clientes(cliente_id),
    data_pedido DATE
);

CREATE TABLE itens_pedido (
    pedido_id INTEGER REFERENCES pedidos(pedido_id),
    produto_id INTEGER REFERENCES produtos(produto_id),
    quantidade INTEGER,
    preco_unitario DECIMAL(10, 2)
);

INSERT INTO clientes VALUES
(1, 'Cliente A', 'Sudeste'), (2, 'Cliente B', 'Sul'), (3, 'Cliente C', 'Nordeste');

INSERT INTO produtos VALUES
(1, 'Notebook', 'Tecnologia'), (2, 'Monitor', 'Tecnologia'), (3, 'Cadeira', 'Escritório');

INSERT INTO pedidos VALUES
(101, 1, '2026-01-10'), (102, 2, '2026-01-18'), (103, 1, '2026-02-05'), (104, 3, '2026-02-22');

INSERT INTO itens_pedido VALUES
(101, 1, 1, 4200), (101, 2, 1, 950), (102, 3, 2, 620),
(103, 2, 2, 950), (104, 1, 1, 4200), (104, 3, 1, 620);
