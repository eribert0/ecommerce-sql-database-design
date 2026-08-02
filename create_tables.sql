-- ============================================================
-- E-commerce SQL Database Design
-- Schema completo: clientes, produtos, pedidos e relacionamentos
-- ============================================================

CREATE TABLE categorias (
    id_categoria SERIAL PRIMARY KEY,
    nome_categoria VARCHAR(100) NOT NULL,
    descricao VARCHAR(255)
);

CREATE TABLE clientes (
    id_cliente SERIAL PRIMARY KEY,
    nome VARCHAR(255) NOT NULL,
    email VARCHAR(255) NOT NULL UNIQUE,
    cpf VARCHAR(11) UNIQUE,
    telefone VARCHAR(20),
    data_cadastro TIMESTAMP DEFAULT CURRENT_TIMESTAMP,
    ativo BOOLEAN DEFAULT TRUE
);

CREATE TABLE fornecedores (
    id_fornecedor SERIAL PRIMARY KEY,
    nome VARCHAR(255) NOT NULL,
    cnpj VARCHAR(14) NOT NULL UNIQUE,
    email VARCHAR(100),
    telefone VARCHAR(100) NOT NULL
);

CREATE TABLE funcionarios (
    id_funcionario SERIAL PRIMARY KEY,
    nome VARCHAR(255) NOT NULL,
    cargo VARCHAR(100) NOT NULL,
    email VARCHAR(100),
    ativo BOOLEAN DEFAULT TRUE
);

CREATE TABLE produtos (
    id_produto SERIAL PRIMARY KEY,
    nome_produto VARCHAR(150) NOT NULL,
    descricao VARCHAR(255),
    preco_venda NUMERIC(10,2) NOT NULL,
    quantidade_estoque INT NOT NULL DEFAULT 0,
    id_categoria INT NOT NULL,
    ativo BOOLEAN DEFAULT TRUE,

    CONSTRAINT fk_categoria
        FOREIGN KEY (id_categoria) REFERENCES categorias(id_categoria)
        ON DELETE RESTRICT
);

CREATE TABLE enderecos (
    id_endereco SERIAL PRIMARY KEY,
    id_cliente INT NOT NULL,
    logradouro VARCHAR(100) NOT NULL,
    numero VARCHAR(10),
    complemento VARCHAR(100),
    bairro VARCHAR(100) NOT NULL,
    cidade VARCHAR(100) NOT NULL,
    estado CHAR(2) NOT NULL,
    cep CHAR(8) NOT NULL,
    tipo VARCHAR(30),
    principal BOOLEAN DEFAULT FALSE,

    CONSTRAINT fk_cliente
        FOREIGN KEY (id_cliente) REFERENCES clientes(id_cliente)
        ON DELETE CASCADE
);

CREATE TABLE fornecedor_produto (
    id_fornecedor_produto SERIAL PRIMARY KEY,
    id_fornecedor INT NOT NULL,
    id_produto INT NOT NULL,
    preco_compra NUMERIC(10,2) NOT NULL CHECK (preco_compra >= 0),
    prazo_entrega INT CHECK (prazo_entrega >= 0),
    codigo_produto_fornecedor VARCHAR(50),

    CONSTRAINT fk_fornecedor
        FOREIGN KEY (id_fornecedor) REFERENCES fornecedores(id_fornecedor),

    CONSTRAINT fk_produto
        FOREIGN KEY (id_produto) REFERENCES produtos(id_produto),

    CONSTRAINT un_fornecedor_produto
        UNIQUE (id_fornecedor, id_produto)
);

CREATE TABLE pedidos (
    id_pedido SERIAL PRIMARY KEY,
    id_cliente INT NOT NULL,
    id_funcionario INT,
    status_pedido VARCHAR(20) NOT NULL
        CHECK (status_pedido IN (
            'Pendente', 'Pago', 'Enviado', 'Entregue', 'Cancelado'
        )),
    data_pedido TIMESTAMP NOT NULL DEFAULT CURRENT_TIMESTAMP,
    valor_total NUMERIC(10,2) NOT NULL,
    forma_pagamento VARCHAR(50) NOT NULL
        CHECK (forma_pagamento IN ('Pix', 'Cartao', 'Boleto')),
    observacao VARCHAR(255),

    CONSTRAINT fk_cliente
        FOREIGN KEY (id_cliente) REFERENCES clientes(id_cliente),

    CONSTRAINT fk_funcionario
        FOREIGN KEY (id_funcionario) REFERENCES funcionarios(id_funcionario)
);

CREATE TABLE itens_pedido (
    id_item SERIAL PRIMARY KEY,
    id_pedido INT NOT NULL,
    id_produto INT NOT NULL,
    quantidade INT NOT NULL CHECK (quantidade > 0),
    preco_unitario NUMERIC(10,2) NOT NULL CHECK (preco_unitario >= 0),
    desconto NUMERIC(10,2) NOT NULL DEFAULT 0 CHECK (desconto >= 0),
    subtotal NUMERIC(10,2)
        GENERATED ALWAYS AS ((quantidade * preco_unitario) - desconto) STORED,

    CONSTRAINT fk_pedido
        FOREIGN KEY (id_pedido) REFERENCES pedidos(id_pedido)
        ON DELETE CASCADE,

    CONSTRAINT fk_produto
        FOREIGN KEY (id_produto) REFERENCES produtos(id_produto)
);
