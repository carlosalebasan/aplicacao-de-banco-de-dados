USE DB_T05429_PEDRO_KLEIZ;

#1
SELECT p.level_name, AVG(s.amount) AS media_vendas
FROM NEQ_SALES s
JOIN NEQ_PERFORMANCE_LEVELS p
ON s.amount BETWEEN p.min_value AND p.max_value
GROUP BY p.level_name
HAVING AVG(s.amount) > 5000;

#2
SELECT g.grade, COUNT(e.id) AS total_funcionarios
FROM NEQ_EMPLOYEES e
JOIN NEQ_SALARY_GRADES g
ON e.salary BETWEEN g.min_salary AND g.max_salary
GROUP BY g.grade
HAVING COUNT(e.id) > 5;

#3
SELECT r.level_name, SUM(c.score) AS total_score
FROM NEQ_CLIENTS c
JOIN NEQ_CREDIT_RISKS r
ON c.score BETWEEN r.min_value AND r.max_value
GROUP BY r.level_name
HAVING SUM(c.score) > 15000;

-- ===================================================
SELECT * FROM NEQ_SALES;
-- ===================================================


/*4. Título: Classificação de Preço de Produtos.
o Descrição: Liste o nome de cada produto e sua categoria de
preço (Barato, Médio, Caro).
o Tabelas: NEQ_PRODUCTS, NEQ_PRICE_RANGES.
o Dica: Use BETWEENentre o preço do produto e os limites da
faixa.*/

SELECT
	P.NAME AS PRODUTO,
    R.CATEGORY AS CATEGORIA_PRECO
FROM NEQ_PRODUCTS P
INNER JOIN NEQ_PRICE_RANGES R 
	ON P.PRICE BETWEEN R.MIN_PRICE AND R.MAX_PRICE
ORDER BY P.NAME;


/*5. Título: Níveis de Fidelidade de Clientes.
o Descrição: Exiba o nome do cliente e o nível de fidelidade
baseado no total de pontos acumulados.
o Tabelas: NEQ_CUSTOMERS, NEQ_LOYALTY_LEVELS.
o Dica: Compare os pontos totais com os valores mínimo e máximo
da tabela de níveis.*/

SELECT
	C.NAME AS CLIENTE,
    L.LEVEL AS NIVEL_FIDELIDADE
FROM NEQ_CUSTOMERS C 
INNER JOIN NEQ_LOYALTY_LEVELS L 
	ON C.POINTS BETWEEN L.MIN_POINTS AND L.MAX_POINTS
ORDER BY C.NAME;


/*6. Título: Status de Estoque de Segurança.
o Descrição: Mostre o status de segurança de cada item do
inventário com base na quantidade atual.
o Tabelas: NEQ_INVENTORY, NEQ_STOCK_STATUS.
o Dica: Utilize operadores >= e <= para vincular a quantidade ao
status.*/

SELECT
	I.ID AS ITEM_ID,
    I.QUANTITY AS QUANTIDADE,
    S.STATUS AS CLASSIF_ESTOQUE
FROM NEQ_INVENTORY I
INNER JOIN NEQ_STOCK_STATUS S 
	ON I.QUANTITY >= S.MIN_QTY AND I.QUANTITY <= S.MAX_QTY
    ORDER BY I.ID;

/*7. Título: Identificação de Faixas Etárias.
o Descrição: Classifique os usuários em grupos geracionais
(Jovem, Adulto, Sênior) de acordo com a idade.
o Tabelas: NEQ_USERS, NEQ_AGE_GROUPS.
o Dica: OJOIN deve ser feito comparando a coluna idade com as
colunas de limite de idade.*/

SELECT
	U.ID,
    U.NAME AS NOME_USUARIO,
    U.AGE AS IDADE,
    A.GROUP_NAME AS GRUPO_ETARIO
FROM NEQ_USERS U
INNER JOIN NEQ_AGE_GROUPS A 
	ON U.AGE >= A.MIN_AGE AND U.AGE <= A.MAX_AGE
    ORDER BY U.ID;

