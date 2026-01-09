
CREATE DATABASE db_game; 

USE db_game; 

CREATE TABLE tb_classes(
    id BIGINT AUTO_INCREMENT NOT NULL PRIMARY KEY,
    classe VARCHAR(255) NOT NULL,
    ataque_especial BOOLEAN NOT NULL
);


CREATE TABLE tb_personagens(
	id BIGINT AUTO_INCREMENT NOT NULL PRIMARY KEY, 
    nome VARCHAR(255) NOT NULL, 
    ataque BIGINT NOT NULL,
    defesa BIGINT NOT NULL,
    id_classe BIGINT NOT NULL, 
    FOREIGN KEY (id_classe) REFERENCES tb_classes(id)
);

INSERT INTO tb_classes (classe, ataque_especial) 
VALUES ("Mago", 1), ("Espadachim", 1), ("Arqueira", 0), ("Ninja", 0);

INSERT INTO tb_personagens (nome, ataque, defesa, id_classe) 
VALUES ("Elesis", 5000, 4000, 1); 

INSERT INTO tb_personagens (nome, ataque, defesa, id_classe) 
VALUES ("Lire", 4500, 3000, 3);

INSERT INTO tb_personagens (nome, ataque, defesa, id_classe) 
VALUES ("Arme", 4000, 2500, 1);

INSERT INTO tb_personagens (nome, ataque, defesa, id_classe) 
VALUES ("Lass", 5500, 3500, 4);

INSERT INTO tb_personagens (nome, ataque, defesa, id_classe) 
VALUES ("Ronan", 5000, 4500, 1);

INSERT INTO tb_personagens (nome, ataque, defesa, id_classe) 
VALUES ("Ryan", 6000, 5000, 2);

INSERT INTO tb_personagens (nome, ataque, defesa, id_classe) 
VALUES ("Jin", 6500, 5500, 2);

INSERT INTO tb_personagens (nome, ataque, defesa, id_classe) 
VALUES ("Amy", 4000, 3500, 3);

#Faça um SELECT que retorne todes os personagens cujo poder de ataque seja maior do que 4500.
SELECT * FROM tb_personagens WHERE ataque > 4500; 

#Faça um SELECT que retorne todes os personagens cujo poder de defesa esteja no intervalo 1000 e 2000.
SELECT * FROM tb_personagens WHERE defesa BETWEEN 2000 AND 3000;

#Faça um SELECT utilizando o operador LIKE, buscando todes os personagens que possuam a letra E no atributo nome.
SELECT * FROM tb_personagens WHERE nome LIKE "%e%";

#Faça um SELECT utilizando a cláusula INNER JOIN, unindo os dados da tabela tb_personagens com os dados da tabela tb_classes.
SELECT tb_personagens.nome, tb_personagens.ataque, tb_personagens.defesa, tb_classes.classe, tb_classes.ataque_especial
FROM tb_personagens 
INNER JOIN tb_classes 
	ON tb_personagens.id_classe = tb_classes.id;

#Faça um SELECT utilizando a cláusula INNER JOIN, unindo os dados da tabela tb_personagens com os dados da tabela tb_classes, onde traga apenas os personagens que pertençam a uma classe específica.
SELECT tb_personagens.nome, tb_personagens.ataque, tb_personagens.defesa, tb_classes.classe
FROM tb_personagens 
INNER JOIN tb_classes 
	ON tb_personagens.id_classe = tb_classes.id
    WHERE tb_classes.classe = "Arqueira";

SELECT * FROM tb_personagens;