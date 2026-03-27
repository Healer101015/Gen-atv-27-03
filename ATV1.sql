-- Criação do banco de dados
CREATE DATABASE db_game_online;

-- Uso do banco
USE db_game_online;

-- ============================================
-- TABELA tb_classes
-- ============================================
CREATE TABLE tb_classes (
    id BIGINT AUTO_INCREMENT,
    nome VARCHAR(100) NOT NULL,
    descricao VARCHAR(255),
    PRIMARY KEY (id)
);

-- ============================================
-- TABELA tb_personagens
-- ============================================
CREATE TABLE tb_personagens (
    id BIGINT AUTO_INCREMENT,
    nome VARCHAR(100) NOT NULL,
    nivel INT,
    poder_ataque INT,
    poder_defesa INT,
    classe_id BIGINT,
    PRIMARY KEY (id),
    FOREIGN KEY (classe_id) REFERENCES tb_classes(id)
);

-- ============================================
-- INSERTS tb_classes (5 registros)
-- ============================================
INSERT INTO tb_classes (nome, descricao) VALUES
('Guerreiro', 'Especialista em combate corpo a corpo'),
('Mago', 'Usuário de magias poderosas'),
('Arqueiro', 'Ataques à distância com arco e flecha'),
('Assassino', 'Ataques rápidos e furtivos'),
('Paladino', 'Defesa alta e habilidades de cura');

-- ============================================
-- INSERTS tb_personagens (8 registros)
-- ============================================
INSERT INTO tb_personagens (nome, nivel, poder_ataque, poder_defesa, classe_id) VALUES
('Carlos', 10, 2500, 1500, 1),
('Cecilia', 12, 1800, 1200, 2),
('Bruno', 8, 2200, 900, 3),
('Camila', 15, 3000, 2000, 4),
('Rafael', 20, 3500, 2500, 5),
('Claudio', 7, 1500, 1100, 1),
('Fernanda', 9, 2100, 1300, 2),
('Cristina', 11, 1900, 1700, 3);

-- ============================================
-- SELECT 1: Poder de ataque > 2000
-- ============================================
SELECT * FROM tb_personagens
WHERE poder_ataque > 2000;

-- ============================================
-- SELECT 2: Defesa entre 1000 e 2000
-- ============================================
SELECT * FROM tb_personagens
WHERE poder_defesa BETWEEN 1000 AND 2000;

-- ============================================
-- SELECT 3: Nome com letra C
-- ============================================
SELECT * FROM tb_personagens
WHERE nome LIKE '%C%';

-- ============================================
-- SELECT 4: INNER JOIN (Personagens + Classes)
-- ============================================
SELECT p.nome, p.nivel, p.poder_ataque, p.poder_defesa, c.nome AS classe
FROM tb_personagens p
INNER JOIN tb_classes c
ON p.classe_id = c.id;

-- ============================================
-- SELECT 5: INNER JOIN filtrando por classe (Arqueiro)
-- ============================================
SELECT p.nome, p.nivel, p.poder_ataque, p.poder_defesa, c.nome AS classe
FROM tb_personagens p
INNER JOIN tb_classes c
ON p.classe_id = c.id
WHERE c.nome = 'Arqueiro';