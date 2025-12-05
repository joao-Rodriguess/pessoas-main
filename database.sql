-- Database: pessoa
CREATE DATABASE IF NOT EXISTS `pessoa` DEFAULT CHARACTER SET utf8mb4 COLLATE utf8mb4_general_ci;
USE `pessoa`;

-- Table: pessoa_documento
CREATE TABLE IF NOT EXISTS `pessoa_documento` (
  `idpessoa_documento` INT NOT NULL AUTO_INCREMENT,
  `cpf` VARCHAR(14) DEFAULT NULL,
  `rg` VARCHAR(20) DEFAULT NULL,
  PRIMARY KEY (`idpessoa_documento`)
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4;

-- Table: pessoa_situacao
CREATE TABLE IF NOT EXISTS `pessoa_situacao` (
  `idpessoa_situacao` INT NOT NULL AUTO_INCREMENT,
  `pessoa_situacao_desc` VARCHAR(45) NOT NULL,
  PRIMARY KEY (`idpessoa_situacao`)
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4;

-- Dumping data for table `pessoa_situacao`
INSERT INTO `pessoa_situacao` (`idpessoa_situacao`, `pessoa_situacao_desc`) VALUES
(1, 'Ativo'),
(2, 'Inativo'),
(3, 'Pendente');

-- Table: tab_tipo_pessoa
CREATE TABLE IF NOT EXISTS `tab_tipo_pessoa` (
  `idtab_tipo_pessoa` INT NOT NULL AUTO_INCREMENT,
  `descricao` VARCHAR(45) NOT NULL,
  PRIMARY KEY (`idtab_tipo_pessoa`)
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4;

-- Dumping data for table `tab_tipo_pessoa`
INSERT INTO `tab_tipo_pessoa` (`idtab_tipo_pessoa`, `descricao`) VALUES
(1, 'Física'),
(2, 'Jurídica');

-- Table: pessoa_tipo_endereco
CREATE TABLE IF NOT EXISTS `pessoa_tipo_endereco` (
  `idpessoa_tipo_endereco` INT NOT NULL AUTO_INCREMENT,
  `descricao` VARCHAR(45) NOT NULL,
  PRIMARY KEY (`idpessoa_tipo_endereco`)
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4;

-- Dumping data for table `pessoa_tipo_endereco`
INSERT INTO `pessoa_tipo_endereco` (`idpessoa_tipo_endereco`, `descricao`) VALUES
(1, 'Residencial'),
(2, 'Comercial'),
(3, 'Cobrança');

-- Table: table_pessoa
CREATE TABLE IF NOT EXISTS `table_pessoa` (
  `pessoa_id` INT NOT NULL AUTO_INCREMENT,
  `pessoa_nome` VARCHAR(255) NOT NULL,
  `pessoa_email` VARCHAR(255) NOT NULL,
  `pessoa_celular` VARCHAR(20) DEFAULT NULL,
  `pessoa_telefone` VARCHAR(20) DEFAULT NULL,
  `pessoa_data_cadastrada` DATETIME DEFAULT CURRENT_TIMESTAMP,
  `pessoa_situacao_idpessoa_situacao` INT NOT NULL,
  `tab_tipo_pessoa_idtab_tipo_pessoa` INT NOT NULL,
  `pessoa_documento_idpessoa_documento` INT NOT NULL,
  PRIMARY KEY (`pessoa_id`),
  KEY `fk_pessoa_situacao` (`pessoa_situacao_idpessoa_situacao`),
  KEY `fk_tipo_pessoa` (`tab_tipo_pessoa_idtab_tipo_pessoa`),
  KEY `fk_pessoa_documento` (`pessoa_documento_idpessoa_documento`),
  CONSTRAINT `fk_pessoa_documento` FOREIGN KEY (`pessoa_documento_idpessoa_documento`) REFERENCES `pessoa_documento` (`idpessoa_documento`) ON DELETE NO ACTION ON UPDATE NO ACTION,
  CONSTRAINT `fk_pessoa_situacao` FOREIGN KEY (`pessoa_situacao_idpessoa_situacao`) REFERENCES `pessoa_situacao` (`idpessoa_situacao`) ON DELETE NO ACTION ON UPDATE NO ACTION,
  CONSTRAINT `fk_tipo_pessoa` FOREIGN KEY (`tab_tipo_pessoa_idtab_tipo_pessoa`) REFERENCES `tab_tipo_pessoa` (`idtab_tipo_pessoa`) ON DELETE NO ACTION ON UPDATE NO ACTION
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4;

-- Table: pessoas_ederecos
CREATE TABLE IF NOT EXISTS `pessoas_ederecos` (
  `idpessoas_ederecos` INT NOT NULL AUTO_INCREMENT,
  `endereco` VARCHAR(255) DEFAULT NULL,
  `numero` VARCHAR(20) DEFAULT NULL,
  `bairro` VARCHAR(100) DEFAULT NULL,
  `cidade` VARCHAR(100) DEFAULT NULL,
  `cep` VARCHAR(10) DEFAULT NULL,
  `table_pessoa_pessoa_id` INT NOT NULL,
  `pessoa_tipo_endereco_idpessoa_tipo_endereco` INT NOT NULL,
  PRIMARY KEY (`idpessoas_ederecos`),
  KEY `fk_pessoa_endereco` (`table_pessoa_pessoa_id`),
  KEY `fk_tipo_endereco` (`pessoa_tipo_endereco_idpessoa_tipo_endereco`),
  CONSTRAINT `fk_pessoa_endereco` FOREIGN KEY (`table_pessoa_pessoa_id`) REFERENCES `table_pessoa` (`pessoa_id`) ON DELETE CASCADE ON UPDATE NO ACTION,
  CONSTRAINT `fk_tipo_endereco` FOREIGN KEY (`pessoa_tipo_endereco_idpessoa_tipo_endereco`) REFERENCES `pessoa_tipo_endereco` (`idpessoa_tipo_endereco`) ON DELETE NO ACTION ON UPDATE NO ACTION
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4;

-- Table: pessoas_conta_bancarias
CREATE TABLE IF NOT EXISTS `pessoas_conta_bancarias` (
  `idpessoas_conta_bancarias` INT NOT NULL AUTO_INCREMENT,
  `banco` VARCHAR(100) DEFAULT NULL,
  `agencia` VARCHAR(20) DEFAULT NULL,
  `gerente` VARCHAR(100) DEFAULT NULL,
  `table_pessoa_pessoa_id` INT NOT NULL,
  PRIMARY KEY (`idpessoas_conta_bancarias`),
  KEY `fk_pessoa_banco` (`table_pessoa_pessoa_id`),
  CONSTRAINT `fk_pessoa_banco` FOREIGN KEY (`table_pessoa_pessoa_id`) REFERENCES `table_pessoa` (`pessoa_id`) ON DELETE CASCADE ON UPDATE NO ACTION
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4;
