#DDL
create database if not exists db_ecommerce;

use db_ecommerce;

create table if not exists Plataforma(
    idPlataforma int primary key auto_increment unique not null,
    Nome varchar(45) not null
);

create table if not exists Cliente (
	idCliente int primary key auto_increment unique not null,
    Rua varchar(45) not null,
    Numero varchar(10),
    Complemento varchar(45),
    Bairro Varchar(45) not null,
    CEP char(8) not null
		check(CEP >='00000000' and CEP <='99999999'),
    UF char(2) not null
		check(UF IN('AC','AL','AP','AM','BA','CE','DF','ES','GO',
              'MA','MT','MS','MG','PA','PB','PR','PE','PI',
              'RJ','RN','RS','RO','RR','SC','SP','SE','TO')),
    Pais varchar(45) not null
);

create table if not exists Plataforma_has_Cliente (
    Plataforma_id_plataforma int not null,
    Cliente_id_Cliente int not null,
    primary key (Plataforma_id_plataforma, Cliente_id_Cliente),
    foreign key(Plataforma_id_plataforma) 
        references Plataforma(idPlataforma),
    foreign key(Cliente_id_Cliente)
        references Cliente(idCliente)
);

create table if not exists Endereco_Extra(
    idEndereco_Extra int primary key auto_increment unique not null,
    Rua varchar(45) not null,
    Numero varchar(10),
    Complemento varchar(45),
    Bairro Varchar(45) not null,
    CEP char(8) not null
		check(CEP >='00000000' and CEP <='99999999'),
    UF char(2) not null
		check(UF IN('AC','AL','AP','AM','BA','CE','DF','ES','GO',
              'MA','MT','MS','MG','PA','PB','PR','PE','PI',
              'RJ','RN','RS','RO','RR','SC','SP','SE','TO')),
    Pais varchar(45) not null,
    Cliente_idCliente int not null,
    foreign key(Cliente_idCliente)
        references Cliente(idCliente)
);

create table if not exists Pessoa_Fisica(
    idPessoa_Fisica int primary key auto_increment unique not null,
    Nome varchar(45) not null,
    Sobrenome varchar(45) not null,
    CPF char(11) unique not null,
    Data_Nascimento date not null,
    Cliente_idCliente int not null,
    foreign key(Cliente_idCliente) 
		references Cliente(idCliente)
);

create table if not exists Pessoa_Juridica(
    idPessoa_Juridica int primary key auto_increment unique not null,
    Razao_Social varchar(45) not null,
    CNPJ char(14) unique not null,
    Data_Criacao date not null,
    Cliente_idCliente int not null,
    foreign key(Cliente_idCliente)
        references Cliente(idCliente)
);

create table if not exists Pagamento_Forma(
    idPagamento_Forma int primary key auto_increment unique not null,
    Forma enum(
        'Cartão Crédito', 
        'Cartão Débito', 
        'Boleto', 
        'PIX'
    ) not null,
    Status_Transacao enum (
		'PENDENTE',
		'APROVADA',
		'NEGADA',
		'CANCELADA'
	) not null,
    Data_Hora timestamp not null default current_timestamp,
    Pessoa_Fisica_idPessoa_Fisica int,
    Pessoa_Juridica_idPessoa_Juridica int,
    foreign key(Pessoa_Fisica_idPessoa_Fisica)
        references Pessoa_Fisica(idPessoa_Fisica),
    foreign key(Pessoa_Juridica_idPessoa_Juridica)
        references Pessoa_Juridica(idPessoa_Juridica)
);

create table if not exists Cartao(
    idCartao int primary key auto_increment unique not null,
    Tipo enum(
        'Débito', 
        'Crédito'
    ) not null,
    Bandeira enum(
        'Visa', 
        'Mastercard'
    ) not null,
    ultimos_digitos char(4) not null,
    parcelas char(2)
		check(parcelas between 1 and 12),
    Pagamento_Forma_idPagamento_Forma int not null,
    foreign key(Pagamento_Forma_idPagamento_Forma)
        references Pagamento_Forma(idPagamento_Forma)
);

create table if not exists Boleto(
    idBoleto int primary key auto_increment unique not null,
    Codigo_Barras varchar(45) not null,
    Data_Vencimento date not null,
    Pagamento_Forma_idPagamento_Forma int not null,
    foreign key(Pagamento_Forma_idPagamento_Forma)
        references Pagamento_Forma(idPagamento_Forma)
);

create table if not exists PIX(
    idPix int primary key auto_increment unique not null,
    chave_pix varchar(45),
    Status_PIX enum('Gerado', 
        'Expirado', 
        'Pago') not null,
    Pagamento_Forma_idPagamento_Forma int not null,
    foreign key(Pagamento_Forma_idPagamento_Forma)
        references Pagamento_Forma(idPagamento_Forma)
);

