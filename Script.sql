-- Criação do banco de dados --
-- Nome: Maria Eduarda Silva Oliveira --
-- RA: 12530616 --

create database APEX;
use APEX;

CREATE TABLE Cliente (
    id INT AUTO_INCREMENT PRIMARY KEY,
    nome VARCHAR(100) NOT NULL,
    cpf CHAR(11) NOT NULL UNIQUE,
    rua VARCHAR(100),
    numero INT,
    bairro VARCHAR(50),
    cidade VARCHAR(50),
    estado CHAR(2),
    cep CHAR(8)
);

CREATE TABLE Telefone_Cliente (
    id INT AUTO_INCREMENT PRIMARY KEY,
    id_cliente INT NOT NULL,
    telefone VARCHAR(15) NOT NULL,

    FOREIGN KEY (id_cliente)
    REFERENCES Cliente(id)
);

CREATE TABLE Email_Cliente (
    id INT AUTO_INCREMENT PRIMARY KEY,
    id_cliente INT NOT NULL,
    email VARCHAR(100) NOT NULL,

    FOREIGN KEY (id_cliente)
    REFERENCES Cliente(id)
);

CREATE TABLE Fornecedor (
    id INT AUTO_INCREMENT PRIMARY KEY,
    nome VARCHAR(100) NOT NULL,
    cnpj CHAR(14) NOT NULL UNIQUE,
    data_cadastro DATE NOT NULL,
    rua VARCHAR(100),
    numero INT,
    bairro VARCHAR(50),
    cidade VARCHAR(50),
    estado CHAR(2),
    cep CHAR(8)
);

CREATE TABLE Telefone_Fornecedor (
    id INT AUTO_INCREMENT PRIMARY KEY,
    id_fornecedor INT NOT NULL,
    telefone VARCHAR(15) NOT NULL,

    FOREIGN KEY (id_fornecedor)
    REFERENCES Fornecedor(id)
);

CREATE TABLE Email_Fornecedor (
    id INT AUTO_INCREMENT PRIMARY KEY,
    id_fornecedor INT NOT NULL,
    email VARCHAR(100) NOT NULL,

    FOREIGN KEY (id_fornecedor)
    REFERENCES Fornecedor(id)
);

CREATE TABLE Produto (
    id INT AUTO_INCREMENT PRIMARY KEY,
    nome VARCHAR(100) NOT NULL,
    descricao VARCHAR(255),
    categoria VARCHAR(50),
    preco_unit DECIMAL(10,2) NOT NULL,
    codigo_barras VARCHAR(30) UNIQUE
);

CREATE TABLE Fornecimento (
    id_fornecedor INT NOT NULL,
    id_produto INT NOT NULL,
    data_cadastro DATE NOT NULL,

    PRIMARY KEY (id_fornecedor, id_produto),

    FOREIGN KEY (id_fornecedor)
    REFERENCES Fornecedor(id),

    FOREIGN KEY (id_produto)
    REFERENCES Produto(id)
);

CREATE TABLE Venda (
    id INT AUTO_INCREMENT PRIMARY KEY,
    id_cliente INT NOT NULL,
    data_compra DATE NOT NULL,
    hora_compra TIME NOT NULL,
    forma_pagamento VARCHAR(30),
    valor_compra DECIMAL(10,2),
    pedido_sit VARCHAR(30),

    FOREIGN KEY (id_cliente)
    REFERENCES Cliente(id)
);

CREATE TABLE Item_Venda (
    id INT AUTO_INCREMENT PRIMARY KEY,
    id_venda INT NOT NULL,
    id_produto INT NOT NULL,
    id_fornecedor INT NOT NULL,
    quantidade_comprada INT NOT NULL,
    preco_unit DECIMAL(10,2) NOT NULL,

    FOREIGN KEY (id_venda)
    REFERENCES Venda(id),

    FOREIGN KEY (id_produto)
    REFERENCES Produto(id),

    FOREIGN KEY (id_fornecedor)
    REFERENCES Fornecedor(id)
);

CREATE TABLE Transportadora (
    id INT AUTO_INCREMENT PRIMARY KEY,
    nome VARCHAR(100) NOT NULL,
    cnpj CHAR(14) NOT NULL UNIQUE,
    site VARCHAR(100)
);

CREATE TABLE Telefone_Transportadora (
    id INT AUTO_INCREMENT PRIMARY KEY,
    id_transportadora INT NOT NULL,
    telefone VARCHAR(15) NOT NULL,

    FOREIGN KEY (id_transportadora)
    REFERENCES Transportadora(id)
);

