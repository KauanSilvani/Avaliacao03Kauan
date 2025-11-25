-- phpMyAdmin SQL Dump
-- version 5.2.1
-- https://www.phpmyadmin.net/
--
-- Host: 127.0.0.1
-- Tempo de geração: 25/11/2025 às 03:26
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
-- Banco de dados: `avaliacao3`
--

-- --------------------------------------------------------

--
-- Estrutura para tabela `depoimentos`
--

CREATE TABLE `depoimentos` (
  `id` int(11) NOT NULL,
  `nome_cliente` varchar(150) NOT NULL,
  `data_depoimento` date NOT NULL DEFAULT current_timestamp(),
  `texto` text NOT NULL
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_general_ci;

--
-- Despejando dados para a tabela `depoimentos`
--

INSERT INTO `depoimentos` (`id`, `nome_cliente`, `data_depoimento`, `texto`) VALUES
(1, 'fulana da silva', '2025-11-22', 'otimo atendimento'),
(2, 'teste de dados', '2025-11-22', 'o o \r\n - '),
(3, 'joao', '2025-11-22', 'teste'),
(4, 'maria', '2025-11-22', 'muito bom'),
(5, 'carlos', '2025-11-23', 'teste22'),
(6, 'carlos', '2025-11-23', 'otimo'),
(7, '55555555', '2025-11-24', 'teste');

-- --------------------------------------------------------

--
-- Estrutura para tabela `posts`
--

CREATE TABLE `posts` (
  `id` int(11) NOT NULL,
  `titulo` varchar(255) NOT NULL,
  `conteudo_resumo` text NOT NULL,
  `link_completo` varchar(255) DEFAULT NULL,
  `imagem_url` varchar(255) DEFAULT NULL,
  `autor` varchar(100) DEFAULT NULL,
  `data_publicacao` date NOT NULL
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_general_ci;

--
-- Despejando dados para a tabela `posts`
--

INSERT INTO `posts` (`id`, `titulo`, `conteudo_resumo`, `link_completo`, `imagem_url`, `autor`, `data_publicacao`) VALUES
(5, 'Massagem', 'Massagem (do francês massage) também conhecida como massoterapia, é uma prática que consiste na aplicação da força ou vibração sobre os tecidos moles, a fim de estimular a circulação sanguínea, a mobilidade, a elasticidade ou alívio de determinadas dores corporais[1] ou traumas físicosa.', 'https://pt.wikipedia.org/wiki/Massagem', 'https://www.google.com/imgres?q=massagem&imgurl=https%3A%2F%2Fwww.gioesteticaavancada.com.br%2Fwp-content%2Fuploads%2F2019%2F10%2F308515-massagem-corporal-relaxante-x-razoes-para-nao-deixar-de-fazer.jpg&imgrefurl=https%3A%2F%2Fwww.gioesteticaavancada.com.', 'wikipedia', '2025-11-24'),
(6, 'unoteste', 'testettttteee', 'https://unoesc.mrooms.net/mod/folder/view.php?id=1311725', '', '', '2025-11-24');

--
-- Índices para tabelas despejadas
--

--
-- Índices de tabela `depoimentos`
--
ALTER TABLE `depoimentos`
  ADD PRIMARY KEY (`id`);

--
-- Índices de tabela `posts`
--
ALTER TABLE `posts`
  ADD PRIMARY KEY (`id`);

--
-- AUTO_INCREMENT para tabelas despejadas
--

--
-- AUTO_INCREMENT de tabela `depoimentos`
--
ALTER TABLE `depoimentos`
  MODIFY `id` int(11) NOT NULL AUTO_INCREMENT, AUTO_INCREMENT=8;

--
-- AUTO_INCREMENT de tabela `posts`
--
ALTER TABLE `posts`
  MODIFY `id` int(11) NOT NULL AUTO_INCREMENT, AUTO_INCREMENT=7;
COMMIT;

/*!40101 SET CHARACTER_SET_CLIENT=@OLD_CHARACTER_SET_CLIENT */;
/*!40101 SET CHARACTER_SET_RESULTS=@OLD_CHARACTER_SET_RESULTS */;
/*!40101 SET COLLATION_CONNECTION=@OLD_COLLATION_CONNECTION */;
