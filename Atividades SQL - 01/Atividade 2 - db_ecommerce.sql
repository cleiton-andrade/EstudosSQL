CREATE DATABASE db_ecommerce;

USE db_ecommerce;

CREATE TABLE tb_ecommerce(
	id BIGINT AUTO_INCREMENT,
    nomeproduto VARCHAR(255) NOT NULL,
    marca VARCHAR(255) NOT NULL,
    tamanho DECIMAL NOT NULL,
    valor DECIMAL NOT NULL,
    PRIMARY KEY (id)
);

INSERT INTO tb_ecommerce(nomeproduto, marca, tamanho, valor) 
VALUES ("NIKE RunAllDay Tênis de corrida masculino","NIKE", 40 , 983.00);

INSERT INTO tb_ecommerce(nomeproduto, marca, tamanho, valor) 
VALUES ("Calçado para basquete NIKE Air Force 1 '07 Lv8 3 masculino","NIKE", 44 , 1027.00);

INSERT INTO tb_ecommerce(nomeproduto, marca, tamanho, valor) 
VALUES ("Tênis NIKE Revolutin 7 masculino","NIKE", 40 , 469.00);

INSERT INTO tb_ecommerce(nomeproduto, marca, tamanho, valor) 
VALUES ("Tênis Adidas Grand Court 2.0 masculino","ADIDAS", 40 , 368.00);

INSERT INTO tb_ecommerce(nomeproduto, marca, tamanho, valor) 
VALUES ("Tênis Olympikus Reverso 3 Masculino","OLYMPIKUS", 42 , 279.00);

INSERT INTO tb_ecommerce(nomeproduto, marca, tamanho, valor) 
VALUES ("Adidas Tênis de corrida feminino","ADIDAS", 36 , 299.00);

INSERT INTO tb_ecommerce(nomeproduto, marca, tamanho, valor) 
VALUES ("Tênis Adidas Ultraboost 5 Masculino - Azul Turquesa","ADIDAS", 42 , 712.00);

INSERT INTO tb_ecommerce(nomeproduto, marca, tamanho, valor) 
VALUES ("Tênis Nike Air Max Alpha Trainer 6 Masculino","NIKE", 40 , 432.00);

SELECT * FROM tb_ecommerce;

SELECT * FROM tb_ecommerce WHERE valor > 500;

SELECT * FROM tb_ecommerce WHERE valor < 500;

UPDATE tb_ecommerce SET valor = 690.00 WHERE Id = 7;
