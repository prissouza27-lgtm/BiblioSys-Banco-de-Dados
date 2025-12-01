-- ==========================================================
-- SCRIPT DE MANIPULAÇÃO (SELECT, UPDATE, DELETE)
-- ==========================================================

-- ==========================================================
-- A. CONSULTAS (SELECT) - Mínimo 2 a 5 consultas
-- ==========================================================

-- 1. Listar todos os livros e seus respectivos autores (JOIN Simples)
SELECT L.Titulo, L.Editora, A.Nome AS Autor
FROM LIVRO L
INNER JOIN LIVRO_AUTOR LA ON L.ID_Livro = LA.ID_Livro
INNER JOIN AUTOR A ON LA.ID_Autor = A.ID_Autor
ORDER BY L.Titulo;

-- 2. Verificar quais cópias estão atualmente emprestadas e quem está com elas (JOIN com WHERE)
SELECT C.ID_Copia, L.Titulo, M.Nome AS Nome_Membro, E.Data_Prevista_Devolucao
FROM COPIA C
INNER JOIN LIVRO L ON C.ID_Livro = L.ID_Livro
INNER JOIN EMPRESTIMO E ON C.ID_Copia = E.ID_Copia
INNER JOIN MEMBRO M ON E.ID_Membro = M.ID_Membro
WHERE E.Data_Real_Devolucao IS NULL -- Significa que ainda não foi devolvido
ORDER BY E.Data_Prevista_Devolucao;

-- 3. Listar membros com multas pendentes e o valor total devido (Agregação e JOIN)
SELECT M.Nome, SUM(MU.Valor) AS Total_Multa
FROM MEMBRO M
INNER JOIN EMPRESTIMO E ON M.ID_Membro = E.ID_Membro
INNER JOIN MULTA MU ON E.ID_Emprestimo = MU.ID_Emprestimo
WHERE MU.Status_Pagamento = 'Pendente'
GROUP BY M.Nome;

-- ==========================================================
-- B. ATUALIZAÇÕES (UPDATE) - Mínimo 3 comandos
-- ==========================================================

-- 1. Atualizar o telefone de um membro (Ex: Carlos mudou de número)
UPDATE TELEFONE
SET Numero = '(21) 99999-8888'
WHERE ID_Membro = 502 AND Tipo = 'Celular';

-- 2. Registrar a devolução de um livro (Atualizar Data Real e Status da Cópia)
-- Passo A: Atualizar a data de devolução no empréstimo
UPDATE EMPRESTIMO
SET Data_Real_Devolucao = '2023-11-10'
WHERE ID_Emprestimo = 2;

-- Passo B: Liberar a cópia (torná-la disponível novamente)
UPDATE COPIA
SET Status = 'Disponível'
WHERE ID_Copia = 1002;

-- 3. Quitar uma multa (Alterar status para Pago)
UPDATE MULTA
SET Status_Pagamento = 'Pago'
WHERE ID_Multa = 1;

-- ==========================================================
-- C. EXCLUSÕES (DELETE) - Mínimo 3 comandos
-- ==========================================================

-- 1. Remover um telefone secundário (Ex: Carlos cancelou o fixo)
DELETE FROM TELEFONE
WHERE ID_Membro = 502 AND Tipo = 'Fixo';

-- 2. Excluir uma cópia de livro que foi perdida ou danificada
-- Nota: Só é possível se não houver empréstimos vinculados (Integridade Referencial)
DELETE FROM COPIA
WHERE ID_Copia = 1003 AND Status = 'Disponível';

-- 3. Excluir um autor que foi cadastrado por engano (e não tem livros vinculados)
-- Primeiro, inserimos um autor teste para poder apagar
INSERT INTO AUTOR (ID_Autor, Nome) VALUES (99, 'Autor Teste Errado');
-- Agora apagamos
DELETE FROM AUTOR
WHERE ID_Autor = 99