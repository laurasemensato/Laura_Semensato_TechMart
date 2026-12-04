-- =====================================================================
-- HOMOLOGAÇÃO TÉCNICA: TECHMART CORPORATE SYSTEMS (db_techmart)
-- CANDIDATO(A): Laura Nunes Semensato
-- TURMA: 1°DEV | DATA: 09/12
-- ARQUIVO: 02_sprint2_ddl.sql
-- ===================================================================== 
USE db_techmart;

INSERT INTO regioes (id_regiao,nome_regiao) VALUES
(1, 'Sudeste'),
(2, 'Sul'),
(3, 'Nordeste');

INSERT INTO filiais (id_filial,nome_filial,cidade,id_regiao) VALUES
(10, 'TechMart SP Paulista' ,'São Paulo', 1),
(20, 'TechMart RJ Copacabana' ,'Rio de Janeiro', 1),
(30, 'TechMart PR Curitiba' ,'Curitiba', 2),
(40, 'TechMart PE Recife' ,'Recife', 3);



INSERT INTO departamentos (id_departamento,nome_departamento) VALUES
(1,'TI & Inovação'),
(2, 'Comercial & Vendas'),
(3, 'Recursos Humanos'),
(4, 'Logística & Suprimentos');


select * from colaboradores;

INSERT INTO colaboradores (id_colaborador, nome_colaborador, email, cargo, salario, id_filial, id_departamento, id_supervisor) VALUES
(1, 'Fernando Silva', 'fernando@techmart.com', 'Diretor Geral', 12000, 10, 2, NULL),
(2, 'Roberto Costa', 'roberto@techmart.com', 'Líder de TI', 8500, 10, 1, 1),
(3, 'Mariana Souza', 'mariana@techmart.com', 'Analista de Sistemas', 5800, 10, 1, 2),
(4, 'Lucas Oliveira', 'lucas@techmart.com', 'Executivo de Vendas', 4200, 10, 2, 1),
(5, 'Camilla Rocha', 'camilla@techmart.com', 'Gerente Regional', 9000, 20, 2, 1),
(6, 'Gabriel Santos', 'gabriel@techmart.com', 'Vendedor Pleno', 3400, 20, 2, 5),
(7, 'Patricia Melo', 'patricia@techmart.com', 'Analista de RH', 4600, 30, 3, 5),
(8, 'Diego Ferreira', 'diego@techmart.com', 'Trainee Corporativo', 2100, 40, 1, 3);

INSERT INTO clientes (id_cliente,nome_cliente, documento_cliente, tipo_cliente,cidade) VALUES
(101,'Alpha Tech Solutions SA','11.222.333/0001-01','PJ', 'São Paulo'),
(102, 'Ana Beatriz Nogueira','123.456.789-00','PF', 'Rio de Janeiro'),
(103, 'Carlos Eduardo Lopes','234.567.890-11','PF', 'Curitiba'),
(104, 'SulVarejo Comércio LTDA','44.555.666/0001-99', 'PJ', 'Curitiba'),
(105, 'Fernanda Vasconcelos','345.678.901-22', 'PF', 'Belo Horizonte'),
(106, 'Nordeste Digital ME','77.888.999/0001-55', 'PJ', 'Recife');


INSERT INTO categorias (id_categoria, nome_categoria) VALUES 
(1, 'Hardware'),
(2, 'Periféricos'),
(3, 'Redes');


INSERT INTO produtos (id_produto,nome_produto,preco_unitario,estoque,id_categoria) VALUES
(1001,'Notebook Pro Workstation',6000,20,1),
(1002, 'SSD NVMe 1TB Ultra',500 ,40,1),
(1003, 'Mouse Vertical Ergonômico', 200,60,2),
(1004, 'Teclado Mecânico RGB', 400,35,2),
(1005, 'Switch Gigabit 24 Portas', 1500,12,3),
(1006, 'Roteador Wi-Fi 6 Mesh', 800,25,3);


INSERT INTO pedidos (id_pedido, data_pedido, id_filial, id_colaborador, id_cliente, valor_total) VALUES 
(5001, '2026-10-01', 10, 4, 101, 13000),
(5002, '2026-10-03', 10, 4, 102, 600),
(5003, '2026-10-05', 20, 6, 103, 3000),
(5004, '2026-10-10', 30, 7, 104, 1600),
(5005, '2026-10-12', 10, 4, 101, 1500),
(5006, '2026-10-15', 20, 6, 104, 400);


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
f.nome_filial AS filiais,
COUNT(p.id_pedido) AS total_pedidos, 
SUM(p.valor_total) AS faturamento_gasto, 
AVG(p.valor_total) AS ticket_medio 
FROM clientes c 
INNER JOIN pedidos p ON c.id_cliente = p.id_cliente 
GROUP BY f.id_filial, f.nome_filial
ORDER BY faturamento_total DESC;

