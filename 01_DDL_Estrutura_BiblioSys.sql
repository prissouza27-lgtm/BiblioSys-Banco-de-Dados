-- ==========================================================
-- SCRIPT DE CRIAÇÃO (DDL) - PROJETO BIBLIOSYS
-- Baseado no Modelo Lógico Normalizado (3FN)
-- ==========================================================

-- 1. Tabela MEMBRO (Dados principais do leitor)
CREATE TABLE MEMBRO (
    ID_Membro INT PRIMARY KEY,
    Nome VARCHAR(100) NOT NULL,
    CPF VARCHAR(14) NOT NULL UNIQUE, -- Formato 000.000.000-00
    Status VARCHAR(20) DEFAULT 'Ativo' -- Ex: Ativo, Suspenso
);

-- 2. Tabelas Normalizadas de Contato (1:N com MEMBRO)
CREATE TABLE TELEFONE (
    ID_Telefone INT PRIMARY KEY,
    ID_Membro INT NOT NULL,
    Numero VARCHAR(20) NOT NULL,
    Tipo VARCHAR(10), -- Celular, Fixo
    FOREIGN KEY (ID_Membro) REFERENCES MEMBRO(ID_Membro)
);

CREATE TABLE EMAIL (
    ID_Email INT PRIMARY KEY,
    ID_Membro INT NOT NULL,
    Endereco_Email VARCHAR(100) NOT NULL UNIQUE,
    FOREIGN KEY (ID_Membro) REFERENCES MEMBRO(ID_Membro)
);

CREATE TABLE ENDERECO (
    ID_Endereco INT PRIMARY KEY,
    ID_Membro INT NOT NULL,
    Logradouro VARCHAR(100),
    Numero VARCHAR(10),
    Bairro VARCHAR(50),
    Cidade VARCHAR(50),
    UF CHAR(2),
    CEP VARCHAR(10),
    FOREIGN KEY (ID_Membro) REFERENCES MEMBRO(ID_Membro)
);

-- 3. Tabelas do Acervo (LIVRO e AUTOR)
CREATE TABLE AUTOR (
    ID_Autor INT PRIMARY KEY,
    Nome VARCHAR(100) NOT NULL
);

CREATE TABLE LIVRO (
    ID_Livro INT PRIMARY KEY,
    ISBN VARCHAR(20) NOT NULL UNIQUE,
    Titulo VARCHAR(200) NOT NULL,
    Genero VARCHAR(50),
    Editora VARCHAR(50)
);

-- Tabela Associativa (Resolve o N:M entre Livro e Autor)
CREATE TABLE LIVRO_AUTOR (
    ID_Livro INT,
    ID_Autor INT,
    PRIMARY KEY (ID_Livro, ID_Autor),
    FOREIGN KEY (ID_Livro) REFERENCES LIVRO(ID_Livro),
    FOREIGN KEY (ID_Autor) REFERENCES AUTOR(ID_Autor)
);

-- 4. Tabela COPIA (Exemplares Físicos)
CREATE TABLE COPIA (
    ID_Copia INT PRIMARY KEY, -- Código de Barras
    ID_Livro INT NOT NULL,
    Status VARCHAR(20) DEFAULT 'Disponível', -- Disponível, Emprestado
    FOREIGN KEY (ID_Livro) REFERENCES LIVRO(ID_Livro)
);

-- 5. Tabelas de Transação (EMPRESTIMO e MULTA)
CREATE TABLE EMPRESTIMO (
    ID_Emprestimo INT PRIMARY KEY,
    ID_Membro INT NOT NULL,
    ID_Copia INT NOT NULL,
    Data_Emprestimo DATE NOT NULL,
    Data_Prevista_Devolucao DATE NOT NULL,
    Data_Real_Devolucao DATE, -- Pode ser NULL (ainda não devolveu)
    FOREIGN KEY (ID_Membro) REFERENCES MEMBRO(ID_Membro),
    FOREIGN KEY (ID_Copia) REFERENCES COPIA(ID_Copia)
);

CREATE TABLE MULTA (
    ID_Multa INT PRIMARY KEY,
    ID_Emprestimo INT NOT NULL UNIQUE, -- 1:1 (0..1) com Emprestimo
    Valor DECIMAL(10, 2) NOT NULL,
    Status_Pagamento VARCHAR(20) DEFAULT 'Pendente',
    FOREIGN KEY (ID_Emprestimo) REFERENCES EMPRESTIMO(ID_Emprestimo)
);