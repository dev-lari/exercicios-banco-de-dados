CREATE DATABASE db_pizzaria_legal; 

USE db_pizzaria_legal; 

CREATE TABLE tb_categorias(
	id BIGINT AUTO_INCREMENT NOT NULL PRIMARY KEY, 
    tipo VARCHAR(255), 
    tamanho VARCHAR(255)
);

CREATE TABLE tb_pizzas(
	id BIGINT AUTO_INCREMENT NOT NULL PRIMARY KEY, 
    sabor VARCHAR(255) NOT NULL, 
    preco DECIMAL(6,2) NOT NULL, 
    borda_recheada BOOLEAN NOT NULL,
    categorias_id BIGINT NOT NULL, 
    FOREIGN KEY (categorias_id) REFERENCES tb_categorias(id)
);

INSERT INTO tb_categorias(tipo, tamanho) 
VALUES ("Salgada", "Média");

INSERT INTO tb_categorias(tipo, tamanho) 
VALUES ("Doce", "Pequena");

INSERT INTO tb_categorias(tipo, tamanho) 
VALUES ("Salgada", "Grande");

INSERT INTO tb_categorias(tipo, tamanho) 
VALUES ("Doce", "Média");

INSERT INTO tb_categorias(tipo, tamanho) 
VALUES ("Salgada", "Pequena");

INSERT INTO tb_pizzas (sabor, preco, borda_recheada, categorias_id) 
VALUES ("Calabresa", 49.90, 1, 1); 

INSERT INTO tb_pizzas (sabor, preco, borda_recheada, categorias_id) 
VALUES ("Calabresa", 49.90, 1, 1);

INSERT INTO tb_pizzas (sabor, preco, borda_recheada, categorias_id) 
VALUES ("Mussarela", 42.90, 0, 5);

INSERT INTO tb_pizzas (sabor, preco, borda_recheada, categorias_id) 
VALUES ("Frango com Catupiry", 55.00, 1, 3);

INSERT INTO tb_pizzas (sabor, preco, borda_recheada, categorias_id) 
VALUES ("Portuguesa", 52.50, 0, 1);

INSERT INTO tb_pizzas (sabor, preco, borda_recheada, categorias_id) 
VALUES ("Quatro Queijos", 58.90, 1, 3);

INSERT INTO tb_pizzas (sabor, preco, borda_recheada, categorias_id) 
VALUES ("Pepperoni", 60.00, 1, 3);

INSERT INTO tb_pizzas (sabor, preco, borda_recheada, categorias_id) 
VALUES ("Vegetariana", 47.50, 0, 1);

INSERT INTO tb_pizzas (sabor, preco, borda_recheada, categorias_id) 
VALUES ("Chocolate", 45.00, 1, 4);

#Faça um SELECT que retorne todas as pizzas cujo valor seja maior do que R$ 45,00.
SELECT * FROM tb_pizzas WHERE preco > 45.00; 

#Faça um SELECT que retorne todas as pizzas cujo valor esteja no intervalo R$ 50,00 e R$ 100,00.
SELECT * FROM tb_pizzas WHERE preco BETWEEN 50.00 AND 100.00; 

#Faça um SELECT utilizando o operador LIKE, buscando todas as pizzas que possuam a letra M no atributo nome.
SELECT * FROM tb_pizzas WHERE sabor LIKE "%m%"; 

#Faça um SELECT utilizando a cláusula INNER JOIN, unindo os dados da tabela tb_pizzas com os dados da tabela tb_categorias.
SELECT 
	tb_pizzas.sabor, tb_pizzas.preco, tb_pizzas.borda_recheada, tb_categorias.tipo, tb_categorias.tamanho
FROM tb_pizzas
INNER JOIN tb_categorias
	ON tb_pizzas.catergorias_id = tb.categorias.id; 
    
#Faça um SELECT utilizando a cláusula INNER JOIN, unindo os dados da tabela tb_pizzas com os dados da tabela tb_categorias, onde traga apenas as pizzas que pertençam a uma categoria específica
SELECT tb_pizzas.sabor, tb_pizzas.preco, tb_pizzas.borda_recheada, tb_categorias.tipo, tb_categorias.tamanho
FROM tb_pizzas
INNER JOIN tb_categorias 
    ON tb_pizzas.categorias_id = tb_categorias.id
WHERE tb_categorias.tipo = "Doce";


SELECT * FROM tb_pizzas; 