SELECT * FROM db_techmart.produtos;

SELECT 
    c.nome_categoria AS categoria,
    COUNT(p.id_produto) AS qtd_produtos_diferentes,
    SUM(p.preco_unitario * p.estoque) AS valor_total_estoque
FROM categorias c
INNER JOIN produtos p ON c.id_categoria = p.id_categoria
GROUP BY c.id_categoria, c.nome_categoria
HAVING SUM(p.preco_unitario * p.estoque) > 25000.00
ORDER BY valor_total_estoque DESC;

SELECT  
    p.id_pedido AS numero_pedido,
    p.data_pedido,
    cl.nome_cliente AS cliente,
    cl.tipo_cliente,
    f.nome_filial AS filial,
    co.nome_colaborador AS vendedor,
    p.valor_total
FROM pedidos p
INNER JOIN clientes cl ON p.id_cliente = cl.id_cliente
INNER JOIN filiais f ON p.id_filial = f.id_filial
INNER JOIN colaboradores co ON p.id_colaborador = co.id_colaborador;

SELECT 
    d.nome_departamento AS setor,
    COUNT(c.id_colaborador) AS qtd_funcionarios,
    COALESCE(SUM(c.salario), 0.00) AS custo_folha_salarial
FROM departamentos d
LEFT JOIN colaboradores c ON d.id_departamento = c.id_departamento
GROUP BY d.id_departamento, d.nome_departamento
ORDER BY custo_folha_salarial DESC;

SELECT 
    d.nome_departamento AS setor,
    COUNT(c.id_colaborador) AS qtd_funcionarios,
    COALESCE(SUM(c.salario), 0.00) AS custo_folha_salarial
FROM departamentos d
LEFT JOIN colaboradores c ON d.id_departamento = c.id_departamento
GROUP BY d.id_departamento, d.nome_departamento
ORDER BY custo_folha_salarial DESC;

SELECT 
    c.nome_categoria AS categoria,
    p.nome_produto AS produto,
    p.preco_unitario
FROM produtos p
RIGHT JOIN categorias c ON p.id_categoria = c.id_categoria
ORDER BY c.nome_categoria, p.nome_produto;

SELECT 
    sub.nome_colaborador AS colaborador,
    sub.cargo AS cargo_colaborador,
    sub.salario,
    COALESCE(sup.nome_colaborador, 'Sem Supervisor (Diretoria)') AS supervisor,
    COALESCE(sup.cargo, '-') AS cargo_supervisor
FROM colaboradores sub
LEFT JOIN colaboradores sup ON sub.id_supervisor = sup.id_colaborador
ORDER BY sub.id_colaborador;

SELECT 
co.nome_colaborador AS colaboradoradores,
co.cargo,
co.salario,
f.nome_filial AS filiais
FROM colaboradores co 
INNER JOIN filiais f ON co.id_filial = f.id_filial
WHERE co.salario > (SELECT AVG(salario) FROM colaboradores)
ORDER BY co.salario DESC;

SELECT 
    c.id_cliente,
    c.nome_cliente,
    c.cidade
FROM clientes c
WHERE EXISTS (
    SELECT 1 
    FROM pedidos p 
    WHERE p.id_cliente = c.id_cliente
);

SELECT 
    c.id_cliente,
    c.nome_cliente,
    c.cidade
FROM clientes c
WHERE NOT EXISTS (
    SELECT 1 
    FROM pedidos p 
    WHERE p.id_cliente = c.id_cliente
);

SELECT 
nome_cliente AS nomes,
cidade,
'Cliente' AS origem
FROM clientes
UNION ALL
SELECT 
nome_filial AS filiais,
cidade,
'filiais' AS origem
FROM filiais
ORDER BY cidade, origem;

WITH VendasPorVendedor AS (
    SELECT 
        c.id_colaborador,
        c.nome_colaborador,
        SUM(p.valor_total) AS total_vendido
    FROM colaboradores c
    INNER JOIN pedidos p ON c.id_colaborador = p.id_colaborador
    GROUP BY c.id_colaborador, c.nome_colaborador
)
SELECT 
    id_colaborador,
    nome_colaborador,
    total_vendido
FROM VendasPorVendedor
WHERE total_vendido > (SELECT AVG(total_vendido) FROM VendasPorVendedor)
ORDER BY total_vendido DESC;


USE db_techmart;
ALTER TABLE clientes MODIFY documento_cliente VARCHAR(18) NOT NULL UNIQUE;

