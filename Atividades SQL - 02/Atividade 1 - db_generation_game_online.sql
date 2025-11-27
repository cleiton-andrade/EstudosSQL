CREATE DATABASE db_generation_game_online;

USE db_generation_game_online;

CREATE TABLE tb_classes(
	id BIGINT AUTO_INCREMENT PRIMARY KEY,
    nome VARCHAR(255) NOT NULL,
	habilidade VARCHAR(255) NOT NULL
);

INSERT INTO tb_classes (nome, habilidade)
VALUES ("Arcanis, o Guerreiro de Aço", "Golpe Titânico");

INSERT INTO tb_classes (nome, habilidade)
VALUES ("Lycra Sombravento, a Arqueira", "Flecha Fantasma");

INSERT INTO tb_classes (nome, habilidade)
VALUES ("Eldorus, o Mago Arcano", "Explosão Arcana");

INSERT INTO tb_classes (nome, habilidade)
VALUES ("Caelin, o Assassino Veloz", "Ataque das Sombras");

INSERT INTO tb_classes (nome, habilidade)
VALUES ('Thalgrim, o Guardião da Luz', 'Escudo Radiante');

SELECT * FROM tb_classes;

CREATE TABLE tb_personagens (
    id BIGINT AUTO_INCREMENT,
    apelido VARCHAR(100) NOT NULL,
    nivel INT NOT NULL,
    poderAtaque INT NOT NULL,
    poderDefesa INT NOT NULL,
    classe_id BIGINT,
    PRIMARY KEY (id),
    FOREIGN KEY (classe_id) REFERENCES tb_classes(id)
);

INSERT INTO tb_personagens (apelido, nivel, poderAtaque, poderDefesa, classe_id)
VALUES ('Arcanis', 12, 2500, 2100, 1);

INSERT INTO tb_personagens (apelido, nivel, poderAtaque, poderDefesa, classe_id)
VALUES ('Lycra', 10, 2200, 1800, 2);

INSERT INTO tb_personagens (apelido, nivel, poderAtaque, poderDefesa, classe_id)
VALUES ('Eldorus', 14, 1500, 890, 3);

INSERT INTO tb_personagens (apelido, nivel, poderAtaque, poderDefesa, classe_id)
VALUES ('Valcor', 15, 2110, 2000, 1);

INSERT INTO tb_personagens (apelido, nivel, poderAtaque, poderDefesa, classe_id)
VALUES ('Caelin', 11, 1700, 1100, 4);

INSERT INTO tb_personagens (apelido, nivel, poderAtaque, poderDefesa, classe_id)
VALUES ('Draven', 13, 1900, 1600, 4);

INSERT INTO tb_personagens (apelido, nivel, poderAtaque, poderDefesa, classe_id)
VALUES ('Seraphine', 9, 3000, 2910, 3);

INSERT INTO tb_personagens (apelido, nivel, poderAtaque, poderDefesa, classe_id)
VALUES ('Thorgar', 16, 2220, 1890, 1);

SELECT * FROM tb_personagens;

SELECT * FROM tb_personagens WHERE poderAtaque > 2000;

SELECT * FROM tb_personagens WHERE poderDefesa BETWEEN 1000 AND 2000;

SELECT * FROM tb_personagens WHERE apelido LIKE "%c%";

SELECT tb_personagens.apelido, tb_personagens.nivel, tb_personagens.poderAtaque, tb_personagens.poderDefesa, tb_classes.nome AS classe, tb_classes.habilidade
FROM tb_personagens INNER JOIN tb_classes
ON tb_personagens.classe_id = tb_classes.id;

SELECT tb_personagens.apelido, tb_personagens.nivel, tb_personagens.poderAtaque, tb_personagens.poderDefesa, tb_classes.nome AS classe, tb_classes.habilidade
FROM tb_personagens INNER JOIN tb_classes
ON tb_personagens.classe_id = tb_classes.id
WHERE tb_classes.nome = 'Thalgrim, o Guardião da Luz';