/*8. Título: Categorização de Peso de Encomendas.
o Descrição: Relacione cada encomenda ao seu tipo de frete
baseado no peso total em kg.
o Tabelas: NEQ_PACKAGES, NEQ_SHIPPING_TYPES.
o Dica: Verifique em qual intervalo de peso cada pacote se
enquadra.*/

SELECT
	P.ID AS IDENTIFICADOR,
    P.WEIGHT AS PESO,
    S.SHIPPING_TYPE AS TIPO_FRETE
FROM NEQ_PACKAGES P
INNER JOIN NEQ_SHIPPING_TYPES S 
	ON P.WEIGHT BETWEEN S.MIN_WEIGHT AND S.MAX_WEIGHT
    ORDER BY P.ID;

-- =====================================================
# Seção 3: Desafios de Prática (Nível Médio)
-- =====================================================

/*9. Título: Avaliação de Notas Acadêmicas.
o Descrição: Converta as notas numéricas dos alunos em
conceitos alfabéticos (A, B, C, D, F).
o Tabelas: NEQ_STUDENTS, NEQ_GRADE_SCALES.
o Dica: Associe a nota final do aluno à faixa de pontuação
correspondente.*/

SELECT
	S.ID AS IDENTIF_ALUNO,
    S.NAME AS NOME_ALUNO,
    S.SCORE AS NOTA_FINAL,
    G.GRADE AS CONCEITO
FROM NEQ_STUDENTS S
INNER JOIN NEQ_GRADE_SCALES G
	ON S.SCORE BETWEEN G.MIN_SCORE AND G.MAX_SCORE
    ORDER BY S.ID;


/*10.Título: Monitoramento de Sensores Industriais.
o Descrição: Liste os sensores que estão operando em
temperaturas consideradas "Críticas".
o Tabelas: NEQ_SENSORS, NEQ_THERMAL_ALERTS.
o Dica: Filtre pelo nome do alerta após realizar o non-equi join.*/

SELECT
	S.ID AS SENSOR,
    S.TEMPERATURE,
    T.ALERT_NAME AS ALERTA
FROM NEQ_SENSORS S
INNER JOIN NEQ_THERMAL_ALERTS T
	ON S.TEMPERATURE >= T.min_temp AND S.TEMPERATURE <= T.max_temp
	WHERE T.ALERT_NAME = 'CRÍTICO'
	ORDER BY S.ID;
    
    
/*11.Título: Cálculo de Descontos por Volume.
o Descrição: Exiba o ID do pedido e o percentual de desconto
aplicado com base no valor total da compra.
o Tabelas: NEQ_ORDERS, NEQ_DISCOUNT_RULES.
o Dica: Relacione o valor do pedido com os limites de faturamento
da regra de desconto.*/

SELECT
	O.ID AS ID_PEDIDO,
	D.DISCOUNT_PERCENT AS DESCONTO
FROM NEQ_ORDERS O 
INNER JOIN NEQ_DISCOUNT_RULES D 
	ON O. TOTAL_VALUE >= D.MIN_VALUE AND O.TOTAL_VALUE <= D.MAX_VALUE
    ORDER BY O.ID;

/*12.Título: Ranking de Experiência de Funcionários.
o Descrição: Classifique os funcionários em níveis de senioridade
baseando-se nos meses de experiência.
o Tabelas: NEQ_STAFF, NEQ_SENIORITY_LEVELS.
o Dica: Use operadores de comparação para definir o nível
baseado no tempo de serviço.*/

SELECT
	S.NAME AS FUNCIONARIO,
    L.LEVEL AS SENIORIDADE
FROM NEQ_STAFF S
INNER JOIN NEQ_SENIORITY_LEVELS L 
	ON S.MONTHS_EXP >= L.MIN_MONTHS AND S.MONTHS_EXP <= L.MAX_MONTHS
    ORDER BY L.LEVEL;
    
    
/*13.Título: Classificação de Consumo de Energia.
o Descrição: Atribua um selo de eficiência (A, B, C) para máquinas
baseado no consumo em Watts.
o Tabelas: NEQ_MACHINES, NEQ_ENERGY_RATINGS.
o Dica: Compare o consumo da máquina com os intervalos de cada
letra de eficiência.*/

