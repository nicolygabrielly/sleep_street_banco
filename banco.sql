CREATE DATABASE IF NOT EXISTS sleep_street;
USE sleep_street;

-- Tabela para o RF04 (Gestão de Viagens)
CREATE TABLE viagens (
    id INT AUTO_INCREMENT PRIMARY KEY,
    nome VARCHAR(100) NOT NULL,
    tipo VARCHAR(50) NOT NULL, -- lazer, negocios
    destino VARCHAR(100) NOT NULL,
    data_inicio DATE NOT NULL,
    data_fim DATE NOT NULL,
    orcamento DECIMAL(10, 2) NOT NULL,
    gasto DECIMAL(10, 2) DEFAULT 0.00,
    status VARCHAR(20) DEFAULT 'active',
    descricao TEXT
);

-- Tabela para o RF03 (Busca e Recomendação de Estabelecimentos por Preço)
CREATE TABLE estabelecimentos (
    id INT AUTO_INCREMENT PRIMARY KEY,
    nome VARCHAR(100) NOT NULL,
    categoria VARCHAR(50) NOT NULL, -- restaurante, mercado, atracao, hospedagem
    faixa_preco VARCHAR(10) NOT NULL, -- $, $$, $$$
    avaliacao_media DECIMAL(2, 1) NOT NULL,
    cidade VARCHAR(100)
);

-- Dados iniciais de exemplo
INSERT INTO estabelecimentos (nome, categoria, faixa_preco, avaliacao_media, cidade) VALUES
('Cantina Bella Italia', 'restaurante', '$$', 4.8, 'Florianópolis, SC'),
('Mercado Central Express', 'mercado', '$', 4.2, 'Florianópolis, SC'),
('Mirante do Morro da Cruz', 'atracao', '$', 4.9, 'Florianópolis, SC'),
('Hotel Beira Mar Palace', 'hospedagem', '$$$', 4.7, 'Florianópolis, SC'),
('Lanchonete do Zé', 'restaurante', '$', 3.9, 'São Paulo, SP'),
('Hostel Avenida Paulista', 'hospedagem', '$$', 4.6, 'São Paulo, SP');
