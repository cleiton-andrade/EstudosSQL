CREATE DATABASE db_boletimescolar;

USE db_boletimescolar;

CREATE TABLE tb_estudantes(
	id BIGINT AUTO_INCREMENT,
    nome VARCHAR(255) NOT NULL,
    idade INT NOT NULL,
    serie VARCHAR(255) NOT NULL,
    nota DECIMAL (4,2),
    PRIMARY KEY (id)
);

INSERT INTO tb_estudantes(nome, idade, serie, nota) 
VALUES ("Alice Souza", 10 , 4 , 10.0);

INSERT INTO tb_estudantes(nome, idade, serie, nota) 
VALUES ("José Alves", 10 , 4 , 9.5);

INSERT INTO tb_estudantes(nome, idade, serie, nota) 
VALUES ("Ana Luiza", 10 , 4 , 7.2);

INSERT INTO tb_estudantes(nome, idade, serie, nota) 
VALUES ("Carlos Silva", 10 , 4 , 6.5);

INSERT INTO tb_estudantes(nome, idade, serie, nota) 
VALUES ("Mariana Pereira", 10 , 4 , 6.0);

INSERT INTO tb_estudantes(nome, idade, serie, nota) 
VALUES ("Nicollas Antunes", 10 , 4 , 5.5);

INSERT INTO tb_estudantes(nome, idade, serie, nota) 
VALUES ("Alexandre Matos", 10 , 4 , 8.5);

INSERT INTO tb_estudantes(nome, idade, serie, nota) 
VALUES ("João Paulo", 10 , 4 , 8.0);

SELECT * FROM tb_estudantes;

SELECT * FROM tb_estudantes WHERE nota > 7;

SELECT * FROM tb_estudantes WHERE nota < 7;

UPDATE tb_estudantes SET nota = 7.5 WHERE id = 6;