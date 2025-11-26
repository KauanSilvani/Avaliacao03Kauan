-- phpMyAdmin SQL Dump
-- version 5.2.1
-- https://www.phpmyadmin.net/
--
-- Host: 127.0.0.1
-- Tempo de geração: 26/11/2025 às 01:28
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
  `texto` text NOT NULL,
  `numero_curtidas` int(11) NOT NULL
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_general_ci;

--
-- Despejando dados para a tabela `depoimentos`
--

INSERT INTO `depoimentos` (`id`, `nome_cliente`, `data_depoimento`, `texto`, `numero_curtidas`) VALUES
(1, 'fulana da silva', '2025-11-22', 'otimo atendimento', 0),
(2, 'teste de dados', '2025-11-22', 'o o \r\n - ', 0),
(3, 'joao', '2025-11-22', 'teste', 0),
(4, 'maria', '2025-11-22', 'muito bom', 0),
(5, 'carlos', '2025-11-23', 'teste22', 4),
(8, 'joazinho', '2025-11-25', 'otimo atendimento', 1),
(9, 'julia', '2025-11-25', 'amei', 0),
(10, 'leonardo', '2025-11-25', 'adorei a massagem', 23),
(11, 'rafaeli ', '2025-11-25', 'otimo atendimento', 8);

-- --------------------------------------------------------

--
-- Estrutura para tabela `posts`
--

CREATE TABLE `posts` (
  `id` int(11) NOT NULL,
  `titulo` varchar(255) NOT NULL,
  `conteudo_resumo` text NOT NULL,
  `link_completo` varchar(255) DEFAULT NULL,
  `imagem_url` text DEFAULT NULL,
  `autor` varchar(100) DEFAULT NULL,
  `data_publicacao` date NOT NULL,
  `numero_curtidas` int(11) NOT NULL
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_general_ci;

--
-- Despejando dados para a tabela `posts`
--

INSERT INTO `posts` (`id`, `titulo`, `conteudo_resumo`, `link_completo`, `imagem_url`, `autor`, `data_publicacao`, `numero_curtidas`) VALUES
(5, 'Massagem', 'Massagem (do francês massage) também conhecida como massoterapia, é uma prática que consiste na aplicação da força ou vibração sobre os tecidos moles, a fim de estimular a circulação sanguínea, a mobilidade, a elasticidade ou alívio de determinadas dores corporais[1] ou traumas físicosa.', 'https://pt.wikipedia.org/wiki/Massagem', 'https://www.google.com/imgres?q=massagem&imgurl=https%3A%2F%2Fwww.gioesteticaavancada.com.br%2Fwp-content%2Fuploads%2F2019%2F10%2F308515-massagem-corporal-relaxante-x-razoes-para-nao-deixar-de-fazer.jpg&imgrefurl=https%3A%2F%2Fwww.gioesteticaavancada.com.', 'wikipedia', '2025-11-24', 0),
(6, 'unoteste', 'testettttteee', 'https://unoesc.mrooms.net/mod/folder/view.php?id=1311725', '', '', '2025-11-24', 0),
(8, 'teste', 'wdhwhid', '', '', '', '2025-11-26', 2),
(9, 'massagem massa', 'top da massagem', 'https://buddhaspa.com.br/produto/relaxante-buddha-spa/?srsltid=AfmBOorKrjyvo8OXbpgtGTAwfxFTdqWpHVGpTAHkSac3PKeVW-neI8dq', 'https://www.google.com/imgres?q=massagem&imgurl=https%3A%2F%2Ffasciaspa.com.br%2Fwp-content%2Fuploads%2F2022%2F05%2Fsku001-FasciaRelax.jpg&imgrefurl=https%3A%2F%2Ffasciaspa.com.br%2Fproduto%2Fmassagem-fascia-relax-50%2F&docid=zm4fyNuWHYYWtM&tbnid=GYCZ6ldc', 'buda', '2025-11-26', 1),
(10, 'teste massagem', 'teste', '', 'data:image/jpeg;base64,/9j/4AAQSkZJRgABAQAAAQABAAD/2wCEAAkGBwgHBgkIBwgKCgkLDRYPDQwMDRsUFRAWIB0iIiAdHx8kKDQsJCYxJx8fLT0tMTU3Ojo6Iys/RD84QzQ5OjcBCgoKDQwNGg8PGjclHyU3Nzc3Nzc3Nzc3Nzc3Nzc3Nzc3Nzc3Nzc3Nzc3Nzc3Nzc3Nzc3Nzc3Nzc3Nzc3Nzc3N//AABEIAJQBBgMBIgACEQEDEQH/', 'teste', '2025-11-26', 0),
(11, 'teste ', 'wydywd', 'https://pixabay.com/pt/images/search/massagem', '', '', '2025-11-26', 7),
(12, 'nova massagem', 'nova massagem', '', 'https://www.istockphoto.com/photo/woman-at-spa-for-massage-with-therapist-and-holistic-treatment-wellness-and-self-gm1470726101-501491512?utm_source=pixabay&utm_medium=affiliate&utm_campaign=sponsored_image&utm_content=srp_topbanner-popular_media&utm_term=massagem', '', '2025-11-26', 0),
(13, 'wjndjw', 'wjdjwd', '', 'https://clinicatactus.com.br/wp-content/uploads/2024/08/massoterapia-1.jpg', '', '2025-11-26', 0);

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
  MODIFY `id` int(11) NOT NULL AUTO_INCREMENT, AUTO_INCREMENT=12;

--
-- AUTO_INCREMENT de tabela `posts`
--
ALTER TABLE `posts`
  MODIFY `id` int(11) NOT NULL AUTO_INCREMENT, AUTO_INCREMENT=14;
COMMIT;

/*!40101 SET CHARACTER_SET_CLIENT=@OLD_CHARACTER_SET_CLIENT */;
/*!40101 SET CHARACTER_SET_RESULTS=@OLD_CHARACTER_SET_RESULTS */;
/*!40101 SET COLLATION_CONNECTION=@OLD_COLLATION_CONNECTION */;