create table if not exists Pedido (
    idPedido int primary key auto_increment unique not null,
    Frete Decimal(8,2) not null,
    Data datetime not null,
    Status enum( 
        'AGUARDANDO_PAGAMENTO',
        'PAGAMENTO_REJEITADO',
        'PAGAMENTO_APROVADO',
        'EM_PREPARACAO',
        'ENVIADO',
        'ENTREGUE',
        'CANCELADO',
        'DEVOLVIDO',
        'REEMBOLSADO'
    ) not null,
    Rastreio varchar(45),
    Cliente_idCliente int not null,
    Pagamento_Forma_idPagamento_Forma int not null,
    Endereco_Extra_idEndereco_Extra int,
    foreign key(Cliente_idCliente)
        references Cliente(idCliente),
	foreign key(Pagamento_Forma_idPagamento_Forma)
		references Pagamento_Forma(idPagamento_Forma),
    foreign key(Endereco_Extra_idEndereco_Extra)
        references Endereco_Extra(idEndereco_Extra)
);

create table if not exists Parceiro(
    idParceiro int primary key auto_increment unique not null,
    Rua varchar(45) not null,
    Numero varchar(10),
    Complemento varchar(45),
    Bairro Varchar(45) not null,
    CEP char(8) not null 
		check(CEP >='00000000' and CEP <='99999999'),
    UF char(2) not null
		check(UF IN('AC','AL','AP','AM','BA','CE','DF','ES','GO',
              'MA','MT','MS','MG','PA','PB','PR','PE','PI',
              'RJ','RN','RS','RO','RR','SC','SP','SE','TO')),
    Pais varchar(45) not null
);

create table if not exists Vendedor(
    idVendedor int primary key auto_increment unique not null,
    Razao_Social varchar(45) not null,
    CNPJ char(14) unique not null,
    Data_Criacao date not null,
    Parceiro_idParceiro int not null,
    foreign key(Parceiro_idParceiro)
        references Parceiro(idParceiro)
);

create table if not exists Fornecedor(
    idFornecedor int primary key auto_increment unique not null,
    Razao_Social varchar(45) not null,
    CNPJ char(14) unique not null,
    Data_Criacao date not null,
    Parceiro_idParceiro int not null,
    foreign key(Parceiro_idParceiro)
        references Parceiro(idParceiro)
);

create table if not exists Produto(
    idProduto int primary key auto_increment unique not null,
    Descricao varchar(45) not null,
    Classificacao enum(
        'Bebe', 
        'Infantil', 
        'Adulto'
    ) not null,
    Categoria varchar(45) not null,
    Valor decimal(10,2) not null,
    Plataforma_idPlataforma int not null,
    Fornecedor_idFornecedor int not null,
    foreign key(Plataforma_idPlataforma)
        references Plataforma(idPlataforma),
    foreign key(Fornecedor_idFornecedor)
        references Fornecedor(idFornecedor)
);

create table if not exists Pedido_has_Produto(
    Pedido_idpedido int not null,
    Produto_idProduto int not null,
    Qtd int not null,
    Valor_Unitario decimal(10,2) not null,
    primary key(Pedido_idpedido, Produto_idProduto),
    foreign key(Pedido_idpedido)
        references Pedido(idPedido),
    foreign key(Produto_idProduto)
        references Produto(idProduto)
);

create table if not exists Produto_has_Vendedor(
    Produto_idProduto int not null,
    Vendedor_idVendedor int not null,
    primary key(Produto_idProduto, Vendedor_idVendedor),
    foreign key(Produto_idProduto)
        references Produto(idProduto),
    foreign key(Vendedor_idVendedor)
        references Vendedor(idVendedor)
);

create table if not exists Estoque(
    idEstoque int primary key auto_increment unique not null
);

create table if not exists Produto_has_Estoque(
    Produto_idProduto int not null,
    Estoque_idEstoque int not null,
    Qtd int not null,
    primary key(Produto_idProduto, Estoque_idEstoque),
    foreign key(Produto_idProduto)
        references Produto(idProduto),
    foreign key(Estoque_idEstoque)
        references Estoque(idEstoque)
);

-- alter table plataforma add column Nome varchar(45) not null;

#DML -- dados sintéticos gerados pelo ChatGPT
USE db_ecommerce;

-- =====================================================
-- 1. Plataforma (1)
-- =====================================================
INSERT INTO Plataforma (Nome) VALUES ('Paranoid');

