# BiblioSys-Banco-de-Dados
Este repositório contém os scripts SQL para a criação e manipulação do banco de dados do sistema de biblioteca "BiblioSys".
# Projeto BiblioSys - Banco de Dados

Este repositório contém os scripts SQL para a criação e manipulação do banco de dados do sistema de biblioteca "BiblioSys".

## Estrutura dos Arquivos

1.  **`01_DDL_Estrutura_BiblioSys.sql`**: Script de definição (DDL). Deve ser executado primeiro. Cria todas as tabelas normalizadas (3FN) e chaves estrangeiras.
2.  **`02_DML_Populacao_BiblioSys.sql`**: Script de inserção (DML). Povoa o banco com dados de teste (Livros, Autores, Membros, Empréstimos).
3.  **`03_DML_Consultas_e_Atualizacoes.sql`**: Exemplos de consultas (SELECT), atualizações (UPDATE) e exclusões (DELETE) simulando operações reais do dia a dia da biblioteca.

## Como Executar
1.  Abra seu SGBD (MySQL Workbench, PGAdmin, etc).
2.  Crie um novo database (`CREATE DATABASE bibliosys;`).
3.  Execute os scripts na ordem numérica (01, 02, 03).
