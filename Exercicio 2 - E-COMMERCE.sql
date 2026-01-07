# Crie um banco de dados para um e-commerce, onde o sistema trabalhará com as informações dos produtos deste e-commerce. OK
# Crie uma tabela de produtos e determine 5 atributos relevantes dos produtos para se trabalhar com o serviço deste e-commerce. OK 
# Insira nesta tabela no mínimo 8 dados (registros). OK 
# Faça um SELECT que retorne todes os produtos com o valor maior do que 100. OK 
# Faça um SELECT que retorne todes os produtos com o valor menor do que 200. OK 
# Ao término atualize um registro desta tabela através de uma query de atualização. OK

CREATE DATABASE db_ecommerce; 

USE db_ecommerce; 

CREATE TABLE tb_produtos (
	id BIGINT AUTO_INCREMENT NOT NULL PRIMARY KEY, 
    nome VARCHAR(255) NOT NULL, 
    quantidade BIGINT NOT NULL, 
    preco DECIMAL (6,2), 
    descricao VARCHAR(255)
);

INSERT INTO tb_produtos (nome, quantidade, preco, descricao) 
VALUES ("Calça cargo FEM", 50, 149.90, "calça com grandes bolsos externos nas laterais das pernas"); 

INSERT INTO tb_produtos (nome, quantidade, preco, descricao) 
VALUES ("Camiseta Oversized", 80, 89.90, "camiseta de algodão com modelagem ampla e confortável");

INSERT INTO tb_produtos (nome, quantidade, preco, descricao) 
VALUES ("Tênis Casual Unissex", 40, 229.90, "tênis leve e versátil para uso diário");

INSERT INTO tb_produtos (nome, quantidade, preco, descricao) 
VALUES ("Jaqueta Jeans", 25, 199.90, "jaqueta jeans tradicional com bolsos frontais e acabamento moderno");

INSERT INTO tb_produtos (nome, quantidade, preco, descricao) 
VALUES ("Bolsa Tote", 60, 159.90, "bolsa espaçosa em couro sintético ideal para o dia a dia");

INSERT INTO tb_produtos (nome, quantidade, preco, descricao) 
VALUES ("Vestido Midi Floral", 35, 179.90, "vestido leve em tecido estampado floral, ideal para ocasiões casuais");

INSERT INTO tb_produtos (nome, quantidade, preco, descricao) 
VALUES ("Moletom Canguru", 70, 139.90, "moletom com capuz e bolso frontal, confeccionado em algodão macio");

INSERT INTO tb_produtos (nome, quantidade, preco, descricao) 
VALUES ("Relógio Digital Esportivo", 20, 249.90, "relógio resistente à água com cronômetro e pulseira em silicone");

SELECT * FROM tb_produtos ORDER BY nome ASC; 

SELECT * FROM tb_produtos WHERE preco > 100; 

SELECT * FROM tb_produtos WHERE preco < 200;

UPDATE tb_produtos SET quantidade = 30 WHERE id = 4; 
