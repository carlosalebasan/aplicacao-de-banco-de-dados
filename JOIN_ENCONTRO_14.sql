USE DB_T05429_CARLOS_ALEXANDRE;

-- =====================================
-- CRIAÇÃO DAS TABELAS
-- =====================================

CREATE TABLE JN_CAR (
    ID INT PRIMARY KEY,
    JN_CAR_NAME VARCHAR(100) NOT NULL,
    JN_CAR_BRAND VARCHAR(100) NOT NULL, -- MARCA
    JN_CAR_YEAR INT NOT NULL
);

CREATE TABLE JN_CUSTOMER (
    ID INT PRIMARY KEY,
    JN_CUSTOMER_NAME VARCHAR(100) NOT NULL,
    JN_CUSTOMER_COUNTRY VARCHAR(100) NOT NULL
);

CREATE TABLE JN_SALE (
    ID INT PRIMARY KEY,
    JN_SALE_CAR_ID INT NOT NULL,
    JN_SALE_CUSTOMER_ID INT NOT NULL,
    JN_SALE_PRICE DECIMAL(10,2) NOT NULL,
    JN_SALE_DATE DATE NOT NULL,

    CONSTRAINT FK_SALE_CAR
        FOREIGN KEY (JN_SALE_CAR_ID)
        REFERENCES JN_CAR(ID),

    CONSTRAINT FK_SALE_CUSTOMER
        FOREIGN KEY (JN_SALE_CUSTOMER_ID)
        REFERENCES JN_CUSTOMER(ID)
);

-- =====================================
-- INSERTS JN_CAR (10 registros)
-- =====================================

INSERT INTO JN_CAR VALUES
(1, 'Civic', 'Honda', 2020),
(2, 'Corolla', 'Toyota', 2021),
(3, 'Gol', 'Volkswagen', 2019),
(4, 'Onix', 'Chevrolet', 2022),
(5, 'HB20', 'Hyundai', 2021),
(6, 'Fiesta', 'Ford', 2018),
(7, 'Cruze', 'Chevrolet', 2020),
(8, 'Renegade', 'Jeep', 2023),
(9, 'Compass', 'Jeep', 2022),
(10, 'Argo', 'Fiat', 2021);

-- =====================================
-- INSERTS JN_CUSTOMER (8 registros)
-- =====================================

INSERT INTO JN_CUSTOMER VALUES
(1, 'João Silva', 'Brasil'),
(2, 'Maria Souza', 'Brasil'),
(3, 'Carlos Lima', 'Argentina'),
(4, 'Ana Costa', 'Chile'),
(5, 'Pedro Santos', 'Uruguai'),
(6, 'Fernanda Rocha', 'Brasil'),
(7, 'Lucas Oliveira', 'Paraguai'),
(8, 'Juliana Martins', 'Brasil');

-- =====================================
-- INSERTS JN_SALE (12 registros)
-- =====================================

INSERT INTO JN_SALE VALUES
(1, 1, 1, 95000.00, '2024-01-10'),
(2, 2, 2, 110000.00, '2024-01-15'),
(3, 3, 3, 55000.00, '2024-02-01'),
(4, 4, 4, 85000.00, '2024-02-10'),
(5, 5, 5, 78000.00, '2024-03-05'),
(6, 6, 6, 45000.00, '2024-03-12'),
(7, 7, 7, 98000.00, '2024-04-01'),
(8, 8, 8, 130000.00, '2024-04-05'),
(9, 9, 1, 145000.00, '2024-05-10'),
(10, 10, 2, 72000.00, '2024-05-15'),
(11, 1, 3, 93000.00, '2024-06-01'),
(12, 2, 4, 108000.00, '2024-06-20');

-- =====================================
-- EXERCÍCIOS
-- =====================================

-- 1) RETORNAR A QUANTIDADE TOTAL DE VENDAS

SELECT COUNT(*) AS TOTAL_SALES
FROM JN_SALE;


-- 2) RETORNAR A QUANTIDADE DE VENDAS POR CARRO

SELECT 
	JN_SALE_CAR_ID,
    COUNT(*) AS TOTAL_SALES
FROM JN_SALE
GROUP BY JN_SALE_CAR_ID;

-- 3) RETORNAR A QUANTIDADE DE COMPRAS POR CLIENTE

SELECT
	JN_SALE_CUSTOMER_ID,
	COUNT(*) AS TOTAL_PURCHASES
FROM JN_SALE
GROUP BY JN_SALE_CUSTOMER_ID;

