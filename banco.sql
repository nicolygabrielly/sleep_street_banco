CREATE DATABASE IF NOT EXISTS sleep_street;
USE sleep_street;

-- Tabela base de viajantes
CREATE TABLE IF NOT EXISTS viajante (
  id_viajante INT AUTO_INCREMENT PRIMARY KEY,
  nome VARCHAR(120) NOT NULL,
  email VARCHAR(150) UNIQUE NOT NULL,
  senha VARCHAR(255) NOT NULL,
  data_cadastro TIMESTAMP DEFAULT CURRENT_TIMESTAMP
);

-- Tabela oficial para o RF03 (Busca e Recomendação de Estabelecimentos por Preço)
CREATE TABLE IF NOT EXISTS estabelecimento (
  id_estabelecimento INT AUTO_INCREMENT PRIMARY KEY,
  nome VARCHAR(150) NOT NULL,
  categoria ENUM('restaurante', 'mercado', 'atracao', 'hospedagem') NOT NULL,
  faixa_preco ENUM('$', '$$', '$$$', '$$$$') NOT NULL,
  avaliacao_media DECIMAL(3,2),
  latitude DECIMAL(10,8) NOT NULL,
  longitude DECIMAL(11,8) NOT NULL,
  horario_abertura TIME,
  horario_fechamento TIME,
  ativo BOOLEAN DEFAULT TRUE
);

-- Tabela oficial para o RF04 (Gestão de Viagens e Orçamento)
CREATE TABLE IF NOT EXISTS viagem (
  id_viagem INT AUTO_INCREMENT PRIMARY KEY,
  id_viajante INT NOT NULL,
  titulo_viagem VARCHAR(120) NOT NULL,
  tipo_viagem ENUM('lazer', 'negocios') NOT NULL,
  destino_cidade VARCHAR(100) NOT NULL,
  destino_pais VARCHAR(100) NOT NULL,
  fuso_horario_destino VARCHAR(50),
  data_inicio DATE NOT NULL,
  data_fim DATE NOT NULL,
  orcamento_total DECIMAL(12,2) NOT NULL,
  ativa BOOLEAN DEFAULT TRUE,
  data_criacao TIMESTAMP DEFAULT CURRENT_TIMESTAMP
);

-- Tabela oficial para o RF04 (Registro Financeiro e Consolidação de Despesas)
CREATE TABLE IF NOT EXISTS despesa_viagem (
  id_despesa INT AUTO_INCREMENT PRIMARY KEY,
  id_viagem INT NOT NULL,
  categoria ENUM('transporte', 'hospedagem', 'alimentacao', 'passeios') NOT NULL,
  descricao VARCHAR(150) NOT NULL,
  valor_despesa DECIMAL(10,2) NOT NULL,
  data_despesa TIMESTAMP DEFAULT CURRENT_TIMESTAMP,
  FOREIGN KEY (id_viagem) REFERENCES viagem(id_viagem)
);

-- Dados iniciais de exemplo para RF03
INSERT INTO estabelecimento (nome, categoria, faixa_preco, avaliacao_media, latitude, longitude, horario_abertura, horario_fechamento, ativo) VALUES
('Cantina Bella Italia', 'restaurante', '$$', 4.80, -27.59537780, -48.54804990, '11:30:00', '23:00:00', TRUE),
('Mercado Central Express', 'mercado', '$', 4.20, -27.59730020, -48.54960980, '07:00:00', '22:00:00', TRUE),
('Mirante do Morro da Cruz', 'atracao', '$', 4.90, -27.58891230, -48.53214560, '06:00:00', '20:00:00', TRUE),
('Hotel Beira Mar Palace', 'hospedagem', '$$$', 4.70, -27.58123450, -48.54123450, '00:00:00', '23:59:59', TRUE),
('Lanchonete do Zé', 'restaurante', '$', 3.90, -23.55051990, -46.63330940, '08:00:00', '19:00:00', TRUE),
('Hostel Avenida Paulista', 'hospedagem', '$$', 4.60, -23.56141400, -46.65588190, '00:00:00', '23:59:59', TRUE);
