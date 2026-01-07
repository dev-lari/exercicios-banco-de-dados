# Crie um banco de dados para um serviço de RH de uma empresa, onde o sistema trabalhará com as informações dos colaboradores desta empresa. OK
# Crie uma tabela de colaboradores e determine 5 atributos relevantes dos colaboradores para se trabalhar com o serviço deste RH.
# Insira nesta tabela no mínimo 5 dados (registros). OK 
# Faça um SELECT que retorne todes os colaboradores com o salário maior do que 2000. OK 
# Faça um SELECT que retorne todes os colaboradores com o salário menor do que 2000. OK 
# Ao término atualize um registro desta tabela através de uma query de atualização. 

CREATE DATABASE db_rh;

USE db_rh; 

CREATE TABLE tb_colaboradores (
id BIGINT AUTO_INCREMENT PRIMARY KEY, 
nome VARCHAR(255) NOT NULL, 
matricula BIGINT NOT NULL,
cargo VARCHAR(255) NOT NULL,
salario DECIMAL(6,2) 
);

INSERT INTO tb_colaboradores (nome, matricula, cargo, salario) 
VALUES ("Larissa", 20260102, "Desenvolvedora Jr", 3500.00);

INSERT INTO tb_colaboradores (nome, matricula, cargo, salario) 
VALUES ("Carlos", 20260103, "Analista de Sistemas", 4200.00);

INSERT INTO tb_colaboradores (nome, matricula, cargo, salario) 
VALUES ("Mariana", 20260104, "UX Designer", 3900.00);

INSERT INTO tb_colaboradores (nome, matricula, cargo, salario) 
VALUES ("João", 20260105, "Gerente de Projetos", 6500.00);

INSERT INTO tb_colaboradores (nome, matricula, cargo, salario) 
VALUES ("Fernanda", 20260106, "Desenvolvedora Pleno", 4800.00);

SELECT * FROM tb_colaboradores; 

SELECT * FROM tb_colaboradores WHERE salario > 4000.00; 

SELECT * FROM tb_colaboradores WHERE salario < 4000.00;

UPDATE tb_colaboradores SET salario = 4200.00 WHERE id = 1; 