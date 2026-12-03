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