CREATE TABLE Entrega (
    id INT AUTO_INCREMENT PRIMARY KEY,
    id_venda INT NOT NULL,
    id_transportadora INT NOT NULL,
    data_prevista DATE,
    data_envio DATE,
    codigo_rastreio VARCHAR(50),
    data_entrega DATE,

    FOREIGN KEY (id_venda)
    REFERENCES Venda(id),

    FOREIGN KEY (id_transportadora)
    REFERENCES Transportadora(id)
);

CREATE TABLE Estoque (
    id INT AUTO_INCREMENT PRIMARY KEY,
    id_produto INT NOT NULL,
    id_fornecedor INT,
    quantidade INT NOT NULL,
    tipo_mov VARCHAR(20),
    data_mov DATE,

    FOREIGN KEY (id_produto)
    REFERENCES Produto(id),

    FOREIGN KEY (id_fornecedor)
    REFERENCES Fornecedor(id)
);

-- INSERÇÃO DE DADOS --

-- Insere na tabela Cliente.
INSERT INTO Cliente (nome, cpf, rua, numero, bairro, cidade, estado, cep) VALUES
('Maria Silva', '12345678901', 'Rua A', 100, 'Centro', 'São Paulo', 'SP', '01000000'),
('João Souza', '98765432100', 'Rua B', 200, 'Jardins', 'Guarulhos', 'SP', '02000000'),
('Ana Lima', '45678912300', 'Rua C', 300, 'Vila Nova', 'Osasco', 'SP', '03000000');

-- Insere de clientes
INSERT INTO Telefone_Cliente (id_cliente, telefone) VALUES
(1, '11999999999'),
(2, '11988888888'),
(3, '11977777777');

-- Insere três e-mails de clientes
INSERT INTO Email_Cliente (id_cliente, email) VALUES
(1, 'maria@email.com'),
(2, 'joao@email.com'),
(3, 'ana@email.com');

-- Insere três fornecedores
INSERT INTO Fornecedor (nome, cnpj, data_cadastro, rua, numero, bairro, cidade, estado, cep) VALUES
('Fornecedor Alpha', '11111111000111', '2022-01-10', 'Rua X', 10, 'Centro', 'São Paulo', 'SP', '04000000'),
('Fornecedor Beta', '22222222000122', '2021-03-15', 'Rua Y', 20, 'Centro', 'Campinas', 'SP', '05000000'),
('Fornecedor Gama', '33333333000133', '2020-06-20', 'Rua Z', 30, 'Centro', 'Santos', 'SP', '06000000');

-- Insere telefones dos fornecedores
INSERT INTO Telefone_Fornecedor (id_fornecedor, telefone) VALUES
(1, '1133333333'),
(2, '1144444444'),
(3, '1155555555');

-- Insere e-mails dos fornecedores
INSERT INTO Email_Fornecedor (id_fornecedor, email) VALUES
(1, 'contato@alpha.com'),
(2, 'contato@beta.com'),
(3, 'contato@gama.com');

-- Insere três produtos
INSERT INTO Produto
(nome, descricao, categoria, preco_unit, codigo_barras) VALUES
('Notebook', 'Notebook Dell', 'Eletrônicos', 3500.00, '111111'),
('Mouse', 'Mouse Sem Fio', 'Periféricos', 80.00, '222222'),
('Teclado', 'Teclado Mecânico', 'Periféricos', 250.00, '333333');

-- Relaciona fornecedores e produtos
INSERT INTO Fornecimento (id_fornecedor, id_produto, data_cadastro) VALUES
(1, 1, '2024-01-01'),
(2, 2, '2024-01-02'),
(3, 3, '2024-01-03');

-- Insere três vendas
INSERT INTO Venda (id_cliente, data_compra, hora_compra, forma_pagamento, valor_compra, pedido_sit) VALUES
(1, '2025-06-01', '10:00:00', 'PIX', 3500.00, 'Entregue'),
(2, '2025-06-02', '11:00:00', 'Cartão', 160.00, 'Enviado'),
(3, '2025-06-03', '12:00:00', 'Boleto', 250.00, 'Processando');

-- Insere itens das vendas
INSERT INTO Item_Venda (id_venda, id_produto, id_fornecedor, quantidade_comprada, preco_unit) VALUES
(1, 1, 1, 1, 3500.00),
(2, 2, 2, 2, 80.00),
(3, 3, 3, 1, 250.00);

-- Insere transportadoras
INSERT INTO Transportadora (nome, cnpj, site) VALUES
('TransLog', '44444444000144', 'www.translog.com'),
('EntregaJá', '55555555000155', 'www.entregaja.com'),
('ExpressBR', '66666666000166', 'www.expressbr.com');

-- Insere telefones das transportadoras
INSERT INTO Telefone_Transportadora (id_transportadora, telefone) VALUES
(1, '1166666666'),
(2, '1177777777'),
(3, '1188888888');

