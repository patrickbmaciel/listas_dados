-- Criação das tabelas

-- Tabela de Clientes
CREATE TABLE clientes (
    id INT PRIMARY KEY,
    nome VARCHAR(100),
    email VARCHAR(100)
);

-- Tabela de Produtos
CREATE TABLE produtos (
    id INT PRIMARY KEY,
    nome_produto VARCHAR(100),
    preco NUMERIC(10,2)
);

-- Tabela de Pedidos
CREATE TABLE pedidos (
    id INT PRIMARY KEY,
    cliente_id INT,
    data_pedido DATE
);

-- Tabela de Itens de Pedido
CREATE TABLE itens_pedido (
    id INT PRIMARY KEY,
    pedido_id INT,
    produto_id INT,
    quantidade INT
);


-- Inserção de dados fictícios

-- CLIENTES
INSERT INTO clientes (id, nome, email) VALUES
(1, 'Aline Rocha', 'aline.rocha@example.com'),
(2, 'Bruno Ferreira', 'bruno.ferreira@example.com'),
(3, 'Carla Oliveira', 'carla.oliveira@example.com'),
(4, 'Daniel Sousa', 'daniel.sousa@example.com'),
(5, 'Eduardo Lima', 'eduardo.lima@example.com'),
(6, 'Fernanda Machado', 'fernanda.machado@example.com'),
(7, 'Gustavo Ribeiro', 'gustavo.ribeiro@example.com'),
(8, 'Helena Costa', 'helena.costa@example.com'),
(9, 'Igor Cardoso', 'igor.cardoso@example.com'),
(10, 'Julia Pereira', 'julia.pereira@example.com'),
(11, 'Kaique Mendes', 'kaique.mendes@example.com'),
(12, 'Laura Campos', 'laura.campos@example.com'),
(13, 'Marcos Carvalho', 'marcos.carvalho@example.com'),
(14, 'Natalia Monteiro', 'natalia.monteiro@example.com'),
(15, 'Otavio Fernandes', 'otavio.fernandes@example.com'),
(16, 'Patricia Farias', 'patricia.farias@example.com'),
(17, 'Renato Barros', 'renato.barros@example.com'),
(18, 'Simone Batista', 'simone.batista@example.com'),
(19, 'Thiago Araujo', 'thiago.araujo@example.com'),
(20, 'Ursula Martins', 'ursula.martins@example.com');

-- PRODUTOS
INSERT INTO produtos (id, nome_produto, preco) VALUES
(1, 'Camiseta Básica', 29.90),
(2, 'Calça Jeans', 99.90),
(3, 'Tênis Esportivo', 199.90),
(4, 'Boné Vermelho', 15.00),
(5, 'Jaqueta Couro Sintético', 249.90),
(6, 'Meia Algodão', 9.90),
(7, 'Camisa Social Branca', 59.90),
(8, 'Vestido Floral', 89.90),
(9, 'Sandália Rasteira', 39.90),
(10, 'Mochila Nylon', 120.00),
(11, 'Blusa de Moletom', 79.90),
(12, 'Shorts Jeans', 49.90),
(13, 'Camisa Polo Azul', 54.90),
(14, 'Relógio de Pulso', 199.00),
(15, 'Cinto de Couro', 35.00);

-- PEDIDOS
INSERT INTO pedidos (id, cliente_id, data_pedido) VALUES
(1, 10, '2024-01-01'),
(2, 5, '2024-01-02'),
(3, 3, '2024-01-03'),
(4, 8, '2024-01-04'),
(5, 2, '2024-01-05'),
(6, 15, '2024-01-06'),
(7, 7, '2024-01-07'),
(8, 9, '2024-01-08'),
(9, 1, '2024-01-09'),
(10, 12, '2024-01-10'),
(11, 6, '2024-01-11'),
(12, 4, '2024-01-12');

-- ITENS PEDIDO
INSERT INTO itens_pedido (id, pedido_id, produto_id, quantidade) VALUES
(1, 1,  5, 2),
(2, 1, 10, 1),
(3, 2,  3, 4),
(4, 3,  2, 1),
(5, 4,  8, 3),
(6, 4, 15, 1),
(7, 4,  4, 2),
(8, 5,  9, 5),
(9, 5, 11, 1),
(10, 6,  1, 2),
(11, 6,14, 1),
(12, 7, 6, 4),
(13, 8, 7, 2),
(14, 8, 8, 1),
(15, 9,12, 2),
(16, 10,11, 1),
(17, 10,10, 3),
(18, 11,12, 2),
(19, 11, 9, 4),
(20, 11, 3, 2),
(21, 12, 6, 1),
(22, 12, 2, 2),
(23, 12,13, 3),
(24, 12,14, 1),
(25, 12,21, 5);

