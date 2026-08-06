-- 1. Faturamento Bruto: Qual foi o faturamento total da loja até agora, considerando apenas os pedidos que não foram cancelados?

SELECT SUM(valor_total) AS faturamento_total
FROM pedidos
WHERE status_pedido != 'Cancelado';

-- 2. Top Clientes: Quais são os 3 clientes que mais trouxeram receita para a loja? (Precisamos do nome do cliente, e-mail e o valor total gasto).

SELECT c.nome AS nome_cliente, c.email AS email_cliente, SUM(p.valor_total) AS valor_total
FROM pedidos p
JOIN clientes c
USING (id_cliente)
WHERE p.status_pedido != 'Cancelado'
GROUP BY c.id_cliente
ORDER BY valor_total DESC;

-- 3. Alerta de Estoque: O time de compras precisa saber quais produtos estão com o estoque abaixo de 15 unidades. Traga o nome do produto, a quantidade atual e o nome e e-mail do fornecedor correspondente para que eles possam fazer novos pedidos.

SELECT p.nome_produto, p.quantidade_estoque AS quantidade_atual, f.nome AS nome_fornecedor, f.email AS email_fornecedor
FROM produtos p 
JOIN fornecedor_produto fp
ON p.id_produto = fp.id_produto
JOIN fornecedores f
USING (id_fornecedor)
WHERE p.quantidade_estoque < 15;

-- 4. Análise de Categorias: Qual é o ticket médio (valor médio por pedido) da loja? E qual o total vendido (em Reais) por cada categoria de produto?
-- 4.1 Primeira query
SELECT ROUND(AVG(valor_total), 2) AS ticket_medio
from pedidos
where status_pedido != 'Cancelado';

-- 4.2 Segunda Query
SELECT SUM(ip.subtotal) AS total_vendido, c.nome_categoria
FROM pedidos pe
JOIN itens_pedido ip
ON pe.id_pedido = ip.id_pedido
JOIN produtos p
ON p.id_produto = ip.id_produto
JOIN categorias c
ON p.id_categoria = c.id_categoria
WHERE pe.status_pedido != 'Cancelado'
GROUP BY c.id_categoria;