-- Insere entregas
INSERT INTO Entrega (id_venda, id_transportadora, data_prevista, data_envio, codigo_rastreio, data_entrega) VALUES
(1, 1, '2025-06-05', '2025-06-02', 'BR123', '2025-06-04'),
(2, 2, '2025-06-06', '2025-06-03', 'BR456', NULL),
(3, 3, '2025-06-07', '2025-06-04', 'BR789', NULL);

-- Insere movimentações de estoque
INSERT INTO Estoque(id_produto, id_fornecedor, quantidade, tipo_mov, data_mov) VALUES
(1, 1, 10, 'Entrada', '2025-05-01'),
(2, 2, 20, 'Entrada', '2025-05-02'),
(3, 3, 15, 'Saída', '2025-05-03');

-- ATUALIZAÇÃO DE DADOS -- 

-- Atualiza o preço do produto Notebook.
UPDATE Produto
SET preco_unit = 3800.00
WHERE id = 1;

-- Atualiza a cidade da cliente Maria Silva.
UPDATE Cliente
SET cidade = 'Barueri'
WHERE id = 1;

-- Atualiza o status da venda 2 para Entregue.
UPDATE Venda
SET pedido_sit = 'Entregue'
WHERE id = 2;

-- Criar um comando SQL de busca que busque todas as informações de alguma tabela e possui a comparação maior igual e a comparação menor 
-- Busca todos os produtos com preço maior ou igual a 100 e menor que 4000.
SELECT * FROM Produto WHERE preco_unit >= 100 AND preco_unit < 4000;

-- Criar um comando SQL de busca que busque 3 colunas de alguma tabela e possui o BETWEEN  
-- Busca id, nome e preço dos produtos com preço entre 50 e 1000.
SELECT id, nome, preco_unit FROM Produto WHERE preco_unit BETWEEN 50 AND 1000;

-- Criar um comando SQL de busca que busque 5 colunas de alguma tabela e possui o IN  
-- Busca cinco colunas dos clientes localizados em São Paulo, Osasco ou Barueri.
SELECT id, nome, cpf, cidade, estado FROM Cliente WHERE cidade IN ('São Paulo' , 'Osasco', 'Barueri');

-- Criar um comando SQL de busca que busque todas as informações de alguma tabela e possui o LIKE 
-- Busca todos os fornecedores cujo nome começa com "Fornecedor".
SELECT * FROM Fornecedor WHERE nome LIKE 'Fornecedor%'; 

-- Criar um comando SQL de busca que possui o OR 
-- Busca vendas pagas com PIX ou Cartão.
SELECT * FROM Venda WHERE forma_pagamento = 'PIX' OR forma_pagamento = 'Cartão';

-- Criar um comando SQL de busca que possui o OR e o AND 
-- Busca vendas pagas com PIX ou Cartão e que estejam entregues.
SELECT * FROM Venda WHERE (forma_pagamento = 'PIX' OR forma_pagamento = 'Cartão') AND pedido_sit = 'Entregue'; 

-- Criar um comando SQL de busca que possui o MAX 
-- Retorna o maior preço cadastrado entre os produtos.
SELECT MAX(preco_unit) AS maior_preco FROM Produto; 

-- Criar um comando SQL de busca que possui o SUM 
-- Soma o valor total de todas as vendas registradas.
SELECT SUM(valor_compra) AS total_vendas FROM Venda;

-- Criar um comando SQL de busca que possui o INNER JOIN 
-- Soma o valor total de todas as vendas registradas.
-- Busca informações das vendas juntamente com os dados dos clientes que realizaram as compras.
SELECT * FROM Venda V INNER JOIN Cliente C ON V.id_cliente = C.id;

-- Criar um comando SQL de busca que possui o LEFT JOIN 
-- Lista todos os clientes, mesmo aqueles que não possuem vendas cadastradas.
SELECT * FROM Cliente C LEFT JOIN Venda V ON C.id = V.id_cliente;

-- Criar um comando SQL de busca que possui o RIGHT JOIN 
-- Lista todas as vendas e seus respectivos clientes.
SELECT * FROM Cliente C RIGHT JOIN Venda V ON C.id = V.id_cliente;

-- Criar um comando SQL de busca que possui o INNER JOIN, o LIKE e o BETWEEN 
SELECT P.nome,IV.preco_unit, IV.quantidade_comprada FROM Item_Venda IV
INNER JOIN Produto P ON IV.id_produto = P.id WHERE P.nome LIKE 'M%'
AND IV.preco_unit BETWEEN 50 AND 500;

