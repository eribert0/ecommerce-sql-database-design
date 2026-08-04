-- ==========================================
-- SEED DATA - LOJA DB
-- ==========================================


-- ==========================================
-- CATEGORIAS
-- ==========================================

INSERT INTO categorias (nome_categoria, descricao)
VALUES
('Eletrônicos', 'Produtos eletrônicos em geral'),
('Livros', 'Livros físicos e digitais de diversos gêneros'),
('Roupas', 'Vestuário masculino, feminino e infantil.'),
('Alimentos', 'Produtos alimentícios e bebidas.'),
('Móveis', 'Mesas, cadeiras, sofás, armários e outros móveis.'),
('Esportes', 'Artigos esportivos e equipamentos para atividades físicas.'),
('Beleza', 'Produtos de maquiagem, cosméticos e cuidados pessoais.'),
('Brinquedos', 'Brinquedos, jogos e itens para crianças.');


-- ==========================================
-- FORNECEDORES
-- ==========================================

INSERT INTO fornecedores (nome, cnpj, email, telefone)
VALUES
('Tech Distribuidora Ltda', '12345678000195', 'contato@techdistribuidora.com.br', '11987654321'),
('Alfa Suprimentos ME', '98765432000110', 'vendas@alfasuprimentos.com.br', '21998765432');


-- ==========================================
-- FUNCIONÁRIOS
-- ==========================================

INSERT INTO funcionarios (nome, cargo, email, ativo)
VALUES
('João Silva', 'Gerente', 'joao.silva@empresa.com', TRUE),
('Mariana Costa', 'Analista de Estoque', 'mariana.costa@empresa.com', TRUE),
('Carlos Oliveira', 'Assistente Administrativo', 'carlos.oliveira@empresa.com', FALSE),
('Fernanda Lima', 'Coordenadora de Compras', 'fernanda.lima@empresa.com', TRUE),
('Ricardo Mendes', 'Vendedor', 'ricardo.mendes@empresa.com', TRUE),
('Patrícia Gomes', 'Auxiliar Financeiro', 'patricia.gomes@empresa.com', TRUE);


-- ==========================================
-- CLIENTES
-- ==========================================

INSERT INTO clientes
(nome, email, cpf, telefone, data_cadastro, ativo)
VALUES
('Ana Souza', 'ana.souza@email.com', '12345678901', '11999991111', '2025-01-10', TRUE),
('Bruno Almeida', 'bruno.almeida@email.com', '23456789012', '21988882222', '2025-02-15', TRUE),
('Carla Mendes', 'carla.mendes@email.com', '34567890123', '31977773333', '2026-03-20', TRUE),
('Diego Ferreira', 'diego.ferreira@email.com', '45678901234', '41966664444', '2026-04-05', FALSE),
('Eduarda Lima', 'eduarda.lima@email.com', '56789012345', '51955555555', '2026-05-12', TRUE),
('Felipe Rocha', 'felipe.rocha@email.com', '67890123456', '61944446666', '2026-06-18', TRUE);


-- ==========================================
-- ENDEREÇOS
-- ==========================================

INSERT INTO enderecos
(id_cliente, logradouro, numero, complemento, bairro, cidade, estado, cep, tipo, principal)
VALUES
(1, 'Rua das Flores', '120', 'Apartamento 201', 'Centro', 'São Paulo', 'SP', '01001000', 'Residencial', TRUE),
(2, 'Avenida Brasil', '850', 'Casa', 'Jardim América', 'Rio de Janeiro', 'RJ', '20040002', 'Residencial', TRUE),
(3, 'Rua dos Ipês', '45', 'Bloco B Apto 302', 'Savassi', 'Belo Horizonte', 'MG', '30140071', 'Residencial', TRUE),
(4, 'Rua das Palmeiras', '300', 'Sala 5', 'Centro', 'Curitiba', 'PR', '80010000', 'Comercial', TRUE);


-- ==========================================
-- PRODUTOS
-- ==========================================

INSERT INTO produtos
(nome_produto, descricao, preco_venda, quantidade_estoque, id_categoria, ativo)
VALUES

