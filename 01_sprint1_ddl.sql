-- =====================================================================
-- HOMOLOGAÇÃO TÉCNICA: TECHMART CORPORATE SYSTEMS (db_techmart)
-- CANDIDATO(A): Laura Nunes Semensato
-- TURMA: 1°DEV | DATA: 09/12
-- ARQUIVO: 01_sprint1_ddl.sql
-- ===================================================================== 

CREATE DATABASE IF NOT EXISTS db_techmart;
USE db_techmart;

-- ==========================================
-- 1. TABELAS PAIS (INDEPENDENTES)
-- ==========================================

CREATE TABLE regioes (
    id_regiao INT PRIMARY KEY AUTO_INCREMENT,
    nome_regiao VARCHAR(50) NOT NULL UNIQUE
);

CREATE TABLE departamentos (
    id_departamento INT PRIMARY KEY AUTO_INCREMENT,
    nome_departamento VARCHAR(50) NOT NULL UNIQUE
);

CREATE TABLE categorias (
    id_categoria INT PRIMARY KEY AUTO_INCREMENT,
    nome_categoria VARCHAR(50) NOT NULL UNIQUE
);

CREATE TABLE clientes (
    id_cliente INT PRIMARY KEY AUTO_INCREMENT,
    nome_cliente VARCHAR(100) NOT NULL,
    documento_cliente VARCHAR(14) NOT NULL UNIQUE,
    tipo_cliente ENUM('PF', 'PJ') NOT NULL,
    cidade VARCHAR(100) NOT NULL
);

CREATE TABLE log_auditoria_operacoes (
    id_log INT PRIMARY KEY AUTO_INCREMENT,
    data_horario DATETIME NOT NULL DEFAULT CURRENT_TIMESTAMP,
    tipo_operacao VARCHAR(50) NOT NULL,
    frase_descritiva TEXT NOT NULL, -- TEXT evita corte de mensagens longas
    usuario_banco VARCHAR(100) NOT NULL
);

-- ==========================================
-- 2. TABELAS FILHAS (DEPENDENTES)
-- ==========================================

CREATE TABLE filiais (
    id_filial INT PRIMARY KEY AUTO_INCREMENT,
    nome_filial VARCHAR(50) NOT NULL,
    cidade VARCHAR(100) NOT NULL,
    id_regiao INT NOT NULL,
    FOREIGN KEY (id_regiao) REFERENCES regioes (id_regiao)
);

CREATE TABLE colaboradores (
    id_colaborador INT PRIMARY KEY AUTO_INCREMENT,
    nome_colaborador VARCHAR(100) NOT NULL,
    email VARCHAR(100) NOT NULL UNIQUE,
    cargo VARCHAR(50) NOT NULL,
    salario DECIMAL(10,2) NOT NULL CHECK (salario >= 0),
    id_filial INT NOT NULL,
    id_departamento INT NOT NULL,
    id_supervisor INT NULL, -- Permite NULL para diretores/presidentes sem supervisor
    FOREIGN KEY (id_filial) REFERENCES filiais (id_filial),
    FOREIGN KEY (id_departamento) REFERENCES departamentos (id_departamento),
    FOREIGN KEY (id_supervisor) REFERENCES colaboradores (id_colaborador)
);

CREATE TABLE produtos (
    id_produto INT PRIMARY KEY AUTO_INCREMENT,
    nome_produto VARCHAR(100) NOT NULL,
    preco_unitario DECIMAL(10,2) NOT NULL CHECK (preco_unitario >= 0),
    estoque INT NOT NULL DEFAULT 0 CHECK (estoque >= 0),
    id_categoria INT NOT NULL,
    FOREIGN KEY (id_categoria) REFERENCES categorias (id_categoria) 
);

CREATE TABLE pedidos (
    id_pedido INT PRIMARY KEY AUTO_INCREMENT,
    data_pedido DATETIME NOT NULL DEFAULT CURRENT_TIMESTAMP,
    id_filial INT NOT NULL,
    id_colaborador INT NOT NULL,
    id_cliente INT NOT NULL,
    status_pedido ENUM('Pendente', 'Pago', 'Enviado', 'Cancelado') NOT NULL DEFAULT 'Pendente',
    valor_total DECIMAL(10,2) NOT NULL DEFAULT 0.00 CHECK (valor_total >= 0),
    FOREIGN KEY (id_filial) REFERENCES filiais (id_filial),
    FOREIGN KEY (id_colaborador) REFERENCES colaboradores (id_colaborador),
    FOREIGN KEY (id_cliente) REFERENCES clientes (id_cliente)
);

CREATE TABLE itens_pedido (
    id_pedido INT NOT NULL,
    id_produto INT NOT NULL,
    quantidade INT NOT NULL CHECK (quantidade > 0),
    preco_unitario DECIMAL(10,2) NOT NULL CHECK (preco_unitario >= 0),
    PRIMARY KEY (id_pedido, id_produto), -- Chave primária composta evita duplicidade de item no mesmo pedido
    FOREIGN KEY (id_pedido) REFERENCES pedidos (id_pedido) ON DELETE CASCADE,
    FOREIGN KEY (id_produto) REFERENCES produtos (id_produto)
);
END //

DELIMITER ;



