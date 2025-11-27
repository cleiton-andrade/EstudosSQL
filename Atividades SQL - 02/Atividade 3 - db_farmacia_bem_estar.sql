CREATE DATABASE db_farmacia_bem_estar;

USE db_farmacia_bem_estar;

CREATE TABLE tb_categorias(
	id BIGINT AUTO_INCREMENT PRIMARY KEY,
    usoAdulto VARCHAR(255) NOT NULL,
    usoPediatrico VARCHAR(255) NOT NULL
);

INSERT INTO tb_categorias (usoAdulto, usoPediatrico)
VALUE ("Analgesicos para adultos", "Analgesicos pediátricos");

INSERT INTO tb_categorias (usoAdulto, usoPediatrico)
VALUE("Antialérgicos para adultos", "Antialérgicos pediátricos");

INSERT INTO tb_categorias (usoAdulto, usoPediatrico)
VALUE ("Antitérmicos para adultos", "Antitérmicos uso pediátricos");

INSERT INTO tb_categorias (usoAdulto, usoPediatrico)
VALUE ("Vitaminas e suplementos para adultos", "Vitaminas pediátricas");

INSERT INTO tb_categorias (usoAdulto, usoPediatrico)
VALUE ("Antibióticos para adultos", "Antibióticos uso pediátrico");

SELECT * FROM tb_categorias;

CREATE TABLE tb_produtos (
	id BIGINT AUTO_INCREMENT PRIMARY KEY,
    nome VARCHAR(255) NOT NULL,
    marca VARCHAR(255) NOT NULL,
    preco DECIMAL (10,2) NOT NULL,
    quantidade_em_estoque INT NOT NULL,
    categoria_id BIGINT,
    
    FOREIGN KEY (categoria_id) REFERENCES tb_categorias(id)
);

INSERT INTO tb_produtos (nome, marca, preco, quantidade_em_estoque, categoria_id)
VALUE ("Dipirona Sódica 500mg (uso adulto)", "Eurofarma", 15.90 , 100 , 1);

INSERT INTO tb_produtos (nome, marca, preco, quantidade_em_estoque, categoria_id)
VALUE ("Paracetamol Infantil 160mg/mL (uso pediátrico)", "Eurofarma", 12.50 , 98 , 1);

INSERT INTO tb_produtos (nome, marca, preco, quantidade_em_estoque, categoria_id)
VALUE ("Loratadina 10mg (uso adulto)", "Eurofarma", 7.90 , 85 , 2);

INSERT INTO tb_produtos (nome, marca, preco, quantidade_em_estoque, categoria_id)
VALUE ("Desloratadina 5ml (uso pediátrico)", "Eurofarma", 60.00 , 50 , 2 );

INSERT INTO tb_produtos (nome, marca, preco, quantidade_em_estoque, categoria_id)
VALUE ("Ibuprofeno 400mg (uso adulto)", "Neoquimica", 25.50 , 32 , 3);

INSERT INTO tb_produtos (nome, marca, preco, quantidade_em_estoque, categoria_id)
VALUE ("Ibuprofeno Infantil 100mg/mL (uso pediátrico)", "Neoquimica", 32.50 , 62 , 3);

INSERT INTO tb_produtos (nome, marca, preco, quantidade_em_estoque, categoria_id)
VALUE ("Vitamina D3 (uso adulto)", "Neoquimica", 89.90 , 78 , 4);

INSERT INTO tb_produtos (nome, marca, preco, quantidade_em_estoque, categoria_id)
VALUE ("Multivitamínico infantil em gotas ou xarope (uso pediátrico)", "Eurofarma", 55.90 , 12 , 4);

INSERT INTO tb_produtos (nome, marca, preco, quantidade_em_estoque, categoria_id)
VALUE ("Amoxicilina 500mg (uso adulto)", "Eurofarma", 42.90 , 88 , 5);

INSERT INTO tb_produtos (nome, marca, preco, quantidade_em_estoque, categoria_id)
VALUE ("Amoxicilina suspensão oral 250mg/5mL (uso pediátrico)", "Neoquimica", 45.50 , 38 , 5);

SELECT * FROM tb_produtos WHERE preco > 50.00;

SELECT * FROM tb_produtos WHERE preco BETWEEN 5.00 AND 60.00;

SELECT * FROM tb_produtos WHERE nome LIKE "%C%";

SELECT tb_produtos.nome, tb_produtos.marca, tb_produtos.preco, tb_produtos.quantidade_em_estoque, tb_categorias.usoAdulto AS usoAdulto, tb_categorias.usoPediatrico
FROM tb_produtos INNER JOIN tb_categorias
ON tb_produtos.categoria_id = tb_categorias.id;

SELECT tb_produtos.nome, tb_produtos.marca, tb_produtos.preco, tb_produtos.quantidade_em_estoque, tb_categorias.usoAdulto AS usoAdulto, tb_categorias.usoPediatrico
FROM tb_produtos INNER JOIN tb_categorias
ON tb_produtos.categoria_id = tb_categorias.id
WHERE tb_categorias.usoAdulto = "Vitaminas e suplementos para adultos";

