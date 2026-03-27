-- ============================================
-- CRIAÇÃO DO BANCO DE DADOS
-- ============================================
CREATE DATABASE db_farmacia_bem_estar;

USE db_farmacia_bem_estar;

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
-- TABELA tb_produtos
-- ============================================
CREATE TABLE tb_produtos (
    id BIGINT AUTO_INCREMENT,
    nome VARCHAR(100) NOT NULL,
    marca VARCHAR(100),
    preco DECIMAL(6,2),
    estoque INT,
    categoria_id BIGINT,
    PRIMARY KEY (id),
    FOREIGN KEY (categoria_id) REFERENCES tb_categorias(id)
);

-- ============================================
-- INSERTS tb_categorias (5 registros)
-- ============================================
INSERT INTO tb_categorias (nome, descricao) VALUES
('Medicamentos', 'Remédios em geral'),
('Cosméticos', 'Produtos de beleza e cuidados pessoais'),
('Higiene', 'Produtos de higiene pessoal'),
('Vitaminas', 'Suplementos vitamínicos'),
('Infantil', 'Produtos para bebês e crianças');

-- ============================================
-- INSERTS tb_produtos (8 registros)
-- ============================================
INSERT INTO tb_produtos (nome, marca, preco, estoque, categoria_id) VALUES
('Paracetamol', 'Medley', 15.00, 100, 1),
('Ibuprofeno', 'Neo Química', 25.00, 80, 1),
('Creme Hidratante', 'Nivea', 55.00, 50, 2),
('Shampoo Anticaspa', 'Clear', 30.00, 60, 3),
('Vitamina C', 'Cimed', 45.00, 70, 4),
('Protetor Solar', 'La Roche-Posay', 75.00, 40, 2),
('Fralda Infantil', 'Pampers', 65.00, 90, 5),
('Colônia Infantil', 'Johnson', 35.00, 55, 5);

-- ============================================
-- SELECT 1: Produtos com preço > 50
-- ============================================
SELECT * FROM tb_produtos
WHERE preco > 50.00;

-- ============================================
-- SELECT 2: Produtos com preço entre 5 e 60
-- ============================================
SELECT * FROM tb_produtos
WHERE preco BETWEEN 5.00 AND 60.00;

-- ============================================
-- SELECT 3: Produtos com letra C no nome
-- ============================================
SELECT * FROM tb_produtos
WHERE nome LIKE '%C%';

-- ============================================
-- SELECT 4: INNER JOIN (Produtos + Categorias)
-- ============================================
SELECT p.nome, p.marca, p.preco, p.estoque, c.nome AS categoria
FROM tb_produtos p
INNER JOIN tb_categorias c
ON p.categoria_id = c.id;

-- ============================================
-- SELECT 5: INNER JOIN filtrando categoria COSMÉTICOS
-- ============================================
SELECT p.nome, p.marca, p.preco, p.estoque, c.nome AS categoria
FROM tb_produtos p
INNER JOIN tb_categorias c
ON p.categoria_id = c.id
WHERE c.nome = 'Cosméticos';