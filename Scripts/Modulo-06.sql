-- Aula 29 - Desafio 1: Converter preço para inteiro (sem centavos)
-- Exiba nome, preco original e preco convertido para inteiro
SELECT nome, preco AS preco_original,
CAST (preco AS integer) AS preco_convertido
FROM produtos 

-- Aula 29 - Desafio 2: Converter data_pedido para texto
-- Exiba pedido_id e data_pedido como texto
-- Número para texto
SELECT pedido_id,data_pedido,
CAST (data_pedido AS varchar) AS data_pedido_texto
FROM pedidos



SELECT CAST(123 AS VARCHAR);
-- Resultado: '123'

-- Texto para número inteiro
SELECT CAST('456' AS INTEGER);
-- Resultado: 456

-- Decimal para inteiro (trunca os decimais)
SELECT CAST(99.99 AS INTEGER);
-- Resultado: 99

-- Inteiro para decimal
SELECT CAST(10 AS NUMERIC(10,2));
-- Resultado: 10.00

-- Conversão em consultas reais
SELECT
    nome,
    preco,
    CAST(preco AS INTEGER) AS preco_inteiro,           -- Remove centavos
    CAST(ROUND(preco) AS INTEGER) AS preco_arredondado -- Arredonda antes
FROM produtos;
-- Exemplo: 199.90 → preco_inteiro: 199 | preco_arredondado: 200