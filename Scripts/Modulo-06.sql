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

-- Aula 30
COALESCE(NULL, NULL, 'terceiro', 'quarto')
-- Resultado: 'terceiro'

COALESCE('primeiro', 'segundo', 'terceiro')
-- Resultado: 'primeiro'

COALESCE(NULL, NULL, NULL)
-- Resultado: NULL (todos são nulos)

SELECT
    nome,
    COALESCE(telefone, 'Sem contato') AS contato
FROM clientes;

-- Calcular valor total com frete (frete pode ser NULL)
SELECT
    pedido_id,
    valor_total,
    COALESCE(frete, 0) AS frete,
    valor_total + COALESCE(frete, 0) AS valor_final
FROM pedidos;

-- Aula 30 - Desafio 1: Substituir comentários nulos por "Sem comentarios"
-- Exiba o ID da avaliação, o ID do cliente e o comentário tratado
SELECT avaliacao_id, cliente_id,
coalesce(comentario,'sem comentario') AS "comentario tratato"
FROM avaliacoes

-- Aula 30 - Desafio 2: Simular correção de pedido com erro de sistema
-- Exiba o pedido 7 com status "cancelado" e data de entrega realizada ajustada para NULL
SELECT pedido_id, cliente_id, 'cancelado' AS status,
NULLIF(data_entrega_realizada, data_entrega_realizada) AS ajuste_data
FROM pedidos
WHERE pedido_id = 7;