-- 4) QUANTIDADE DE VENDAS POR MARCA DO CARRO

SELECT
	C.JN_CAR_BRAND,
	COUNT(*) AS TOTAL_SALES
FROM JN_SALE S
JOIN JN_CAR C ON S.JN_SALE_CAR_ID = C.ID
GROUP BY C.JN_CAR_BRAND;

-- 5) QUANTIDADE DE CLIENTES POR PAÍS 

SELECT
	JN_CUSTOMER_COUNTRY,
	COUNT(*) AS TOTAL_COSTUMERS
FROM JN_CUSTOMER
GROUP BY JN_CUSTOMER_COUNTRY;

-- =====================================
-- JOINS
-- =====================================

/*06 Retorne o nome do carro e o preço da venda
Dica: INNER JOIN entre JN_CAR e JN_SALE*/

SELECT
	C.JN_CAR_NAME AS CAR_NAME,
	S.JN_SALE_PRICE AS SALES_PRICE
FROM JN_SALE S
JOIN JN_CAR C ON S.JN_SALE_CAR_ID = C.ID;



/*07 Retorne o nome do cliente e o preço que ele pagou
Dica: INNER JOIN entre JN_CUSTOMER e JN_SALE*/
SELECT
	CUSTOMER.JN_CUSTOMER_NAME AS CUSTOMER_NAME,
    SALE.JN_SALE_PRICE AS SALE_PRICE
FROM JN_SALE S
JOIN JN_CUSTOMER C ON S.JN_SALE_CUSTOMER_ID = C.ID;

/*08 Retorne o nome do cliente e o nome do carro
Dica: JOIN entre as 3 tabelas*/

SELECT
	CA.JN_CAR_NAME AS CAR_NAME,
    C.JN_CUSTOMER_NAME AS CUSTOMER_NAME
FROM JN_SALE S 
JOIN JN_CUSTOMER C ON S.JN_SALE_CUSTOMER_ID = C.ID
JOIN JN_CAR CA ON S.JN_SALE_CAR_ID = CA.ID;

/*09 Retorne o nome do carro, a marca e o preço da venda
Dica: JOIN entre JN_CAR e JN_SALE*/

SELECT
	C.JN_CAR_NAME AS CAR_NAME,
    C.JN_CAR_BRAND AS CAR_BRAND,
    S.JN_SALE_PRICE AS SALE_PRICE
FROM JN_SALE S
JOIN JN_CAR C ON S.JN_SALE_CAR_ID = C.ID;


/*10 Retorne todas as vendas com o nome do cliente e a data
Dica: JOIN entre JN_CUSTOMER e JN_SALE*/

SELECT
    C.JN_CUSTOMER_NAME AS CUSTOMER_NAME,
    S.JN_SALE_DATE AS SALE_DATE
FROM JN_SALE S
INNER JOIN JN_CUSTOMER C ON S.JN_SALE_CUSTOMER_ID = C.ID;

/*11 Retorne todos os carros vendidos com o nome do cliente
Dica: JOIN entre as 3 tabelas*/

SELECT
	CA.JN_CAR_NAME AS CAR_NAME,
    C.JN_CUSTOMER_NAME AS CUSTOMER_NAME
FROM JN_SALE S
INNER JOIN JN_CUSTOMER C ON S.JN_SALE_CUSTOMER_ID = C.ID
INNER JOIN JN_CAR CA ON S.JN_SALE_CAR_ID = CA.ID;

/*12 Retorne o nome do carro e o cliente que comprou
Dica: JOIN entre as 3 tabelas*/

SELECT
	CA.JN_CAR_NAME AS CAR_NAME,
    C.JN_CUSTOMER_NAME AS CUSTOMER_NAME
FROM JN_SALE S 
INNER JOIN JN_CUSTOMER C ON S.JN_SALE_CUSTOMER_ID = C.ID
INNER JOIN JN_CAR CA ON S.JN_SALE_CAR_ID = CA.ID;

/*13 Retorne o preço, o nome do carro e o nome do cliente
Dica: JOIN entre as 3 tabelas*/

SELECT
	CA.JN_CAR_NAME AS CAR_NAME,
    C.JN_CUSTOMER_NAME AS CUSTOMER_NAME,
    S.JN_SALE_PRICE AS SALE_PRICE
FROM JN_SALE S 
INNER JOIN JN_CUSTOMER C ON S.JN_SALE_CUSTOMER_ID = C.ID
INNER JOIN JN_CAR CA ON S.JN_SALE_CAR_ID = CA.ID;

