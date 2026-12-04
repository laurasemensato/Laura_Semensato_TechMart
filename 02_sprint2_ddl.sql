-- =====================================================================
-- HOMOLOGAÇÃO TÉCNICA: TECHMART CORPORATE SYSTEMS (db_techmart)
-- CANDIDATO(A): Laura Nunes Semensato
-- TURMA: 1°DEV | DATA: 09/12
-- ARQUIVO: 01_sprint1_ddl.sql
-- ===================================================================== 
USE db_techmart;

CREATE TABLE regioes (
id_regiao INT PRIMARY KEY AUTO_INCREMENT,
nome_regiao VARCHAR (50) NOT NULL
);

INSERT INTO regioes (id_regiao,nome_regiao) VALUES
(1, 'Sudeste'),
(2, 'Sul'),
(3, 'Nordeste');

CREATE TABLE filiais (
id_filial INT PRIMARY KEY AUTO_INCREMENT,
nome_filial VARCHAR (50) NOT NULL,
cidade VARCHAR (100) NOT NULL,
id_regiao INT,
FOREIGN KEY (id_regiao) REFERENCES regioes (id_regiao)
);

INSERT INTO filiais (id_filial,nome_filial,cidade,id_regiao) VALUES
(10, 'TechMart SP Paulista' ,'São Paulo', 1),
(20, 'TechMart RJ Copacabana' ,'Rio de Janeiro', 1),
(30, 'TechMart PR Curitiba' ,'Curitiba', 2),
(40, 'TechMart PE Recife' ,'Recife', 3);

CREATE TABLE departamentos (
id_departamento INT PRIMARY KEY AUTO_INCREMENT,
nome_departamento VARCHAR (50) NOT NULL
);

INSERT INTO departamentos (id_departamento,nome_departamento) VALUES
(1,'TI & Inovação'),
(2, 'Comercial & Vendas'),
(3, 'Recursos Humanos'),
(4, 'Logística & Suprimentos');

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

select * from colaboradores;

INSERT INTO colaboradores (id_colaborador, nome_colaborador, email, cargo, salario, id_filial, id_departamento, id_supervisor) VALUES
(1,'Fernando Silva', 'fernando@techmart.com', 'Diretor Geral', 12000, 10, 2, NULL),
(2,'Roberto Costa', 'roberto@techmart.com', 'Líder de TI', 8.500, 10, 1, 1),
(3,'Mariana Souza', 'mariana@techmart.com', 'Analista de Sistemas', 5.800, 10, 1, 2),
(4,'Lucas Oliveira', 'lucas@techmart.com', 'Executivo de Vendas', 4.200, 10, 2, 1),
(5,'Camilla Rocha', 'camilla@techmart.com', 'Gerente Regional', 9.000, 20, 2, 1),
(6,'Gabriel Santos', 'gabriel@techmart.com', 'Vendedor Pleno', 3.400, 20, 2, 5),
(7,'Patricia Melo', 'patricia@techmart.com', 'Analista de RH', 4.600, 30,3, 5),
(8,'Diego Ferreira', 'diego@techmart.com', 'Trainee Corporativo', 2.100, 40, NULL ,3);

CREATE TABLE clientes (
id_cliente INT PRIMARY KEY AUTO_INCREMENT,
nome_cliente VARCHAR (50) NOT NULL,
documento_cliente VARCHAR(11),
tipo_cliente VARCHAR (50),
cidade VARCHAR (50)
);

INSERT INTO clientes (id_cliente,nome_cliente, documento_cliente, tipo_cliente,cidade) VALUES
(101,'Alpha Tech Solutions SA','11.222.333/0001-01','PJ', 'São Paulo'),
(102, 'Ana Beatriz Nogueira','123.456.789-00','PF', 'Rio de Janeiro'),
(103, 'Carlos Eduardo Lopes','234.567.890-11','PF', 'Curitiba'),
(104, 'SulVarejo Comércio LTDA','44.555.666/0001-99', 'PJ', 'Curitiba'),
(105, 'Fernanda Vasconcelos','345.678.901-22', 'PF', 'Belo Horizonte'),
(106, 'Nordeste Digital ME','77.888.999/0001-55', 'PJ', 'Recife');

CREATE TABLE categorias (
id_categoria INT PRIMARY KEY AUTO_INCREMENT,
nome_categoria VARCHAR (50) NOT NULL
);

