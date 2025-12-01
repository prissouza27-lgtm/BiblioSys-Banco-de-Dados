-- ==========================================================
-- SCRIPT DE POVOAMENTO (DML - INSERT)
-- Inserindo dados fictícios para teste
-- ==========================================================

-- 1. Inserir Autores
INSERT INTO AUTOR (ID_Autor, Nome) VALUES 
(1, 'J.K. Rowling'),
(2, 'George Orwell'),
(3, 'Machado de Assis'),
(4, 'J.R.R. Tolkien');

-- 2. Inserir Livros
INSERT INTO LIVRO (ID_Livro, ISBN, Titulo, Genero, Editora) VALUES 
(101, '978-85-325-3078-3', 'Harry Potter e a Pedra Filosofal', 'Fantasia', 'Rocco'),
(102, '978-85-359-1484-9', '1984', 'Ficção Científica', 'Companhia das Letras'),
(103, '978-85-7232-689-5', 'Dom Casmurro', 'Romance', 'Martin Claret'),
(104, '978-85-9508-474-2', 'O Senhor dos Anéis: A Sociedade do Anel', 'Fantasia', 'HarperCollins');

-- 3. Vincular Livros e Autores (Tabela Associativa)
INSERT INTO LIVRO_AUTOR (ID_Livro, ID_Autor) VALUES 
(101, 1),
(102, 2),
(103, 3),
(104, 4);

-- 4. Inserir Cópias (Exemplares Físicos)
INSERT INTO COPIA (ID_Copia, ID_Livro, Status) VALUES 
(1001, 101, 'Disponível'), -- Cópia 1 de Harry Potter
(1002, 101, 'Emprestado'), -- Cópia 2 de Harry Potter
(1003, 102, 'Disponível'), -- Cópia 1 de 1984
(1004, 103, 'Emprestado'); -- Cópia 1 de Dom Casmurro

-- 5. Inserir Membros e seus dados normalizados
INSERT INTO MEMBRO (ID_Membro, Nome, CPF, Status) VALUES 
(501, 'Ana Souza', '123.456.789-00', 'Ativo'),
(502, 'Carlos Lima', '987.654.321-11', 'Ativo'),
(503, 'Beatriz Silva', '456.123.789-22', 'Suspenso');

-- Inserir Telefones
INSERT INTO TELEFONE (ID_Telefone, ID_Membro, Numero, Tipo) VALUES 
(1, 501, '(11) 99999-1111', 'Celular'),
(2, 502, '(21) 98888-2222', 'Celular'),
(3, 502, '(21) 3333-4444', 'Fixo');

-- Inserir Emails
INSERT INTO EMAIL (ID_Email, ID_Membro, Endereco_Email) VALUES 
(1, 501, 'ana.souza@email.com'),
(2, 502, 'carlos.lima@email.com');

-- Inserir Endereços
INSERT INTO ENDERECO (ID_Endereco, ID_Membro, Logradouro, Cidade, UF) VALUES 
(1, 501, 'Rua das Flores, 123', 'São Paulo', 'SP'),
(2, 502, 'Av. Atlântica, 500', 'Rio de Janeiro', 'RJ');

-- 6. Inserir Empréstimos (Histórico)
INSERT INTO EMPRESTIMO (ID_Emprestimo, ID_Membro, ID_Copia, Data_Emprestimo, Data_Prevista_Devolucao, Data_Real_Devolucao) VALUES 
(1, 501, 1001, '2023-10-01', '2023-10-15', '2023-10-14'), -- Devolvido no prazo
(2, 502, 1002, '2023-11-01', '2023-11-15', NULL), -- Em aberto (Status Cópia deve ser 'Emprestado')
(3, 503, 1004, '2023-09-01', '2023-09-15', '2023-09-20'); -- Devolvido com atraso

-- 7. Inserir Multas (Para o empréstimo atrasado)
INSERT INTO MULTA (ID_Multa, ID_Emprestimo, Valor, Status_Pagamento) VALUES 
(1, 3, 5.50, 'Pendente');