-- Criar um comando SQL de busca que possui o INNER JOIN e o COUNT 
-- Conta quantas vendas cada cliente realizou.
SELECT C.nome, COUNT(V.id) AS quantidade_vendas FROM Cliente C
INNER JOIN Venda V ON C.id = V.id_cliente
GROUP BY C.nome; 

-- Criar um comando SQL de busca que envolve 3 tabelas e que possui 2x o INNER JOIN 
-- Exibe cliente, venda e forma de pagamento das compras realizadas.
SELECT C.nome, V.id AS venda, V.forma_pagamento FROM Cliente C
INNER JOIN Venda V ON C.id = V.id_cliente INNER JOIN
Item_Venda IV ON V.id = IV.id_venda;
    
-- Criar um comando SQL de busca que envolve 3 tabelas e que possui 2x o INNER JOIN, o OR e a comparação menor igual
-- Busca vendas cujo valor seja menor ou igual a R$ 500
-- e que tenham sido pagas com PIX ou Boleto.
SELECT C.nome, V.valor_compra, V.forma_pagamento FROM Cliente C
INNER JOIN Venda V ON C.id = V.id_cliente INNER JOIN Item_Venda IV
ON V.id = IV.id_venda
WHERE (V.forma_pagamento = 'PIX' OR V.forma_pagamento = 'Boleto')
AND V.valor_compra <= 500;

-- Criar um comando SQL de busca que envolve 3 tabelas e que possui 1x o LEFT JOIN, 2x o INNER JOIN, e o IN 
-- Exibe informações de clientes, vendas e produtos
-- para clientes localizados em cidades específicas.
SELECT C.nome, C.cidade, V.id AS venda, P.nome AS produto
FROM Cliente C LEFT JOIN Venda V ON C.id = V.id_cliente
INNER JOIN Item_Venda IV ON V.id = IV.id_venda INNER JOIN Produto P ON IV.id_produto = P.id
WHERE C.cidade IN ('Barueri','Osasco','Guarulhos');

-- Criar um comando SQL de busca que envolve 4 tabelas 
-- Exibe cliente, venda, produto e fornecedor relacionado ao item vendido.
SELECT C.nome AS cliente, V.id AS venda, P.nome AS produto, F.nome AS fornecedor
FROM Cliente C INNER JOIN Venda V ON C.id = V.id_cliente INNER JOIN Item_Venda IV
ON V.id = IV.id_venda INNER JOIN Produto P
ON IV.id_produto = P.id INNER JOIN Fornecedor F ON IV.id_fornecedor = F.id;

-- Criar um comando SQL de busca que possui UNION 
-- Une nomes de clientes e fornecedores em uma única consulta.
SELECT nome FROM Cliente UNION  SELECT nome FROM Fornecedor;

-- Criar um comando SQL de busca que possui UNION ALL, 2x o INNER JOIN e a comparação diferente 
-- Exibe clientes com vendas diferentes de PIX
-- e repete os registros caso existam nomes iguais.
SELECT C.nome, V.forma_pagamento FROM Cliente C
INNER JOIN Venda V ON C.id = V.id_cliente INNER JOIN Item_Venda IV ON V.id = IV.id_venda
WHERE V.forma_pagamento <> 'PIX'
UNION ALL
SELECT F.nome, 'Fornecedor' FROM Fornecedor F;

-- Criar um comando SQL de busca que simule o FULL JOIN 
-- Simula um FULL JOIN entre Cliente e Venda.
SELECT * FROM Cliente C LEFT JOIN Venda V ON C.id = V.id_cliente
UNION
SELECT * FROM Cliente C RIGHT JOIN Venda V ON C.id = V.id_cliente;

-- Criar um usuário que pode realizar o CRUD em todas as tabelas, com exceção em 2 tabelas que só pode realizar a leitura das informações 
-- Cria um usuário para acesso ao banco.
CREATE USER 'usuario_loja'@'localhost' IDENTIFIED BY 'Senha123';

-- Concede CRUD em todas as tabelas.
GRANT SELECT, INSERT, UPDATE, DELETE ON APEX.* TO 'usuario_loja'@'localhost';

-- Remove permissões de alteração em Estoque.
REVOKE INSERT, UPDATE, DELETE ON APEX.Estoque FROM 'usuario_loja'@'localhost';

-- Remove permissões de alteração em Entrega.
REVOKE INSERT, UPDATE, DELETE ON APEX.Entrega FROM 'usuario_loja'@'localhost';
FLUSH PRIVILEGES;

-- Alterar a estrutura de alguma tabela 
-- Adiciona uma coluna para observações da venda.
ALTER TABLE Venda ADD observacao VARCHAR(200);

-- Mostrar a nova estrutura da tabela alterada
-- Exibe a estrutura atualizada da tabela Venda.
DESCRIBE Venda;