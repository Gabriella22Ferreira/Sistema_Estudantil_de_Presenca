-- phpMyAdmin SQL Dump
-- version 5.2.1
-- https://www.phpmyadmin.net/
--
-- Host: 127.0.0.1
-- Tempo de geração: 03/12/2026 às 15:09
-- Versão do servidor: 10.4.32-MariaDB
-- Versão do PHP: 8.2.12

SET SQL_MODE = "NO_AUTO_VALUE_ON_ZERO";
START TRANSACTION;
SET time_zone = "+00:00";


/*!40101 SET @OLD_CHARACTER_SET_CLIENT=@@CHARACTER_SET_CLIENT */;
/*!40101 SET @OLD_CHARACTER_SET_RESULTS=@@CHARACTER_SET_RESULTS */;
/*!40101 SET @OLD_COLLATION_CONNECTION=@@COLLATION_CONNECTION */;
/*!40101 SET NAMES utf8mb4 */;

--
-- Banco de dados: `escola`
--
CREATE DATABASE escola;
USE escola;

-- --------------------------------------------------------


--
-- Estrutura para tabela `aluno`
--

CREATE TABLE `aluno` (
  `id_aluno` int(11) NOT NULL,
  `nome_aluno` varchar(100) NOT NULL,
  `cpf_aluno` varchar(16) NOT NULL,
  `email_aluno` varchar(100) NOT NULL,
  `telefone_aluno` varchar(16) NOT NULL,
  `sexo_aluno` varchar(1) NOT NULL,
  `data_cadastro_aluno` date NOT NULL,
  `data_nascimento_aluno` date NOT NULL,
  `endereco_aluno` varchar(200) NOT NULL,
  `num_matricula` varchar(11) NOT NULL,
  `status` tinyint(1) NOT NULL DEFAULT 1
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_general_ci;

--
-- Despejando dados para a tabela `aluno`
--

INSERT INTO `aluno` (`id_aluno`, `nome_aluno`, `cpf_aluno`, `email_aluno`, `telefone_aluno`, `sexo_aluno`, `data_cadastro_aluno`, `data_nascimento_aluno`, `endereco_aluno`, `num_matricula`, `status`) VALUES
(12, 'Miguel Coutinho', '49150732897', 'miguelcoutotcc@gmail.com', '(11) 95427-9324', 'M', '1212-12-12', '1212-12-12', 'João Ribeiro de Brito, 136', '11251505360', 1),
(13, 'Miguel Coutinho', '12312312311', 'miguelcoutotcc@gmail.com', '(11) 95427-9324', 'M', '1212-12-12', '1212-12-12', 'João Ribeiro de Brito, 136', '12312312312', 1);

-- --------------------------------------------------------

--
-- Estrutura para tabela `cursos`
--

CREATE TABLE `cursos` (
  `id` int(11) NOT NULL,
  `nome` varchar(100) NOT NULL,
  `carga_horaria` int(11) NOT NULL,
  `data_inicio` date NOT NULL,
  `data_termino` date NOT NULL,
  `nivel_curso` varchar(50) NOT NULL,
  `descricao` text DEFAULT NULL,
  `status` varchar(30) NOT NULL,
  `valor_mensalidade` decimal(10,2) NOT NULL,
  `area_conhecimento` varchar(100) NOT NULL
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_general_ci;

--
-- Despejando dados para a tabela `cursos`
--

INSERT INTO `cursos` (`id`, `nome`, `carga_horaria`, `data_inicio`, `data_termino`, `nivel_curso`, `descricao`, `status`, `valor_mensalidade`, `data_cadastro`, `area_conhecimento`) VALUES
(1, 'Informática', 111, '1111-11-11', '1111-11-11', 'Profissionalizante', '11', 'ativo', 111.00, '2026-12-03 00:00:00', 'Informática');

-- --------------------------------------------------------

--
-- Estrutura para tabela `professor`
--

CREATE TABLE `professor` (
  `id` int(11) NOT NULL,
  `nome` varchar(100) NOT NULL,
  `cpf` varchar(16) NOT NULL,
  `email_Institucional` varchar(50) NOT NULL,
  `telefone` varchar(16) NOT NULL,
  `sexo` varchar(1) NOT NULL,
  `data_Cadastro` datetime NOT NULL,
  `data_Nascimento` datetime NOT NULL,
  `endereco` varchar(20) NOT NULL,
  `especialidade` varchar(100) NOT NULL,
  `formacao` varchar(100) NOT NULL
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_general_ci;

--
-- Índices para tabelas despejadas
--

--
-- Índices de tabela `aluno`
--
ALTER TABLE `aluno`
  ADD PRIMARY KEY (`id_aluno`),
  ADD UNIQUE KEY `cpf_aluno` (`cpf_aluno`),
  ADD UNIQUE KEY `num_matricula` (`num_matricula`);

--
-- Índices de tabela `cursos`
--
ALTER TABLE `cursos`
  ADD PRIMARY KEY (`id`);

--
-- Índices de tabela `professor`
--
ALTER TABLE `professor`
  ADD PRIMARY KEY (`id`);

--
-- AUTO_INCREMENT para tabelas despejadas
--

--
-- AUTO_INCREMENT de tabela `aluno`
--
ALTER TABLE `aluno`
  MODIFY `id_aluno` int(11) NOT NULL AUTO_INCREMENT, AUTO_INCREMENT=14;

--
-- AUTO_INCREMENT de tabela `cursos`
--
ALTER TABLE `cursos`
  MODIFY `id` int(11) NOT NULL AUTO_INCREMENT, AUTO_INCREMENT=2;

--
-- AUTO_INCREMENT de tabela `professor`
--
ALTER TABLE `professor`
  MODIFY `id` int(11) NOT NULL AUTO_INCREMENT;
COMMIT;


--
-- Estrutura para tabela `controle_faltas`
--


CREATE TABLE `controle_faltas` (
    `id_falta` INT(11) NOT NULL AUTO_INCREMENT,
    `id_aluno` INT(11) NOT NULL,
    `id_curso` INT(11) NOT NULL,
    `id_professor` INT(11) NOT NULL,
    `data_falta` DATE NOT NULL,
    `horario` TIME NOT NULL,
    `motivo_falta` VARCHAR(200) DEFAULT NULL,
    `justificada` TINYINT(1) NOT NULL DEFAULT 0,
    `observacao` TEXT DEFAULT NULL,
    `data_registro` DATETIME NOT NULL DEFAULT CURRENT_TIMESTAMP,

    PRIMARY KEY (`id_falta`),

    FOREIGN KEY (`id_aluno`) REFERENCES `aluno` (`id_aluno`),
    FOREIGN KEY (`id_curso`) REFERENCES `cursos` (`id`),
    FOREIGN KEY (`id_professor`) REFERENCES `professor` (`id`)

) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_general_ci;


/*!40101 SET CHARACTER_SET_CLIENT=@OLD_CHARACTER_SET_CLIENT */;
/*!40101 SET CHARACTER_SET_RESULTS=@OLD_CHARACTER_SET_RESULTS */;
/*!40101 SET COLLATION_CONNECTION=@OLD_COLLATION_CONNECTION */;
