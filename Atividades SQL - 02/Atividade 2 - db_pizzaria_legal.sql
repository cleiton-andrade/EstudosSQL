CREATE DATABASE db_pizzaria_legal;

USE db_pizzaria_legal;

CREATE TABLE tb_categorias(
	id BIGINT AUTO_INCREMENT PRIMARY KEY,
    cardapio VARCHAR(255),
    descricao VARCHAR(255)
);

INSERT INTO tb_categorias (cardapio, descricao)
VALUES ("Tradicionais", "Pizzas clássicas e populares");

INSERT INTO tb_categorias (cardapio, descricao)
VALUES ("Doces", "Pizzas preparadas com ingredientes doces");

INSERT INTO tb_categorias (cardapio, descricao)
VALUES ('Especiais', 'Receitas diferenciadas e ingredientes selecionados');

INSERT INTO tb_categorias (cardapio, descricao)
VALUES ('Veganas', 'Pizzas sem ingredientes de origem animal');

INSERT INTO tb_categorias (cardapio, descricao)
VALUES ('Premium', 'Pizzas com ingredientes nobres e combinações exclusivas');

SELECT * FROM tb_categorias;

CREATE TABLE tb_pizzas(
	id BIGINT AUTO_INCREMENT PRIMARY KEY,
    nome VARCHAR(255),
    tamanho VARCHAR(255),
    ingredientes VARCHAR(255),
    preco DECIMAL NOT NULL,  
    categoria_id BIGINT,
        
    FOREIGN KEY (categoria_id) REFERENCES tb_categorias(id)
);

INSERT INTO tb_pizzas (nome, tamanho, ingredientes, preco, categoria_id)
VALUE ("Frango com catupiry", "Grande", "Massa de pizza, Frango desfiado, Molho, Muçarela, Milho, Azeitona, Catupiry",  70.00 , 1);

INSERT INTO tb_pizzas (nome, tamanho, ingredientes, preco, categoria_id)
VALUE ("Calabresa", "Grande", "Massa de pizza, Calabresa fatiada, Molho de tomate, Muçarela, Azeitona, Cebola fatiada",  45.00 , 1);

INSERT INTO tb_pizzas (nome, tamanho, ingredientes, preco, categoria_id)
VALUE ("Brigadeiro", "Média", "Massa de pizza, Chocolate, Granulado",  45.00 , 2);

INSERT INTO tb_pizzas (nome, tamanho, ingredientes, preco, categoria_id)
VALUE ("Chocolate com morango", "Grande", "Massa de pizza, Chocolate ao leite, Morangos fatiados, Granulado, Leite condensado",  65.00 , 2);

INSERT INTO tb_pizzas (nome, tamanho, ingredientes, preco, categoria_id)
VALUE ("Moda da casa", "Grande", "Massa de pizza,  Molho de tomate, Muçarela, Calabresa fatiada, Bacon, Frango desfiado, Catupiry, Milho, Cebola, Orégano, Azeitonas",  100.00 , 3);

INSERT INTO tb_pizzas (nome, tamanho, ingredientes, preco, categoria_id)
VALUE ("Margherita", "Grande", "Massa de pizza, Molho de tomate, Muçarela, Tomate em rodelas, Manjericão fresco, Azeite, Sal",  90.00 , 3);

INSERT INTO tb_pizzas (nome, tamanho, ingredientes, preco, categoria_id)
VALUE ("Rúcula com Tomate Seco", "Média", "Massa de pizza, Molho de tomate, Queijo vegano, Tomate seco, Rúcula fresca, Azeitonas pretas, Azeite, Orégano",  50.00 , 4);

INSERT INTO tb_pizzas (nome, tamanho, ingredientes, preco, categoria_id)
VALUE ("Legumes Assados", "Grande", "Massa de pizza, Molho de tomate, Queijo vegano, Berinjela fatiada, Pimentão, Cebola, Azeitonas, Orégano",  70.00 , 4);

INSERT INTO tb_pizzas (nome, tamanho, ingredientes, preco, categoria_id)
VALUE ("Trufada com Parma", "Grande", "Massa de pizza artesanal, Molho de tomate, Muçarela de búfala, Presunto Parma, Rúcula fresca, Azeite trufado, Tomate cereja, Orégano", 100.00 , 5);

INSERT INTO tb_pizzas (nome, tamanho, ingredientes, preco, categoria_id)
VALUE ("Camarão com Creme de Alho", "Grande", "Massa de pizza artesanal, Creme de alho, Muçarela especial, Camarão grelhado, Tomate cereja, Azeite, Orégano, Limão siciliano ralado", 95.00 , 5);

SELECT * FROM tb_pizzas;

SELECT * FROM tb_pizzas WHERE nome LIKE "%M%";

SELECT tb_pizzas.nome, tb_pizzas.tamanho, tb_pizzas.ingredientes, tb_pizzas.preco, tb_categorias.cardapio AS cardapio, tb_categorias.descricao
FROM tb_pizzas INNER JOIN tb_categorias
ON tb_pizzas.categoria_id = tb_categorias.id;

SELECT tb_pizzas.nome, tb_pizzas.tamanho, tb_pizzas.ingredientes, tb_pizzas.preco, tb_categorias.cardapio AS cardapio, tb_categorias.descricao
FROM tb_pizzas INNER JOIN tb_categorias
ON tb_pizzas.categoria_id = tb_categorias.id
WHERE tb_categorias.cardapio = "Doces";