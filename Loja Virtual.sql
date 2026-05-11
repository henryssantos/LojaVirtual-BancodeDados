CREATE DATABASE LojaVirtual;

USE LojaVirtual;

CREATE TABLE clientes(
	id INT NOT NULL PRIMARY KEY AUTO_INCREMENT,
    nome VARCHAR(100) NOT NULL,
    email VARCHAR(100) NOT NULL,
    telefone VARCHAR(20)
);

CREATE TABLE produtos(
	id INT NOT NULL PRIMARY KEY AUTO_INCREMENT,
    nome VARCHAR(100) NOT NULL,
    preco DECIMAL(10,2) NOT NULL,
    estoque INT NOT NULL
);

INSERT INTO clientes (nome, email, telefone) VALUES
('Ana Silva',      'ana@email.com',     '71 91111-1111'),
('Carlos Lima',    'carlos@email.com',  '71 92222-2222'),
('Beatriz Souza',  'beatriz@email.com', '71 93333-3333'),
('Diego Ferreira', 'diego@email.com',   '71 94444-4444'),
('Elena Costa',    'elena@email.com',   '71 95555-5555');


INSERT INTO produtos (nome, preco, estoque) VALUES
('Notebook',      3500.00, 10),
('Mouse',           85.00, 50),
('Teclado',        150.00, 30),
('Monitor',       1200.00, 15),
('Headset',        250.00, 25);

SELECT * FROM clientes;

SELECT * FROM produtos;

ALTER TABLE clientes
ADD COLUMN data_cadastro DATE;

ALTER TABLE produtos
ADD COLUMN categoria VARCHAR(50);

UPDATE produtos
SET preco = 3200.00
WHERE id = 1;

UPDATE clientes
SET telefone = '7199999-0000'
WHERE id = 1;

DELETE FROM clientes
WHERE id = 5;

DELETE FROM produtos
WHERE id = 5;

DROP TABLE produtos;

CREATE TABLE produtos (
	id INT NOT NULL PRIMARY KEY AUTO_INCREMENT,
    nome VARCHAR(100) NOT NULL,
    preco DECIMAL(10,2),
    estoque INT NOT NULL,
    categoria VARCHAR(50)
);

INSERT INTO produtos(nome, preco, estoque, categoria) VALUES
('Notebook', 3200.00, 10, 'Informatica'),
('Mouse', 85.00, 50, 'Periferico'),
('Teclado', 150.00, 30, 'Periferico'),
('Monitor', 1200.00, 15, 'Informatica');

SELECT * FROM clientes;
SELECT * FROM produtos;
