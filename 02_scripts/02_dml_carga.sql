-- =========================================
-- PROJETO: BANCO DE DADOS DE EVENTOS
-- SCRIPT: 02 - DML (CARGA DE DADOS)
-- =========================================

USE projeto_db_eventos;

-- Inserção de dados será realizada neste arquivo
-- INSERT INTO ...
  -- Tabela: local
-- =========================================
CREATE TABLE local (
   id_local INT UNSIGNED AUTO_INCREMENT PRIMARY KEY,
   nome_local VARCHAR(120) NOT NULL,
   logradouro VARCHAR(150) NOT NULL,
   numero VARCHAR(9) NOT NULL,
   bairro VARCHAR(100) NOT NULL,
   cidade VARCHAR(100) NOT NULL,
   estado CHAR(2) NOT NULL,
   cep VARCHAR(8) NOT NULL,
   capacidade_maxima INT UNSIGNED NOT NULL,
   CHECK (capacidade_maxima > 0)
); 

INSERT INTO local 
(nome_local, logradouro, numero, bairro, cidade, estado, cep, capacidade_maxima)
VALUES
( 'Centro de Eventos Mogi', 'Avenida Cívica', '1000', 'Centro',  'Mogi das Cruzes', 'SP', '08710000', 500),
( 'Espaço Verde Festas', 'Rua das Palmeiras', '250','Jardim Primavera','Suzano',  'SP', '08675000', 200),
('Auditório Empresarial Alpha','Alameda dos Pinheiros', '150', 'Vila Oliveira','Mogi das Cruzes', 'SP','08790120', 120);

SELECT * FROM local;

SELECT nome_local, capacidade_maxima
FROM local;

DELETE FROM local
WHERE id_local = 3;

INSERT INTO local 
(nome_local, logradouro, numero, bairro, cidade, estado, cep, capacidade_maxima)
VALUES
('Arena Esportiva Municipal', 'Rua dos Atletas', '500', 'Jardim Esportivo', 'Mogi das Cruzes', 'SP', '08750000', 800);
