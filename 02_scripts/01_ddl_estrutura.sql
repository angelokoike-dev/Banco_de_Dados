-- =========================================
-- PROJETO: BANCO DE DADOS DE EVENTOS
-- SCRIPT: 01 - DDL (ESTRUTURA)
-- =========================================

-- Criação do banco de dados

DROP DATABASE IF EXISTS Gestao_Eventos;

CREATE DATABASE Gestao_Eventos;
USE Gestao_Eventos;

-- =========================================
-- Tabela: organizador
-- Pessoa Física ou Jurídica
-- =========================================
CREATE TABLE organizador (
   id_organizador INT UNSIGNED AUTO_INCREMENT PRIMARY KEY,
   tipo_pessoa ENUM('PF', 'PJ') NOT NULL,
   nome_razao_social VARCHAR(150) NOT NULL,
   documento VARCHAR(18) NOT NULL,
   email VARCHAR(100) NOT NULL,
   telefone VARCHAR(20) NULL,
   data_cadastro DATETIME NOT NULL DEFAULT CURRENT_TIMESTAMP,
   UNIQUE (documento),
   UNIQUE (email)
   );
