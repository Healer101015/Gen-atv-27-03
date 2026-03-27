-- ============================================
-- CRIAÇÃO DO BANCO DE DADOS
-- ============================================
CREATE DATABASE db_pizzaria_legal;

USE db_pizzaria_legal;

-- ============================================
-- TABELA tb_categorias
-- ============================================
CREATE TABLE tb_categorias (
    id BIGINT AUTO_INCREMENT,
    nome VARCHAR(100) NOT NULL,
    descricao VARCHAR(255),
    PRIMARY KEY (id)
);

-- ============================================
-- TABELA tb_pizzas
-- ============================================
CREATE TABLE tb_pizzas (
    id BIGINT AUTO_INCREMENT,
    nome VARCHAR(100) NOT NULL,
    tamanho VARCHAR(50),
    preco DECIMAL(6,2),
    ingredientes VARCHAR(255),
    categoria_id BIGINT,
    PRIMARY KEY (id),
    FOREIGN KEY (categoria_id) REFERENCES tb_categorias(id)
);

-- ============================================
-- INSERTS tb_categorias (5 registros)
-- ============================================
INSERT INTO tb_categorias (nome, descricao) VALUES
('Salgada', 'Pizzas tradicionais salgadas'),
('Doce', 'Pizzas com sabores doces'),
('Vegetariana', 'Sem carne'),
('Especial', 'Pizzas gourmet'),
('Premium', 'Ingredientes selecionados');

-- ============================================
-- INSERTS tb_pizzas (8 registros)
-- ============================================
INSERT INTO tb_pizzas (nome, tamanho, preco, ingredientes, categoria_id) VALUES
('Margherita', 'Média', 40.00, 'Molho de tomate, mussarela, manjericão', 1),
('Calabresa', 'Grande', 50.00, 'Calabresa, cebola, mussarela', 1),
('Frango com Catupiry', 'Grande', 55.00, 'Frango, catupiry, milho', 4),
('Quatro Queijos', 'Média', 60.00, 'Mussarela, provolone, parmesão, gorgonzola', 5),
('Chocolate', 'Pequena', 35.00, 'Chocolate ao leite', 2),
('Morango com Chocolate', 'Média', 70.00, 'Morango, chocolate', 2),
('Vegetariana Especial', 'Grande', 65.00, 'Legumes, queijo, azeitona', 3),
('Moda da Casa', 'Grande', 90.00, 'Ingredientes especiais da casa', 5);

-- ============================================
-- SELECT 1: Preço > 45
-- ============================================
SELECT * FROM tb_pizzas
WHERE preco > 45.00;

-- ============================================
-- SELECT 2: Preço entre 50 e 100
-- ============================================
SELECT * FROM tb_pizzas
WHERE preco BETWEEN 50.00 AND 100.00;

-- ============================================
-- SELECT 3: Nome com letra M
-- ============================================
SELECT * FROM tb_pizzas
WHERE nome LIKE '%M%';

-- ============================================
-- SELECT 4: INNER JOIN (Pizzas + Categorias)
-- ============================================
SELECT p.nome, p.tamanho, p.preco, p.ingredientes, c.nome AS categoria
FROM tb_pizzas p
INNER JOIN tb_categorias c
ON p.categoria_id = c.id;

-- ============================================
-- SELECT 5: INNER JOIN filtrando categoria DOCE
-- ============================================
SELECT p.nome, p.tamanho, p.preco, p.ingredientes, c.nome AS categoria
FROM tb_pizzas p
INNER JOIN tb_categorias c
ON p.categoria_id = c.id
WHERE c.nome = 'Doce';