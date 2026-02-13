### 📄 `ecommerce.sql`
Arquivo SQL único contendo:
- **DDL**: criação do banco de dados e de todas as tabelas
- **DML**: inserção de dados para testes (povoamento)
- **DQL**: consultas simples e complexas para análise dos dados

### 🖼️ `modelo_logico.png`
Imagem do **modelo lógico do banco de dados**, contendo:
- Entidades
- Atributos
- Chaves primárias e estrangeiras
- Relacionamentos e cardinalidades

---

## 🧠 Domínio do Problema

O banco de dados modela um **e-commerce**, contemplando:

- Clientes (Pessoa Física e Pessoa Jurídica)
- Endereços (principal e extras)
- Produtos
- Fornecedores e Vendedores
- Plataforma de venda
- Pedidos
- Pagamentos (Cartão, Boleto e PIX)
- Estoque
- Relacionamentos entre pedidos e produtos

O modelo foi pensado para refletir cenários reais de negócio, mantendo:
- Histórico de pedidos
- Histórico de pagamentos
- Separação clara de responsabilidades entre entidades

---

## 🛠️ Tecnologias Utilizadas

- **SGBD**: MySQL / MariaDB
- **Linguagem**: SQL
- **Recursos utilizados**:
  - `PRIMARY KEY`
  - `FOREIGN KEY`
  - `ENUM`
  - `CHECK`
  - `JOIN`
  - `GROUP BY`
  - `HAVING`
  - `ORDER BY`
  - Expressões e atributos derivados

---

## 📐 Modelagem de Dados

O projeto segue princípios de:
- **Normalização**
- **Integridade referencial**
- **Separação entre dados mestres e dados transacionais**
- **Uso adequado de relacionamentos N:N com tabelas associativas**

O modelo lógico está disponível no arquivo `modelo_logico.png`.

---

## 🧪 Povoamento dos Dados (DML)

O script inclui:
- 1 plataforma
- Múltiplos clientes
- Produtos com valores variados
- Fornecedores e vendedores
- Pedidos com itens associados
- Pagamentos respeitando as restrições de forma e status

Todos os dados inseridos:
- Respeitam as **restrições do DDL**
- Mantêm **integridade referencial**
- Permitem execução direta do script sem ajustes manuais

---

## 🔎 Consultas SQL (DQL)

O projeto contém consultas que demonstram:

- Recuperações simples (`SELECT`)
- Filtros com `WHERE`
- Criação de atributos derivados
- Ordenação de dados (`ORDER BY`)
- Agrupamentos (`GROUP BY`)
- Filtros sobre agregações (`HAVING`)
- Junções entre múltiplas tabelas (`JOIN`)
- Consultas analíticas e gerenciais

As queries foram pensadas para:
- Estudo
- Avaliação acadêmica
- Base para dashboards e relatórios

---

## ▶️ Como Executar

1. Abra seu SGBD (MySQL ou MariaDB)
2. Crie uma nova conexão
3. Execute o arquivo `ecommerce.sql` por completo
4. O banco será criado, populado e estará pronto para consultas

---

## 🎯 Objetivo do Projeto

Este projeto tem como objetivos principais:

- Praticar **modelagem de banco de dados relacional**
- Consolidar conceitos de **DDL, DML e DQL**
- Servir como base para estudos, provas práticas e trabalhos acadêmicos
- Permitir futuras extensões, como:
  - Views
  - Procedures
  - Triggers
  - Integração com aplicações

---

## 📌 Observações

- O projeto não depende de ferramentas externas
- O script foi escrito para execução sequencial
- Todas as decisões de modelagem priorizam clareza e integridade dos dados

---

## 👤 Autor

Projeto desenvolvido para fins acadêmicos e de estudo em Banco de Dados Relacional.

---

## 📄 Licença

Este projeto é de uso educacional.  
Sinta-se à vontade para estudar, adaptar e evoluir o modelo.