INSERT INTO categorias (id_categoria, nome_categoria) VALUES 
(1, 'Hardware'),
(2, 'Periféricos'),
(3, 'Redes');

CREATE TABLE produtos (
id_produto INT PRIMARY KEY AUTO_INCREMENT,
nome_produto VARCHAR (50) NOT NULL,
preco_unitario DECIMAL (10,2),
estoque DECIMAL (10,2),
id_categoria INT,
FOREIGN KEY (id_categoria) REFERENCES categorias (id_categoria)
);

INSERT INTO produtos (id_produto,nome_produto,preco_unitario,estoque,id_categoria) VALUES
(1001,'Notebook Pro Workstation',6000,20,1),
(1002, 'SSD NVMe 1TB Ultra',500 ,40,1),
(1003, 'Mouse Vertical Ergonômico', 200,60,2),
(1004, 'Teclado Mecânico RGB', 400,35,2),
(1005, 'Switch Gigabit 24 Portas', 1500,12,3),
(1006, 'Roteador Wi-Fi 6 Mesh', 800,25,3);

-- =====================================================================
-- HOMOLOGAÇÃO TÉCNICA: TECHMART CORPORATE SYSTEMS (db_techmart)
-- CANDIDATO(A): Laura Nunes Semensato
-- TURMA: 1°DEV | DATA: 09/12
-- ARQUIVO: 01_sprint1_ddl.sql
-- ===================================================================== 
USE db_techmart;

CREATE TABLE regioes (
id_regiao INT PRIMARY KEY AUTO_INCREMENT,
nome_regiao VARCHAR (50) NOT NULL
);

INSERT INTO regioes (id_regiao,nome_regiao) VALUES
(1, 'Sudeste'),
(2, 'Sul'),
(3, 'Nordeste');

CREATE TABLE filiais (
id_filial INT PRIMARY KEY AUTO_INCREMENT,
nome_filial VARCHAR (50) NOT NULL,
cidade VARCHAR (100) NOT NULL,
id_regiao INT,
FOREIGN KEY (id_regiao) REFERENCES regioes (id_regiao)
);

INSERT INTO filiais (id_filial,nome_filial,cidade,id_regiao) VALUES
(10, 'TechMart SP Paulista' ,'São Paulo', 1),
(20, 'TechMart RJ Copacabana' ,'Rio de Janeiro', 1),
(30, 'TechMart PR Curitiba' ,'Curitiba', 2),
(40, 'TechMart PE Recife' ,'Recife', 3);

CREATE TABLE departamentos (
id_departamento INT PRIMARY KEY AUTO_INCREMENT,
nome_departamento VARCHAR (50) NOT NULL
);

INSERT INTO departamentos (id_departamento,nome_departamento) VALUES
(1,'TI & Inovação'),
(2, 'Comercial & Vendas'),
(3, 'Recursos Humanos'),
(4, 'Logística & Suprimentos');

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

select * from colaboradores;

INSERT INTO colaboradores (id_colaborador, nome_colaborador, email, cargo, salario, id_filial, id_departamento, id_supervisor) VALUES
(1,'Fernando Silva', 'fernando@techmart.com', 'Diretor Geral', 12000, 10, 2, NULL),
(2,'Roberto Costa', 'roberto@techmart.com', 'Líder de TI', 8.500, 10, 1, 1),
(3,'Mariana Souza', 'mariana@techmart.com', 'Analista de Sistemas', 5.800, 10, 1, 2),
(4,'Lucas Oliveira', 'lucas@techmart.com', 'Executivo de Vendas', 4.200, 10, 2, 1),
(5,'Camilla Rocha', 'camilla@techmart.com', 'Gerente Regional', 9.000, 20, 2, 1),
(6,'Gabriel Santos', 'gabriel@techmart.com', 'Vendedor Pleno', 3.400, 20, 2, 5),
(7,'Patricia Melo', 'patricia@techmart.com', 'Analista de RH', 4.600, 30,3, 5),
(8,'Diego Ferreira', 'diego@techmart.com', 'Trainee Corporativo', 2.100, 40, NULL ,3);

CREATE TABLE clientes (
id_cliente INT PRIMARY KEY AUTO_INCREMENT,
nome_cliente VARCHAR (50) NOT NULL,
documento_cliente VARCHAR(11),
tipo_cliente VARCHAR (50),
cidade VARCHAR (50)
);