-- =====================================================
-- 2. Parceiros (3)
-- =====================================================
INSERT INTO Parceiro (Rua, Bairro, CEP, UF, Pais)
VALUES
('Rua A', 'Centro', '12345678', 'SP', 'Brasil'),
('Rua B', 'Centro', '23456789', 'RJ', 'Brasil'),
('Rua C', 'Centro', '34567890', 'MG', 'Brasil');

-- =====================================================
-- 3. Fornecedores (3)
-- =====================================================
INSERT INTO Fornecedor (Razao_Social, CNPJ, Data_Criacao, Parceiro_idParceiro)
VALUES
('Fornecedor A', '11111111111111', '2015-01-01', 1),
('Fornecedor B', '22222222222222', '2016-01-01', 2),
('Fornecedor C', '33333333333333', '2017-01-01', 3);

-- =====================================================
-- 4. Produtos (10)
-- =====================================================
INSERT INTO Produto (Descricao, Classificacao, Categoria, Valor, Plataforma_idPlataforma, Fornecedor_idFornecedor)
VALUES
('Produto 1','Adulto','Geral', 19.90,1,1),
('Produto 2','Adulto','Geral', 29.90,1,1),
('Produto 3','Infantil','Geral',39.90,1,1),
('Produto 4','Infantil','Geral',49.90,1,2),
('Produto 5','Infantil','Geral',59.90,1,2),
('Produto 6','Bebe','Geral',69.90,1,2),
('Produto 7','Bebe','Geral',79.90,1,3),
('Produto 8','Adulto','Geral',89.90,1,3),
('Produto 9','Adulto','Geral',99.90,1,3),
('Produto 10','Infantil','Geral',109.90,1,3);

-- =====================================================
-- 5. Clientes (100)
-- =====================================================
INSERT INTO Cliente (Rua, Bairro, CEP, UF, Pais)
SELECT
    CONCAT('Rua ', n),
    'Centro',
    LPAD(n,8,'0'),
    'SP',
    'Brasil'
FROM (
    SELECT @i:=@i+1 n
    FROM
        (SELECT 1 UNION SELECT 2 UNION SELECT 3 UNION SELECT 4 UNION SELECT 5
         UNION SELECT 6 UNION SELECT 7 UNION SELECT 8 UNION SELECT 9 UNION SELECT 10) a,
        (SELECT 1 UNION SELECT 2 UNION SELECT 3 UNION SELECT 4 UNION SELECT 5
         UNION SELECT 6 UNION SELECT 7 UNION SELECT 8 UNION SELECT 9 UNION SELECT 10) b,
        (SELECT @i:=0) vars
    LIMIT 100
) t;

-- =====================================================
-- 6. Pessoa Física (1:1 com Cliente)
-- =====================================================
INSERT INTO Pessoa_Fisica (Nome, Sobrenome, CPF, Data_Nascimento, Cliente_idCliente)
SELECT
    CONCAT('Nome', idCliente),
    CONCAT('Sobrenome', idCliente),
    LPAD(idCliente,11,'0'),
    '1990-01-01',
    idCliente
FROM Cliente;

-- =====================================================
-- 7. Pagamento_Forma (1:1 com Pessoa_Fisica)
-- =====================================================
INSERT INTO Pagamento_Forma (Forma, Status_Transacao, Pessoa_Fisica_idPessoa_Fisica)
SELECT
    'PIX',
    'APROVADA',
    idPessoa_Fisica
FROM Pessoa_Fisica;

-- =====================================================
-- 8. Pedido (1:1 com Cliente e Pagamento)
-- =====================================================
INSERT INTO Pedido (Frete, Data, Status, Cliente_idCliente, Pagamento_Forma_idPagamento_Forma)
SELECT
    20.00,
    NOW(),
    'PAGAMENTO_APROVADO',
    c.idCliente,
    p.idPagamento_Forma
FROM Cliente c
JOIN Pagamento_Forma p
    ON p.idPagamento_Forma = c.idCliente;

-- =====================================================
-- 9. Pedido_has_Produto (1 produto por pedido)
-- =====================================================
INSERT INTO Pedido_has_Produto (Pedido_idpedido, Produto_idProduto, Qtd, Valor_Unitario)
SELECT
    idPedido,
    ((idPedido - 1) % 10) + 1,
    1,
    (SELECT Valor FROM Produto WHERE idProduto = ((idPedido - 1) % 10) + 1)
FROM Pedido;

-- =====================================================
-- 10. Estoque (1) + vínculo com produtos
-- =====================================================
INSERT INTO Estoque () VALUES ();

INSERT INTO Produto_has_Estoque (Produto_idProduto, Estoque_idEstoque, Qtd)
SELECT
    idProduto,
    1,
    100
FROM Produto;

