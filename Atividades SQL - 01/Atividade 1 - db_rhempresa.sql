CREATE DATABASE db_rhempresa;

USE db_rhempresa;

CREATE TABLE tb_funcionarios(
    id BIGINT AUTO_INCREMENT,
	nome VARCHAR(255) NOT NULL,
    cargo VARCHAR(255) NOT NULL,
	dataadmissao DATE,
	salario DECIMAL NOT NULL,
    PRIMARY KEY (id)
);

INSERT INTO tb_funcionarios(nome, cargo, dataadmissao, salario) 
VALUES ("Cleiton Matos Andrade","Desenvolvedor FullStack PL", "2024-11-25", 6500.00);

INSERT INTO tb_funcionarios(nome, cargo, dataadmissao, salario) 
VALUES ("Paulo Andre de Souza","Desenvolvedor Mobile Jr", "2024-10-12", 3000.00);

INSERT INTO tb_funcionarios(nome, cargo, dataadmissao, salario) 
VALUES ("Alexandre Conceicao da Silva","Estágiario de TI", "2025-05-17", 1600.00);

INSERT INTO tb_funcionarios(nome, cargo, dataadmissao, salario) 
VALUES ("Carlos Alves Ferreira","Suporte TI", "2025-10-08", 1900.00);

INSERT INTO tb_funcionarios(nome, cargo, dataadmissao, salario) 
VALUES ("Caio Martins Sampaio","Desenvolvedor FullStack Jr", "2025-02-25", 3500.00);

INSERT INTO tb_funcionarios(nome, cargo, dataadmissao, salario) 
VALUES ("Lorena Magalhães de Sá","Scrum Master", "2023-04-22", 8000.00);

SELECT * FROM tb_funcionarios;

SELECT * FROM tb_funcionarios WHERE salario > 2000;

SELECT * FROM tb_funcionarios WHERE salario < 2000;

UPDATE tb_funcionarios SET salario = 7000.00 WHERE Id = 1;