INSERT INTO clientes (id_cliente,nome_cliente, documento_cliente, tipo_cliente,cidade) VALUES
(101,'Alpha Tech Solutions SA','11.222.333/0001-01','PJ', 'São Paulo'),
(102, 'Ana Beatriz Nogueira','123.456.789-00','PF', 'Rio de Janeiro'),
(103, 'Carlos Eduardo Lopes','234.567.890-11','PF', 'Curitiba'),
(104, 'SulVarejo Comércio LTDA','44.555.666/0001-99', 'PJ', 'Curitiba'),
(105, 'Fernanda Vasconcelos','345.678.901-22', 'PF', 'Belo Horizonte'),
(106, 'Nordeste Digital ME','77.888.999/0001-55', 'PJ', 'Recife');

CREATE TABLE categorias (
id_categoria INT PRIMARY KEY AUTO_INCREMENT,
nome_categoria VARCHAR (50) NOT NULL
);

INSERT INTO categorias (id_categoria, nome_categoria) VALUES 
(1, 'Hardware'),
(2, 'Periféricos'),
(3, 'Redes');

CREATE TABLE produtos (
id_produto INT PRIMARY KEY AUTO_INCREMENT,
nome_produto VARCHAR (50) NOT NULL,
preco_unitario DECIMAL (10,2),
estoque DECIMAL (10,2),
id_categoria INT,
FOREIGN KEY (id_categoria) REFERENCES categorias (id_categoria)
);

INSERT INTO produtos (id_produto, nome_produto,preco_unitario,estoque,id_categoria) VALUES 
(1001, 'Notebook Pro Workstation',6000 ,20,1),
(1002, 'SSD NVMe 1TB Ultra',500 ,40,1),
(1003, 'Mouse Vertical Ergonômico', 200,60,2),
(1004, 'Teclado Mecânico RGB', 400,35,2),
(1005, 'Switch Gigabit 24 Portas', 1500,12,3),
(1006, 'Roteador Wi-Fi 6 Mesh', 800,25,3);

CREATE TABLE pedidos (
id_pedido INT PRIMARY KEY AUTO_INCREMENT,
data_pedido DATETIME NOT NULL DEFAULT CURRENT_TIMESTAMP,
id_filial INT,
FOREIGN KEY (id_filial) REFERENCES filiais (id_filial),
id_colaborador INT,
FOREIGN KEY (id_colaborador) REFERENCES colaboradores (id_colaborador),
id_cliente INT,
FOREIGN KEY (id_cliente) REFERENCES clientes (id_cliente),
valor_total DECIMAL (10,2)
);

INSERT INTO pedidos (id_pedido, data_pedido, id_filial, id_colaborador, id_cliente, valor_total) VALUES 
(5001, '2026-10-01', 10, 4, 101, 13000),
(5002, '2026-10-03', 10, 4, 102, 600),
(5003, '2026-10-05', 20, 6, 103, 3000),
(5004, '2026-10-10', 30, 7, 104, 1600),
(5005, '2026-10-12', 10, 4, 101, 1500),
(5006, '2026-10-15', 20, 6, 104, 400);

CREATE TABLE itens_pedido (
id_pedido INT,
FOREIGN KEY (id_pedido) REFERENCES pedidos (id_pedido),
id_produto INT,
FOREIGN KEY (id_produto) REFERENCES produtos (id_produto),
quantidade INT NOT NULL,
preco_unitario DECIMAL (10,2)
);

INSERT INTO itens_pedido (id_pedido, id_produto, quantidade, preco_unitario) VALUES
(5001, 1001, 2, 6000.00),
(5001, 1002, 2, 500.00),
(5002, 1003, 1, 200.00),
(5002, 1004, 1, 400.00),
(5003, 1005, 2, 1500.00),
(5004, 1006, 2, 800.00),
(5005, 1002, 3, 500.00),
(5006, 1003, 2, 200.00);

-- =====================================================================
-- As 10 Demandas de Relatórios da Diretoria
-- ===================================================================== 
 SELECT  
f.nome_filial AS filial,
COUNT(p.id_pedido) AS total_pedidos, 
SUM(p.valor_total) AS faturamento_gasto, 
AVG(p.valor_total) AS ticket_medio 
FROM clientes c 
INNER JOIN pedidos p ON c.id_cliente = p.id_cliente 