('Notebook Dell Inspiron', 'Notebook 15,6 com SSD de 512 GB', 3899.90, 12, 1, TRUE),
('Mouse Gamer RGB', 'Mouse óptico com iluminação RGB', 149.90, 35, 1, TRUE),

('Clean Code', 'Livro sobre boas práticas de programação', 119.90, 25, 2, TRUE),
('Dom Casmurro', 'Romance clássico de Machado de Assis', 39.90, 50, 2, TRUE),

('Camiseta Básica', 'Camiseta de algodão unissex', 49.90, 80, 3, TRUE),
('Calça Jeans', 'Calça jeans masculina slim', 129.90, 40, 3, TRUE),

('Café Torrado 500g', 'Café torrado e moído tradicional', 24.90, 100, 4, TRUE),
('Chocolate ao Leite', 'Barra de chocolate 100g', 8.90, 150, 4, TRUE),

('Mesa de Escritório', 'Mesa de madeira para escritório', 499.90, 10, 5, TRUE),
('Cadeira Ergonômica', 'Cadeira com apoio lombar regulável', 899.90, 8, 5, TRUE),

('Bola de Futebol', 'Bola oficial tamanho 5', 89.90, 30, 6, TRUE),
('Garrafa Térmica', 'Garrafa esportiva 750ml', 59.90, 45, 6, TRUE),

('Shampoo Hidratante', 'Shampoo para todos os tipos de cabelo', 29.90, 60, 7, TRUE),
('Perfume Masculino', 'Fragrância amadeirada 100ml', 199.90, 20, 7, TRUE),

('Quebra-Cabeça 1000 Peças', 'Quebra-cabeça para toda família', 69.90, 25, 8, TRUE);


-- ==========================================
-- FORNECEDOR_PRODUTO
-- ==========================================

INSERT INTO fornecedor_produto
(id_fornecedor, id_produto, preco_compra, prazo_entrega, codigo_produto_fornecedor)
VALUES
(1, 1, 3200.00, 7, 'TEC-NOTE-001'),
(1, 2, 95.00, 5, 'TEC-MOUSE-002'),
(1, 9, 380.00, 10, 'TEC-MESA-009'),
(1, 10, 700.00, 12, 'TEC-CADEIRA-010'),

(2, 3, 80.00, 15, 'ALF-LIVRO-003'),
(2, 4, 25.00, 10, 'ALF-LIVRO-004'),
(2, 5, 30.00, 8, 'ALF-ROUPA-005'),
(2, 6, 85.00, 8, 'ALF-ROUPA-006'),
(2, 7, 15.00, 5, 'ALF-ALIM-007'),
(2, 8, 5.00, 5, 'ALF-ALIM-008');


-- ==========================================
-- PEDIDOS
-- ==========================================

INSERT INTO pedidos
(id_cliente, id_funcionario, status_pedido, data_pedido, valor_total, forma_pagamento, observacao)
VALUES
(1, 1, 'Entregue', '2026-07-01', 4049.80, 'Cartao', 'Compra realizada pelo site'),
(2, 2, 'Pago', '2026-07-05', 219.70, 'Pix', 'Cliente solicitou entrega rápida'),
(3, 1, 'Enviado', '2026-07-10', 574.60, 'Boleto', 'Entrega para endereço residencial'),
(4, 3, 'Cancelado', '2026-07-15', 99.70, 'Cartao', 'Cliente cancelou o pedido');


-- ==========================================
-- ITENS PEDIDO
-- ==========================================

INSERT INTO itens_pedido
(id_pedido, id_produto, quantidade, preco_unitario, desconto)
VALUES
(1, 1, 1, 3899.90, 0),
(1, 2, 1, 149.90, 0),

(2, 3, 1, 119.90, 0),
(2, 5, 2, 49.90, 0),

(3, 9, 1, 499.90, 0),
(3, 7, 3, 24.90, 0),

(4, 7, 2, 24.90, 0),
(4, 5, 1, 49.90, 0);