#DQL
SELECT COUNT(*) FROM Cliente;          -- 100
SELECT COUNT(*) FROM Produto;          -- 10
SELECT COUNT(*) FROM Pedido;           -- 100
SELECT COUNT(*) FROM Pedido_has_Produto;
SELECT COUNT(*) FROM Parceiro; -- 3

-- 1 Recuperações simples (SELECT)
-- 1.1 Listar todos os clientes
SELECT * FROM Cliente;

-- 1.2 Listar produtos com seus valores
SELECT idProduto, Descricao, Valor
FROM Produto;

-- 2 Filtros com WHERE
-- 2.1 Produtos com valor maior que R$ 50
SELECT idProduto, Descricao, Valor
FROM Produto
WHERE Valor > 50;

-- 2.2 Pedidos entregues
SELECT idPedido, Data, Status
FROM Pedido
WHERE Status = 'ENTREGUE';

-- 3 Atributos derivados (expressões)
-- 3.1 Valor total do item no pedido
SELECT 
    php.Pedido_idPedido,
    php.Produto_idProduto,
    php.Qtd,
    php.Valor_Unitario,
    (php.Qtd * php.Valor_Unitario) AS Valor_Total_Item
FROM Pedido_has_Produto php;

-- 3.2 Pedido com frete + valor do produto
SELECT 
    p.idPedido,
    p.Frete,
    (php.Qtd * php.Valor_Unitario) AS Valor_Produtos,
    (p.Frete + (php.Qtd * php.Valor_Unitario)) AS Valor_Total_Pedido
FROM Pedido p
JOIN Pedido_has_Produto php 
    ON p.idPedido = php.Pedido_idPedido;
    
-- 4 Ordenação com ORDER BY
-- 4.1 Produtos mais caros primeiro
SELECT Descricao, Valor
FROM Produto
ORDER BY Valor DESC;

-- 4.2 Pedidos mais recentes
SELECT idPedido, Data, Status
FROM Pedido
ORDER BY Data DESC;

-- 5 Junções entre tabelas (JOIN)
-- 5.1 Pedidos com dados do cliente
SELECT 
    p.idPedido,
    p.Data,
    p.Status,
    c.idCliente,
    c.Bairro,
    c.UF
FROM Pedido p
JOIN Cliente c 
    ON p.Cliente_idCliente = c.idCliente;
    
-- 5.2 Produtos com seus fornecedores
SELECT 
    pr.idProduto,
    pr.Descricao,
    pr.Valor,
    f.Razao_Social AS Fornecedor
FROM Produto pr
JOIN Fornecedor f
    ON pr.Fornecedor_idFornecedor = f.idFornecedor;

-- 6 Agrupamentos com GROUP BY
-- 6.1 Quantidade de pedidos por status
SELECT 
    Status,
    COUNT(*) AS Total_Pedidos
FROM Pedido
GROUP BY Status;

-- 6.2 Total faturado por produto
SELECT 
    pr.Descricao,
    SUM(php.Qtd * php.Valor_Unitario) AS Faturamento_Total
FROM Pedido_has_Produto php
JOIN Produto pr
    ON php.Produto_idProduto = pr.idProduto
GROUP BY pr.Descricao;

-- 7 Filtros sobre grupos (HAVING)
-- 7.1 Produtos com faturamento acima de R$ 100
SELECT 
    pr.Descricao,
    SUM(php.Qtd * php.Valor_Unitario) AS Faturamento_Total
FROM Pedido_has_Produto php
JOIN Produto pr
    ON php.Produto_idProduto = pr.idProduto
GROUP BY pr.Descricao
HAVING SUM(php.Qtd * php.Valor_Unitario) > 100;

-- 7.2 Estados com mais de 10 pedidos
SELECT 
    c.UF,
    COUNT(p.idPedido) AS Total_Pedidos
FROM Pedido p
JOIN Cliente c
    ON p.Cliente_idCliente = c.idCliente
GROUP BY c.UF
HAVING COUNT(p.idPedido) > 10;

-- 8 Query COMPLETA
SELECT 
    c.UF,
    pr.Classificacao,
    COUNT(DISTINCT p.idPedido) AS Total_Pedidos,
    SUM(php.Qtd * php.Valor_Unitario) AS Faturamento
FROM Pedido p
JOIN Cliente c
    ON p.Cliente_idCliente = c.idCliente
JOIN Pedido_has_Produto php
    ON p.idPedido = php.Pedido_idPedido
JOIN Produto pr
    ON php.Produto_idProduto = pr.idProduto
WHERE p.Status = 'PAGAMENTO_APROVADO'
GROUP BY c.UF, pr.Classificacao
HAVING SUM(php.Qtd * php.Valor_Unitario) > 100
ORDER BY Faturamento DESC;







