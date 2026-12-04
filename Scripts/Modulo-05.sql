-- Aula 24 - Desafio 1: Calcular quantos dias se passaram desde cada pedido
-- Exiba pedido_id, data_pedido, data atual e dias desde o pedido
SELECT pedido_id, data_pedido,
current_date  AS "data atual",
current_date - data_pedido AS "dias desde o pedido"
FROM pedidos

-- Aula 24 - Desafio 2: Mostrar idade aproximada dos clientes
-- Exiba o nome, data de nascimento e idade em anos
SELECT nome, data_nascimento,
EXTRACT(YEAR FROM AGE(data_nascimento)) AS idade
FROM clientes

--Aula 25

-- Extrair o ano de cada pedido
SELECT
    pedido_id,
    data_pedido,
    EXTRACT(YEAR FROM data_pedido) AS ano
FROM pedidos

-- Extrair mês e ano
SELECT
    pedido_id,
    EXTRACT(MONTH FROM data_pedido) AS mes,
    EXTRACT(YEAR FROM data_pedido) AS ano
FROM pedidos

-- Descobrir o dia da semana
SELECT
    pedido_id,
    data_pedido,
    EXTRACT(DOW FROM data_pedido) AS dia_semana
FROM pedidos

-- Pedidos de janeiro
SELECT * FROM pedidos
WHERE EXTRACT(MONTH FROM data_pedido) = 1

-- Pedidos de 2024
SELECT * FROM pedidos
WHERE EXTRACT(YEAR FROM data_pedido) = 2024

-- Pedidos de fim de semana (Sábado e Domingo)
SELECT * FROM pedidos
WHERE EXTRACT(DOW FROM data_pedido) IN (0, 6);

--aula26

-- Calcular prazo de entrega (7 dias após o pedido)
SELECT
    pedido_id,
    data_pedido,
    data_pedido + INTERVAL '7 days' AS prazo_entrega
FROM pedidos;

-- Calcular data de vencimento (30 dias)
SELECT
    pedido_id,
    data_pedido,
    data_pedido + INTERVAL '30 days' AS vencimento
FROM pedidos;

-- Pedidos que deveriam ser entregues até hoje
SELECT * FROM pedidos
WHERE data_pedido + INTERVAL '7 days' <= CURRENT_DATE;

-- Aniversário do próximo ano
SELECT
    nome,
    data_nascimento,
    data_nascimento + INTERVAL '1 year' * (
        EXTRACT(YEAR FROM CURRENT_DATE) - EXTRACT(YEAR FROM data_nascimento) + 1
    ) AS proximo_aniversario
FROM clientes;

--Aula 27
SELECT * FROM pedidos p 

-- Diferença simples em dias
SELECT
    pedido_id,
    data_pedido,
    data_entrega_prevista ,
    data_entrega_prevista  - data_pedido AS dias_para_entrega
FROM pedidos
WHERE data_entrega_prevista  IS NOT NULL;

-- Usando AGE() para diferença completa
SELECT
    pedido_id,
    AGE(data_entrega_prevista , data_pedido) AS tempo_entrega
FROM pedidos
WHERE data_entrega_prevista  IS NOT NULL;
-- Resultado: "5 days" ou "1 mon 2 days"

-- Calcular idade em anos
SELECT
    nome,
    data_nascimento,
    EXTRACT(YEAR FROM AGE(CURRENT_DATE, data_nascimento)) AS idade
FROM clientes;

--calculando Atrasos 

-- Verificar dias de entrega vs prazo (7 dias)
SELECT
    pedido_id,
    data_pedido,
    data_entrega_prevista ,
    data_entrega_prevista  - data_pedido AS dias_reais,
    data_pedido + INTERVAL '7 days' AS prazo_estimado
FROM pedidos
WHERE data_entrega_prevista  IS NOT NULL;

-- Aula 28

-- Exibir o nome do mês
SELECT TO_CHAR(data_pedido, 'Month') AS nome_mes FROM pedidos;
-- Resultado: "January", "February", "March", etc.

-- Combinando com dia e ano
SELECT TO_CHAR(data_pedido, 'DD Month YYYY') FROM pedidos;
-- Resultado: "15 July 2024"

-- Exibir o nome do dia da semana
SELECT TO_CHAR(data_pedido, 'Day') AS dia_semana FROM pedidos;
-- Resultado: "Monday", "Tuesday", "Wednesday", etc.

-- Combinando com data
SELECT TO_CHAR(data_pedido, 'Day, DD/MM/YYYY') FROM pedidos;
-- Resultado: "Monday, 15/07/2024"

-- Sem TM: adiciona espaços para completar 9 caracteres
SELECT TO_CHAR(data_pedido, 'Month') FROM pedidos;
-- Resultado: "July     " (com 5 espaços extras)

-- Com TM: remove os espaços extras
SELECT TO_CHAR(data_pedido, 'TMMonth') FROM pedidos;
-- Resultado: "July" (sem espaços)

-- Sem TM: espaços aparecem no resultado
SELECT TO_CHAR(data_pedido, 'Day, DD Month YYYY') FROM pedidos;
-- Resultado: "Monday   , 15 July      2024"

-- Com TM: resultado limpo
SELECT TO_CHAR(data_pedido, 'TMDay, DD TMMonth YYYY') FROM pedidos;
-- Resultado: "Monday, 15 July 2024"

-- Formato brasileiro (DD/MM/YYYY)
SELECT
    pedido_id,
    TO_CHAR(data_pedido, 'DD/MM/YYYY') AS data_formatada
FROM pedidos;

-- Formato americano (MM-DD-YYYY)
SELECT TO_CHAR(data_pedido, 'MM-DD-YYYY') AS data_us
FROM pedidos;

-- Com nome do mês
SELECT TO_CHAR(data_pedido, 'DD "de" Month "de" YYYY') AS data_extenso
FROM pedidos;
-- Resultado: "15 de July     de 2024"

-- Usar TMMonth para remover espaços extras
SELECT TO_CHAR(data_pedido, 'DD "de" TMMonth "de" YYYY') AS data_extenso
FROM pedidos;
-- Resultado: "15 de July de 2024"
