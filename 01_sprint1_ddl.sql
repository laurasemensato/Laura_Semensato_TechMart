-- =====================================================================
-- HOMOLOGAÇÃO TÉCNICA: TECHMART CORPORATE SYSTEMS (db_techmart)
-- CANDIDATO(A): Laura Nunes Semensato
-- TURMA: 1°DEV | DATA: 09/12
-- ARQUIVO: 01_sprint1_ddl.sql
-- ===================================================================== 
CREATE DATABASE db_techmart;
USE db_techmart;

-- Tabelas pais 
CREATE TABLE regioes (
id_regiao INT PRIMARY KEY AUTO_INCREMENT,
nome_regiao VARCHAR (50) NOT NULL
);

CREATE TABLE departamentos (
id_departamento INT PRIMARY KEY AUTO_INCREMENT,
nome_departamento VARCHAR (50) NOT NULL
);

CREATE TABLE categorias (
id_categoria INT PRIMARY KEY AUTO_INCREMENT,
nome_categoria VARCHAR (50) NOT NULL
);

-- Tabela filhas
CREATE TABLE filiais (
id_filial INT PRIMARY KEY AUTO_INCREMENT,
nome_filial VARCHAR (50) NOT NULL,
cidade VARCHAR (100) NOT NULL,
id_regiao INT,
FOREIGN KEY (id_regiao) REFERENCES regioes (id_regiao)
);

CREATE TABLE colaboradores (
id_colaborador INT PRIMARY KEY AUTO_INCREMENT,
nome_colaborador VARCHAR (50) NOT NULL,
email VARCHAR (100) NOT NULL,
cargo VARCHAR (50) NOT NULL, 
salario DECIMAL (10,2),
id_filial INT,
FOREIGN KEY (id_filial) REFERENCES filiais (id_filial),
id_departamento INT,
FOREIGN KEY (id_departamento) REFERENCES colaboradores (id_colaborador),
id_supervisor INT,
FOREIGN KEY (id_supervisor) REFERENCES colaboradores (id_colaborador)
);

CREATE TABLE clientes (
id_cliente INT PRIMARY KEY AUTO_INCREMENT,
nome_cliente VARCHAR (50) NOT NULL,
documento_cliente VARCHAR(11),
tipo_cliente VARCHAR (50),
cidade VARCHAR (50)
);

CREATE TABLE produtos (
id_produto INT PRIMARY KEY AUTO_INCREMENT,
nome_produto VARCHAR (50) NOT NULL,
preco_unitario DECIMAL (10,2),
estoque DECIMAL (10,2),
id_categoria INT,
FOREIGN KEY (id_categoria) REFERENCES produtos (id_categoria)
);