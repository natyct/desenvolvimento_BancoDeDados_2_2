-- ==========================================
-- PROJETO: SISTEMA DE VENDAS
-- Banco de Dados SQLite
-- ==========================================

-- ==========================================
-- CRIAÇÃO DAS TABELAS
-- ==========================================

CREATE TABLE IF NOT EXISTS clientes (
    id_cliente INTEGER PRIMARY KEY AUTOINCREMENT,
    nome TEXT NOT NULL,
    email TEXT,
    telefone TEXT
);

CREATE TABLE IF NOT EXISTS produtos (
    id_produto INTEGER PRIMARY KEY AUTOINCREMENT,
    nome_produto TEXT NOT NULL,
    preco REAL NOT NULL,
    estoque INTEGER
);

CREATE TABLE IF NOT EXISTS pedidos (
    id_pedido INTEGER PRIMARY KEY AUTOINCREMENT,
    data_pedido TEXT NOT NULL,
    id_cliente INTEGER,
    FOREIGN KEY (id_cliente)
        REFERENCES clientes(id_cliente)
);

CREATE TABLE IF NOT EXISTS itens_pedido (
    id_item INTEGER PRIMARY KEY AUTOINCREMENT,
    id_pedido INTEGER,
    id_produto INTEGER,
    quantidade INTEGER NOT NULL,
    FOREIGN KEY (id_pedido)
        REFERENCES pedidos(id_pedido),
    FOREIGN KEY (id_produto)
        REFERENCES produtos(id_produto)
);

-- ==========================================
-- INSERÇÃO DE DADOS
-- ==========================================

INSERT INTO clientes (nome, email, telefone)
VALUES
('Ana Souza', 'ana@gmail.com', '31999990001'),
('Carlos Lima', 'carlos@gmail.com', '31999990002'),
('Mariana Alves', 'mariana@gmail.com', '31999990003');

INSERT INTO produtos (nome_produto, preco, estoque)
VALUES
('Notebook', 3500.00, 10),
('Mouse', 80.00, 50),
('Teclado', 150.00, 30);

INSERT INTO pedidos (data_pedido, id_cliente)
VALUES
('2025-05-01', 1),
('2025-05-02', 2),
('2025-05-03', 3);

INSERT INTO itens_pedido (id_pedido, id_produto, quantidade)
VALUES
(1, 1, 1),
(1, 2, 2),
(2, 3, 1),
(3, 2, 3);

-- ==========================================
-- CONSULTAS SIMPLES
-- ==========================================

SELECT * FROM clientes;

SELECT * FROM produtos;

SELECT * FROM pedidos;

SELECT * FROM itens_pedido;

-- ==========================================
-- CONSULTAS COM JOIN
-- ==========================================

-- INNER JOIN: Clientes e Pedidos

SELECT
    c.nome AS Cliente,
    p.id_pedido AS Pedido,
    p.data_pedido AS Data
FROM clientes c
INNER JOIN pedidos p
    ON c.id_cliente = p.id_cliente;

-- INNER JOIN: Pedidos e Produtos

SELECT
    p.id_pedido AS Pedido,
    pr.nome_produto AS Produto,
    ip.quantidade AS Quantidade
FROM pedidos p
INNER JOIN itens_pedido ip
    ON p.id_pedido = ip.id_pedido
INNER JOIN produtos pr
    ON ip.id_produto = pr.id_produto;

-- LEFT JOIN

SELECT
    c.nome AS Cliente,
    p.id_pedido AS Pedido
FROM clientes c
LEFT JOIN pedidos p
    ON c.id_cliente = p.id_cliente;

-- JOIN COMPLETO COM CÁLCULO DO VALOR TOTAL

SELECT
    c.nome AS Cliente,
    p.id_pedido AS Pedido,
    pr.nome_produto AS Produto,
    ip.quantidade AS Quantidade,
    pr.preco AS Preco_Unitario,
    (ip.quantidade * pr.preco) AS Valor_Total
FROM clientes c
INNER JOIN pedidos p
    ON c.id_cliente = p.id_cliente
INNER JOIN itens_pedido ip
    ON p.id_pedido = ip.id_pedido
INNER JOIN produtos pr
    ON ip.id_produto = pr.id_produto;