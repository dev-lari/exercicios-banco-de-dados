# Crie um banco de dados para um registro de uma faculdade, onde o sistema trabalhará com as informações dos estudantes deste registro dessa escola.  OK 
# Crie uma tabela estudantes e utilizando a habilidade de abstração e determine 5 atributos relevantes dos estudantes para se trabalhar com o serviço dessa faculdade. OK 
# Insira nesta tabela no mínimo 8 dados (registros). OK 
# Faça um SELECT que retorne todes o/a(s) estudantes com a nota maior do que 7.0. OK 
# Faça um SELECT que retorne todes o/a(s) estudantes com a nota menor do que 7.0. OK 
# Ao término atualize um registro desta tabela através de uma query de atualização. OK

CREATE DATABASE db_faculdade; 

USE db_faculdade; 

CREATE TABLE tb_estudantes (
	id BIGINT AUTO_INCREMENT NOT NULL PRIMARY KEY,
    nome VARCHAR(255) NOT NULL, 
    curso VARCHAR(255) NOT NULL, 
    nota DECIMAL (4,2),
    ativo BOOLEAN NOT NULL 
);

INSERT INTO tb_estudantes (nome, curso, nota, ativo) 
VALUES ("Larissa", "Sistemas de Informação", 10.00, 0); 

INSERT INTO tb_estudantes (nome, curso, nota, ativo) 
VALUES ("Carlos", "Engenharia de Software", 8.75, 1);

INSERT INTO tb_estudantes (nome, curso, nota, ativo) 
VALUES ("Mariana", "Ciência da Computação", 7.90, 1);

INSERT INTO tb_estudantes (nome, curso, nota, ativo) 
VALUES ("João", "Administração", 6.85, 0);

INSERT INTO tb_estudantes (nome, curso, nota, ativo) 
VALUES ("Fernanda", "Design Gráfico", 9.20, 1);

INSERT INTO tb_estudantes (nome, curso, nota, ativo) 
VALUES ("Ricardo", "Engenharia Civil", 5.95, 0);

INSERT INTO tb_estudantes (nome, curso, nota, ativo) 
VALUES ("Beatriz", "Psicologia", 8.40, 1);

INSERT INTO tb_estudantes (nome, curso, nota, ativo) 
VALUES ("André", "Medicina", 9.50, 1);

SELECT * FROM tb_estudantes ORDER BY nota DESC; 

SELECT * FROM tb_estudantes WHERE nota > 7.00; 

SELECT * FROM tb_estudantes WHERE nota < 7.00; 

UPDATE tb_estudantes SET ativo = 1 WHERE id = 4;  