SELECT
	M.ID AS MAQUINA,
	E.RATING AS EFICIENCIA
FROM NEQ_MACHINES M 
INNER JOIN NEQ_ENERGY_RATINGS E 
	ON M.CONSUMPTION >= E.MIN_WATTS AND M.CONSUMPTION <= E.MAX_WATTS
    ORDER BY M.CONSUMPTION;

-- =====================================================
# Seção 4: Desafios de Prática (Nível Desafiante)
-- =====================================================

/*14.Título: Auditoria de Prazos de Entrega.
o Descrição: Identifique pedidos cujo tempo de entrega (em dias)
superou o limite da categoria "Entrega Padrão".
o Tabelas: NEQ_DELIVERIES, NEQ_SERVICE_LIMITS.
o Dica: Utilize o operador > para encontrar registros fora da
conformidade esperada.*/

SELECT * FROM NEQ_DELIVERIES;
SELECT * FROM NEQ_SERVICE_LIMITS;

SELECT
	D.ID AS ENTREGA,
	D.DELIVERY_DAYS AS TEMPO_DIAS,
	S.SERVICE_TYPE AS SERVIÇO
FROM NEQ_DELIVERIES D 
INNER JOIN NEQ_SERVICE_LIMITS S 
	ON D.DELIVERY_DAYS > S.MAX_DAYS
    WHERE S.SERVICE_TYPE = 'Padrão'
    ORDER BY D.ID;
    

/*15.Título: Bonificação de Vendedores por Meta.
o Descrição: Liste vendedores que atingiram metas de faturamento
que dão direito a bônus acima de 10%.
o Tabelas: NEQ_SALESPERSONS, NEQ_BONUS_TIERS.
o Dica: Combine o join não idêntico com um filtro WHERE no
percentual de bônus.*/

SELECT * FROM NEQ_SALESPERSONS;
SELECT * FROM NEQ_BONUS_TIERS;

SELECT
	S.ID AS IDENTIFICADOR,
    S.SALES_TOTAL AS TOTAL_VENDIDO,
	B.BONUS_PERCENT AS BONUS
FROM NEQ_SALESPERSONS S
INNER JOIN NEQ_BONUS_TIERS B
	ON S.SALES_TOTAL BETWEEN B.MIN_VALUE AND B.MAX_VALUE
WHERE B.BONUS_PERCENT > 10
ORDER BY S.ID;
		

/*16.Título: Análise de Urgência de Lote.
o Descrição: Categorize lotes de produtos por urgência de venda
baseando-se nos dias restantes para o vencimento.
o Tabelas: NEQ_BATCHES, NEQ_URGENCY_RULES.
o Dica: Calcule a diferença de datas (DATEDIFF ou similar) antes
de realizar a junção com as regras.*/

select * from NEQ_URGENCY_RULES;

SELECT
	B.ID,
    B.EXPIRATION_DATE AS VALIDADE,
		 DATEDIFF(B.EXPIRATION_DATE, CURDATE()) AS DIAS_RESTANTES,
	U.URGENCY_LEVEL AS NIVEL
FROM NEQ_BATCHES B 
	INNER JOIN NEQ_URGENCY_RULES U 
    ON DATEDIFF(B.EXPIRATION_DATE, CURDATE()) BETWEEN U.MIN_DAYS AND U.MAX_DAYS
    ORDER BY B.ID;

17.Título: Tributação de Importação Progressiva.
o Descrição: Calcule o imposto estimado para produtos importados
baseando-se no seu valor de mercado.
o Tabelas: NEQ_IMPORTS, NEQ_TAX_BRACKETS.
o Dica: Multiplique o valor do produto pela alíquota encontrada
através da junção por faixa de preço.
18.Título: Segmentação de Mercado por Gasto Acumulado.
o Descrição: Classifique os clientes em segmentos de mercado
(Bronze, Silver, Gold, Platinum) baseando-se no gasto histórico
total.
o Tabelas: NEQ_CLIENT_STATS, NEQ_MARKET_SEGMENTS.
o Dica: Utilize o gasto acumulado para encontrar o nome do
segmento correspondente