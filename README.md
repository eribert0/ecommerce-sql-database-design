# E-commerce SQL Database Design

Modelagem relacional de um e-commerce fictício, do zero, com foco em
integridade referencial e boas práticas de modelagem em PostgreSQL.

## Entidades
Clientes, Endereços, Categorias, Produtos, Fornecedores, Funcionários,
Pedidos, Itens do Pedido, Fornecedor-Produto (relação N:N).

## Destaques técnicos
- Coluna calculada (`GENERATED ALWAYS AS ... STORED`) para subtotal de itens.
- Constraints `CHECK` simulando enums (status do pedido, forma de pagamento).
- Relação N:N entre fornecedores e produtos, com preço de compra por fornecedor.

## Status
🚧 Em andamento — schema criado e testado do zero. Próximos passos:
popular com dados fictícios e escrever queries analíticas de negócio.

## Como rodar
1. Crie um banco PostgreSQL vazio.
2. Execute `create_tables.sql` nele.