/*14 Retorne todas as vendas ordenadas pelo preço
Dica: usar ORDER BY*/

-- RESPOSTA 01 SEM JOIN:
SELECT * FROM JN_SALE 
ORDER BY JN_SALE_PRICE;

-- RESPOSTA 02 COM JOIN:
SELECT
	CA.JN_CAR_NAME AS CAR_NAME,
    S.JN_SALE_PRICE AS SALE_PRICE
FROM JN_SALE S 
INNER JOIN JN_CAR CA ON S.JN_SALE_CAR_ID = CA.ID
ORDER BY SALE_PRICE;
	
/*15 Retorne o nome do cliente, o país e o carro comprado
Dica: JOIN entre as 3 tabelas*/

SELECT
	C.JN_CUSTOMER_NAME AS CUSTOMER_NAME,
    C.JN_CUSTOMER_COUNTRY AS COUNTRY,
    CA.JN_CAR_NAME AS CAR_NAME
FROM JN_SALE S 
INNER JOIN JN_CAR CA ON S.JN_SALE_CAR_ID = CA.ID
INNER JOIN JN_CUSTOMER C ON S.JN_SALE_CUSTOMER_ID = C.ID;

/*16 Retorne todos os carros, mesmo aqueles que não possuem venda
Dica: LEFT JOIN*/

SELECT 
	CA.JN_CAR_NAME,
    CA.JN_CAR_BRAND,
    S.JN_SALE_PRICE
FROM JN_CAR CA 
LEFT JOIN JN_SALE S ON S.JN_SALE_CAR_ID;

/*17 Retorne apenas os carros que não possuem venda
Dica: LEFT JOIN + WHERE ISNULL*/

SELECT 
	CA.JN_CAR_NAME,
    CA.JN_CAR_BRAND,
    S.JN_SALE_PRICE
FROM JN_CAR CA 
LEFT JOIN JN_SALE S ON S.JN_SALE_CAR_ID
WHERE JN_SALE_CUSTOMER_ID IS NULL;

/*18 Retorne todos os clientes, mesmo aqueles que não possuem compras
Dica: LEFT JOIN*/

SELECT
	C.JN_CUSTOMER_NAME,
    S.JN_SALE_DATE
FROM JN_CUSTOMER C 
LEFT JOIN JN_SALE S ON S.JN_SALE_CUSTOMER_ID = C.ID;

/*19 Retorne apenas os clientes que nunca compraram
Dica: LEFT JOIN + WHERE ISNULL*/

SELECT
	C.JN_CUSTOMER_NAME AS CUSTOMER_NAME,
    S.JN_SALE_PRICE AS SALE_PRICE
FROM JN_CUSTOMER C 
LEFT JOIN JN_SALE S ON S.JN_SALE_CUSTOMER_ID = C.ID
WHERE JN_SALE_DATE IS NULL;

/*20 Retorne os carros e o preço da venda, se existir
Dica: LEFT JOIN*/

SELECT
	CA.JN_CAR_NAME AS CAR_NAME,
    S.JN_SALE_PRICE AS SALE_PRICE
FROM JN_CAR CA 
LEFT JOIN JN_SALE S ON S.JN_SALE_CAR_ID = CA.ID;

/*21 Retorne os clientes e o carro comprado, se existir
Dica: LEFT JOIN*/

SELECT
	CA.JN_CAR_NAME AS CAR_NAME,
    C.JN_CUSTOMER_NAME AS CUSTOMER_NAME
FROM JN_CUSTOMER C
LEFT JOIN JN_SALE S ON S.JN_SALE_CUSTOMER_ID = C.ID
LEFT JOIN JN_CAR CA ON S.JN_SALE_CAR_ID = CA.ID;

22
Retorne todos os carros e seus respectivos clientes, se houver
Dica: LEFT JOIN
23
Retorne carros com ou sem comprador
Dica: LEFT JOIN
24
Retorne clientes com ou sem compras
Dica: LEFT JOIN
25
Retorne os carros que não possuem venda
Dica: LEFT JOIN + IS NULL
26
Retorne o cliente que fez a compra mais cara
Dica: usar MAX
27
Retorne o carro mais caro vendido
Dica: ORDER BY DESC
28
Retorne o total gasto por cliente
Dica: GROUP BY
29
Retorne os clientes que compraram mais de um carro
Dica: HAVING
30
Retorne os carros que nunca foram vendidos
Dica: LEFT JOIN + IS NULL