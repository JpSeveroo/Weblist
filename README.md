# WebList - Database Architecture & Security 🗄️🛡️

Este repositório contém a modelagem conceitual e a implementação física completa do banco de dados relacional para o sistema WebList (plataforma de catalogação e avaliação de animes). 

O foco deste projeto não é apenas armazenar dados, mas demonstrar domínio sobre integridade relacional, transações seguras, extração analítica e segurança nativa do SGBD.

## 🏗️ Modelagem Conceitual (ERD)

O banco de dados foi desenhado para garantir normalização e evitar anomalias de inserção. Atributos multivalorados (contatos) foram isolados e relacionamentos N:M foram convertidos corretamente.

> **![Diagrama ERD Conceitual](./diagrama-erd.png)**

## ⚙️ Arquitetura e Fases de Implementação

O script SQL (`weblist_schema.sql`) foi construído seguindo rigorosamente a ordem de dependência das entidades:

* **DDL (Data Definition Language):** Criação de tabelas resolvendo dependências circulares. Destaque para o uso de restrições `UNIQUE` para forçar relacionamentos 1:1 rigorosos (ex: Diretor e Estúdio).
* **DML (Data Manipulation Language):** Scripts de população do banco e gerenciamento de estado. Uso de transações explícitas (`BEGIN` e `COMMIT`) para garantir atomicidade em exclusões em cascata seguras, respeitando as chaves estrangeiras.
* **DQL (Data Query Language):** Extração de inteligência de negócios. O script conta com:
  * Consultas transacionais com múltiplos `INNER JOINs`.
  * Filtros de agregação utilizando `GROUP BY` e `HAVING` (ex: estúdios com alto volume de produção).
  * Subconsultas (Subqueries) para varredura dinâmica de dados.
* **DCL (Data Control Language) & Segurança:** Implementação de camadas de acesso seguro. Criação de uma `VIEW` pública de avaliações, omitindo dados sensíveis, combinada com comandos `GRANT` e `REVOKE` para garantir o Princípio do Menor Privilégio ao usuário da aplicação.

## 🚀 Como Executar

1. Clone o repositório: `git clone https://github.com/Jpseveroo/weblist.git`
2. Execute o script `weblist_schema.sql` em qualquer instância SQL Server (MSSQL). O arquivo já contém os separadores de lote (`GO`) necessários para a correta compilação da `VIEW` e distribuição de privilégios.
