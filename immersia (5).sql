-- phpMyAdmin SQL Dump
-- version 5.2.1
-- https://www.phpmyadmin.net/
--
-- Host: 127.0.0.1
-- Tempo de geração: 03/12/2025 às 01:42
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
-- Banco de dados: `immersia`
--
CREATE DATABASE IF NOT EXISTS `immersia` DEFAULT CHARACTER SET utf8mb4 COLLATE utf8mb4_general_ci;
USE `immersia`;

-- --------------------------------------------------------

--
-- Estrutura para tabela `contatos`
--

CREATE TABLE `contatos` (
  `id` int(11) NOT NULL,
  `nome` varchar(255) NOT NULL,
  `email` varchar(255) NOT NULL,
  `assunto` varchar(500) NOT NULL,
  `descricao` text NOT NULL,
  `data_envio` timestamp NOT NULL DEFAULT current_timestamp(),
  `status` enum('pendente','respondido','em_andamento') DEFAULT 'pendente'
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_general_ci;

--
-- Despejando dados para a tabela `contatos`
--

INSERT INTO `contatos` (`id`, `nome`, `email`, `assunto`, `descricao`, `data_envio`, `status`) VALUES
(1, 'gabriela', 'gabriela@gmail.com', 'quero ajuda no site', 'nn sei como fazer', '2025-11-27 11:51:45', 'pendente'),
(2, 'Maria ', 'maria@gmail.com', 'falta de padronização', 'tem lugar que tem linha e tem lugar q nao', '2025-11-27 18:15:40', 'pendente');

-- --------------------------------------------------------

--
-- Estrutura para tabela `cupons`
--

CREATE TABLE `cupons` (
  `id` int(11) NOT NULL,
  `codigo` varchar(50) NOT NULL,
  `descricao` text NOT NULL,
  `desconto_percentual` decimal(5,2) DEFAULT 0.00,
  `desconto_valor` decimal(10,2) DEFAULT 0.00,
  `parceiro` varchar(100) DEFAULT NULL,
  `imagem` varchar(255) DEFAULT NULL,
  `ativo` tinyint(1) DEFAULT 1,
  `data_validade` date DEFAULT NULL,
  `created_at` timestamp NOT NULL DEFAULT current_timestamp()
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_general_ci;

--
-- Despejando dados para a tabela `cupons`
--

INSERT INTO `cupons` (`id`, `codigo`, `descricao`, `desconto_percentual`, `desconto_valor`, `parceiro`, `imagem`, `ativo`, `data_validade`, `created_at`) VALUES
(1, 'CLIENTE10', 'Com 10 viagens reservadas, ganhe 10% de desconto na Centauro', 10.00, 0.00, 'Centauro', 'centauro1.png', 1, NULL, '2025-11-27 19:43:24'),
(2, 'NORDESTE80', 'Na 3ª viagem pelo Nordeste, receba um voucher de R$80 para gastar na Decathlon', 0.00, 80.00, 'Decathlon', 'deca.png', 1, NULL, '2025-11-27 19:43:24'),
(3, 'AMIGO20', 'Indique 2 amigos que reservem pacotes e receba 20% em desconto na Netshoes', 20.00, 0.00, 'Netshoes', 'net.png', 1, NULL, '2025-11-27 19:43:24'),
(4, 'CULTURA_FRETE', 'Ao reservar o pacote \"Cultura e Tradição no Sertão\" ganhe frete grátis na Track&Field', 0.00, 0.00, 'Track & Field', 'track.png', 1, NULL, '2025-11-27 19:43:24'),
(5, 'SUL50', 'Na 3ª viagem pelo Sul, receba um voucher de R$50 para gastar na Netshoes', 0.00, 50.00, 'Netshoes', 'net.png', 1, NULL, '2025-11-27 19:43:24');

-- --------------------------------------------------------

--
-- Estrutura para tabela `cupons_usados`
--

CREATE TABLE `cupons_usados` (
  `id` int(11) NOT NULL,
  `usuario_id` int(11) NOT NULL,
  `cupom_id` int(11) NOT NULL,
  `pedido_id` int(11) DEFAULT NULL,
  `data_uso` timestamp NOT NULL DEFAULT current_timestamp()
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_general_ci;

-- --------------------------------------------------------

--
-- Estrutura para tabela `favoritos`
--

CREATE TABLE `favoritos` (
  `id` int(11) NOT NULL,
  `usuario_id` int(11) NOT NULL,
  `experiencia_id` int(11) NOT NULL,
  `data_adicao` timestamp NOT NULL DEFAULT current_timestamp()
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_general_ci;

-- --------------------------------------------------------

--
-- Estrutura para tabela `itens_pedido`
--

CREATE TABLE `itens_pedido` (
  `id` int(11) NOT NULL,
  `pedido_id` int(11) NOT NULL,
  `produto_id` int(11) NOT NULL,
  `quantidade` int(11) NOT NULL,
  `preco_unitario` decimal(10,2) NOT NULL
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_general_ci;

--
-- Despejando dados para a tabela `itens_pedido`
--

INSERT INTO `itens_pedido` (`id`, `pedido_id`, `produto_id`, `quantidade`, `preco_unitario`) VALUES
(1, 2, 11, 1, 3200.00),
(2, 3, 11, 1, 3200.00),
(3, 4, 11, 1, 3200.00),
(4, 5, 11, 1, 3200.00),
(5, 6, 11, 1, 3200.00),
(6, 7, 11, 1, 3200.00),
(7, 8, 1, 1, 900.00),
(8, 9, 1, 1, 900.00),
(9, 10, 1, 1, 900.00),
(10, 11, 1, 1, 900.00),
(11, 12, 1, 1, 900.00),
(12, 13, 1, 1, 900.00),
(13, 14, 1, 1, 900.00),
(14, 15, 1, 1, 900.00),
(15, 16, 1, 1, 900.00),
(16, 17, 1, 1, 900.00),
(17, 18, 1, 1, 900.00),
(18, 19, 1, 1, 900.00),
(19, 20, 1, 1, 900.00),
(20, 21, 1, 1, 900.00),
(21, 22, 1, 1, 900.00),
(22, 23, 1, 1, 900.00),
(23, 24, 1, 1, 900.00),
(24, 25, 1, 1, 900.00),
(25, 26, 1, 1, 900.00),
(26, 27, 1, 1, 900.00),
(27, 28, 1, 1, 900.00),
(28, 29, 1, 1, 900.00);

-- --------------------------------------------------------

--
-- Estrutura para tabela `pedidos`
--

CREATE TABLE `pedidos` (
  `id` int(11) NOT NULL,
  `usuario_id` int(11) NOT NULL,
  `data_pedido` timestamp NOT NULL DEFAULT current_timestamp(),
  `valor_total` decimal(10,2) NOT NULL,
  `status_pedido` varchar(50) NOT NULL DEFAULT 'Pendente',
  `valor_desconto` decimal(10,2) DEFAULT 0.00
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_general_ci;

--
-- Despejando dados para a tabela `pedidos`
--

INSERT INTO `pedidos` (`id`, `usuario_id`, `data_pedido`, `valor_total`, `status_pedido`, `valor_desconto`) VALUES
(2, 13, '2025-11-24 19:57:59', 3200.00, 'Processando Pagamento', 0.00),
(3, 13, '2025-11-24 20:02:29', 3200.00, 'Processando Pagamento', 0.00),
(4, 13, '2025-11-24 20:08:13', 3200.00, 'Processando Pagamento', 0.00),
(5, 13, '2025-11-24 20:09:56', 3200.00, 'Processando Pagamento', 0.00),
(6, 14, '2025-11-25 11:03:45', 3200.00, 'Processando Pagamento', 0.00),
(7, 15, '2025-11-25 11:07:29', 3200.00, 'Processando Pagamento', 0.00),
(8, 15, '2025-11-27 11:31:51', 900.00, 'Processando Pagamento', 0.00),
(9, 18, '2025-11-29 15:23:44', 900.00, 'Processando Pagamento', 0.00),
(10, 18, '2025-11-29 15:25:01', 900.00, 'Processando Pagamento', 0.00),
(11, 18, '2025-11-29 15:40:06', 900.00, 'Processando Pagamento', 0.00),
(12, 18, '2025-11-29 15:41:08', 900.00, 'Processando Pagamento', 0.00),
(13, 18, '2025-11-29 15:45:56', 810.00, 'Processando Pagamento', 90.00),
(14, 18, '2025-11-29 15:47:10', 900.00, 'Processando Pagamento', 0.00),
(15, 18, '2025-11-29 15:47:54', 900.00, 'Processando Pagamento', 0.00),
(16, 18, '2025-11-29 15:49:25', 900.00, 'Processando Pagamento', 0.00),
(17, 18, '2025-11-29 15:50:20', 900.00, 'Processando Pagamento', 0.00),
(18, 18, '2025-11-29 15:54:00', 820.00, 'Confirmado', 0.00),
(19, 18, '2025-11-29 15:56:50', 820.00, 'Confirmado', 0.00),
(20, 18, '2025-11-29 15:57:59', 900.00, 'Confirmado', 0.00),
(21, 18, '2025-11-29 16:02:23', 900.00, 'Confirmado', 0.00),
(22, 18, '2025-11-29 16:04:41', 820.00, 'Confirmado', 0.00),
(23, 18, '2025-11-29 16:06:02', 900.00, 'Confirmado', 0.00),
(24, 18, '2025-11-29 16:07:00', 820.00, 'Confirmado', 0.00),
(25, 18, '2025-11-29 16:07:54', 900.00, 'Confirmado', 0.00),
(26, 16, '2025-11-29 16:11:37', 820.00, 'Confirmado', 0.00),
(27, 16, '2025-12-02 14:17:39', 900.00, 'Confirmado', 0.00),
(28, 16, '2025-12-02 14:19:01', 900.00, 'Confirmado', 0.00),
(29, 16, '2025-12-02 16:49:16', 900.00, 'Confirmado', 0.00);

-- --------------------------------------------------------

--
-- Estrutura para tabela `produtos`
--

CREATE TABLE `produtos` (
  `id` int(11) NOT NULL,
  `nome` varchar(255) NOT NULL,
  `descricao` text NOT NULL,
  `preco` decimal(10,2) NOT NULL,
  `imagem` varchar(255) DEFAULT NULL,
  `quantidade_estoque` int(11) DEFAULT 0,
  `status` enum('disponivel','descontinuado') DEFAULT 'disponivel',
  `anfitriao_id` int(11) NOT NULL,
  `data_criacao` timestamp NOT NULL DEFAULT current_timestamp(),
  `data_atualizacao` timestamp NOT NULL DEFAULT current_timestamp() ON UPDATE current_timestamp(),
  `categoria` enum('experiencia','hospedagem','pacote') NOT NULL
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_general_ci;

--
-- Despejando dados para a tabela `produtos`
--

INSERT INTO `produtos` (`id`, `nome`, `descricao`, `preco`, `imagem`, `quantidade_estoque`, `status`, `anfitriao_id`, `data_criacao`, `data_atualizacao`, `categoria`) VALUES
(1, 'Passeio de Balão - Campos do Jordão', 'Passeio de Balão com duração de 1h, horário às 11:30. Viva a experiência única de sobrevoar Campos do Jordão', 900.00, 'https://encrypted-tbn1.gstatic.com/images?q=tbn:ANd9GcQJHhkJmSR0TPHHauycTiP1CG4cT2CfkEWMDO4j3GNCSR3aybml', 25, 'disponivel', 15, '2025-11-13 22:46:31', '2025-11-29 22:42:18', 'experiencia'),
(2, 'Experiência Gastronômica Restaurante - São Paulo', 'Experiência Gastronômica em restaurante premium de São Paulo com duração de 2h a 3h', 500.00, 'imagens/experiencias/gastronomia_sp.jpg', 15, '', 0, '2025-11-13 22:46:31', '2025-11-13 22:46:31', 'experiencia'),
(3, 'Mergulho com Arraias em Fernando de Noronha', 'Mergulho inesquecível com arraias em Fernando de Noronha com duração de 2h', 450.00, 'imagens/experiencias/mergulho_noronha.jpg', 10, '', 0, '2025-11-13 22:46:31', '2025-11-13 22:46:31', 'experiencia'),
(4, 'Caminhada e Yoga na Serra - Serra do Cipó', 'Caminhada e sessão de yoga na bela Serra do Cipó com duração de 4h', 250.00, 'imagens/experiencias/yoga_serra_cipo.jpg', 25, '', 0, '2025-11-13 22:46:31', '2025-11-13 22:46:31', 'experiencia'),
(5, 'Visita a Fazenda de Café - Monte Verde', 'Visita guiada a uma autêntica fazenda de café no Sul de Minas em Monte Verde com duração de 3h', 200.00, 'imagens/experiencias/fazenda_cafe_mg.jpg', 30, '', 0, '2025-11-13 22:46:31', '2025-11-13 22:46:31', 'experiencia'),
(6, 'Refúgio da Serra - Campos do Jordão', 'Encantadora hospedagem em Campos do Jordão, SP. Preço por noite.', 520.00, 'https://cf.bstatic.com/xdata/images/hotel/max1024x768/346811761.jpg?k=667dd138418920f1831db67e6882489c66884977d70ccd7793d3ca7fb51d61df&o=', 8, '', 0, '2025-11-13 22:46:47', '2025-11-27 11:17:39', 'experiencia'),
(7, 'Passeio de Trem para as Montanhas do Rio de Janeiro', 'Passeio de Trem para as Montanhas do Rio de Janeiro - Petrópolis (RJ) - Duração: 4h', 150.00, 'imagens/experiencias/trem_petropolis.jpg', 20, '', 0, '2025-11-25 20:14:12', '2025-11-25 20:14:12', 'experiencia'),
(8, 'Safari Fotográfico em Pantanal', 'Safari Fotográfico em Pantanal - Cuiabá (MT) - Duração: 6h', 600.00, 'imagens/experiencias/safari_pantanal.jpg', 15, '', 0, '2025-11-25 20:14:12', '2025-11-25 20:14:12', 'experiencia'),
(9, 'Tour Catedral Metropolitana Nossa Senhora de Aparecida', 'Tour Catedral Metropolitana Nossa Senhora de Aparecida - Brasília - Duração: 2h', 150.00, 'imagens/experiencias/catedral_brasilia.jpg', 25, '', 0, '2025-11-25 20:14:12', '2025-11-25 20:14:12', 'experiencia'),
(10, 'Oficina de Cerâmica no Vale do Jequitinhonha', 'Oficina de Cerâmica no Vale do Jequitinhonha - Joviania (MG) - Duração: 3h', 250.00, 'imagens/experiencias/ceramica_jequitinhonha.jpg', 18, '', 0, '2025-11-25 20:14:12', '2025-11-25 20:14:12', 'experiencia'),
(11, 'Pular de Bungee Jump - Bento Gonçalves (RS)', 'Pular de Bungee Jump - Bento Gonçalves (RS) - Duração: 10-15min', 169.00, 'imagens/experiencias/bungee_jump_rs.jpg', 12, '', 0, '2025-11-13 22:47:16', '2025-11-25 20:17:38', 'experiencia'),
(12, 'Aventura de Rafting no Rio Itajaí-Açu - Blumenau (SC)', 'Aventura de Rafting no Rio Itajaí-Açu - Blumenau (SC) - Duração: 3h', 200.00, 'imagens/experiencias/rafting_blumenau.jpg', 16, '', 0, '2025-11-25 20:18:21', '2025-11-25 20:18:21', 'experiencia'),
(13, 'Passeio de Caiaque ao Pôr do Sol - Florianópolis (SC)', 'Passeio de Caiaque ao Pôr do Sol - Florianópolis (SC) - Duração: 2h', 180.00, 'imagens/experiencias/caiaque_florianopolis.jpg', 20, '', 0, '2025-11-25 20:18:21', '2025-11-25 20:18:21', 'experiencia'),
(14, 'Trilha e Cachoeira na Mata Atlântica - Ubatuba (SP)', 'Trilha e Cachoeira na Mata Atlântica - Ubatuba (SP) - Duração: 4h', 350.00, 'imagens/experiencias/trilha_ubatuba.jpg', 14, '', 0, '2025-11-25 20:18:21', '2025-11-25 20:18:21', 'experiencia'),
(15, 'Aula de Surf para Iniciantes - Praia de Pipa (RN)', 'Aula de Surf para Iniciantes - Praia de Pipa (RN) - Duração: 3h', 280.00, 'imagens/experiencias/surf_pipa.jpg', 18, '', 0, '2025-11-25 20:18:21', '2025-11-25 20:18:21', 'experiencia'),
(16, 'Refúgio da Serra - Campos do Jordão, SP', 'Encantadora hospedagem em Campos do Jordão, SP. Preço por noite.', 620.00, 'imagens/hospedagens/refugio_serra.jpg', 8, '', 0, '2025-11-25 20:19:34', '2025-11-29 01:06:53', 'hospedagem'),
(17, 'Studio Moderno - São Paulo, SP', 'Studio moderno e bem localizado em São Paulo, SP. Preço por noite.', 290.00, 'imagens/hospedagens/studio_sp.jpg', 12, '', 0, '2025-11-25 20:19:34', '2025-11-29 01:06:53', 'hospedagem'),
(18, 'Casa de Praia - Búzios, RJ', 'Confortável casa de praia em Búzios, RJ. Preço por noite.', 1100.00, 'imagens/hospedagens/casa_praia_buzios.jpg', 5, '', 0, '2025-11-25 20:19:34', '2025-11-29 01:06:53', 'hospedagem'),
(19, 'Cabana de Madeira - Gonçalves, MG', 'Aconchegante cabana de madeira em Gonçalves, MG. Preço por noite.', 480.00, 'imagens/hospedagens/cabana_goncalves.jpg', 6, '', 0, '2025-11-25 20:19:34', '2025-11-29 01:06:53', 'hospedagem'),
(20, 'Loft Industrial - Zona Portuária - Rio de Janeiro, RJ', 'Loft Industrial na Zona Portuária do Rio de Janeiro. Preço por noite.', 320.00, 'imagens/hospedagens/loft_rio.jpg', 10, '', 0, '2025-11-25 20:19:34', '2025-11-29 01:06:53', 'hospedagem'),
(21, 'Bangalô Lua Tropical - Maragogi, AL', 'Bangalô Lua Tropical - Maragogi, AL. Preço por noite.', 700.00, 'imagens/hospedagens/bangalo_maragogi.jpg', 7, '', 0, '2025-11-25 20:19:34', '2025-11-29 01:06:53', 'hospedagem'),
(22, 'Sítio Recanto da Paz - Serra Negra, SP', 'Sítio Recanto da Paz - Serra Negra, SP. Preço por noite.', 950.00, 'imagens/hospedagens/sitio_serra_negra.jpg', 4, '', 0, '2025-11-25 20:19:34', '2025-11-29 01:06:53', 'hospedagem'),
(23, 'Suíte Vista Mar - Ponta Negra - Natal, RN', 'Suíte Vista Mar Ponta Negra - Natal, RN. Preço por noite.', 370.00, 'imagens/hospedagens/suite_natal.jpg', 9, '', 0, '2025-11-25 20:19:34', '2025-11-29 01:06:53', 'hospedagem'),
(24, 'Casa de Campo - Capitólio, MG', 'Casa de campo - Capitólio, MG. Preço por noite.', 740.00, 'imagens/hospedagens/casa_campo_capitolio.jpg', 5, '', 0, '2025-11-25 20:19:34', '2025-11-29 01:06:53', 'hospedagem'),
(25, 'Pousada Sonhos - Paraty, RJ', 'Pousada Sonhos - Paraty, RJ. Preço por noite (quarto duplo).', 220.00, 'imagens/hospedagens/pousada_paraty.jpg', 15, '', 0, '2025-11-25 20:19:34', '2025-11-29 01:06:53', 'hospedagem'),
(26, 'Flat Mar & Sol - Porto de Galinhas, PE', 'Flat Mar & Sol - Porto de Galinhas, PE. Preço por noite.', 350.00, 'imagens/hospedagens/flat_porto_galinhas.jpg', 11, '', 0, '2025-11-25 20:20:38', '2025-11-29 01:06:53', 'hospedagem'),
(27, 'Chalé Ecológico - Alto Paraíso de Goiás, GO', 'Chalé ecológico - Alto Paraíso de Goiás, GO. Preço por noite.', 550.00, 'imagens/hospedagens/chale_alto_paraiso.jpg', 6, '', 0, '2025-11-25 20:20:38', '2025-11-29 01:06:53', 'hospedagem'),
(28, 'Flat Beira-Mar Tropical - João Pessoa, PB', 'Flat Beira-Mar Tropical - João Pessoa, PB. Preço por noite.', 280.00, 'imagens/hospedagens/flat_joao_pessoa.jpg', 14, '', 0, '2025-11-25 20:20:38', '2025-11-29 01:06:53', 'hospedagem'),
(29, 'Suíte Vista Mar - Arraial do Cabo, RJ', 'Suíte Vista Mar - Arraial do Cabo, RJ. Preço por noite.', 450.00, 'imagens/hospedagens/suite_arraial_cabo.jpg', 8, '', 0, '2025-11-25 20:20:38', '2025-11-29 01:06:53', 'hospedagem'),
(30, 'Residencial Praia Norte - São Luís, MA', 'Residencial Praia Norte - São Luís, MA. Preço por noite.', 320.00, 'imagens/hospedagens/residencial_sao_luis.jpg', 13, '', 0, '2025-11-25 20:20:38', '2025-11-29 01:06:53', 'hospedagem'),
(31, 'Pacote \"Cultura e Tradição no Sertão\" - Pernambuco', 'Pacote de 5 dias imersivo na cultura e tradições do sertão pernambucano. Inclui hospedagem, alimentação e experiências culturais.', 3200.00, 'https://farm9.staticflickr.com/8266/8665699427_16c427ccd5_z.jpg', 6, '', 0, '2025-11-25 20:22:06', '2025-11-29 01:06:53', 'pacote'),
(32, 'Pacote \"Amazon Experience\" - Amazonas', 'Pacote de 6 dias de experiência única na Amazônia. Inclui hospedagem em lodge, passeios de barco e trilhas na floresta.', 4800.00, 'imagens/pacotes/amazonas.jpg', 4, '', 0, '2025-11-25 20:22:06', '2025-11-29 01:06:53', 'pacote'),
(33, 'Pacote \"Encantos do Litoral Sul\" - Santa Catarina', 'Pacote de 5 dias explorando os encantos do litoral sul catarinense. Inclui praias, trilhas e gastronomia local.', 3700.00, 'imagens/pacotes/litoral_sc.jpg', 8, '', 0, '2025-11-25 20:22:06', '2025-11-29 01:06:53', 'pacote'),
(34, 'Pacote \"Raízes Gaúchas\" - Rio Grande do Sul', 'Pacote de 4 dias imersivo na cultura gaúcha com visitas a estâncias, degustação de churrasco e apresentações tradicionais.', 3900.00, 'imagens/pacotes/raizes_gauchas.jpg', 7, '', 0, '2025-11-25 20:22:06', '2025-11-29 01:06:53', 'pacote'),
(35, 'Pacote \"Caminho do Ouro e Cultura Colonial\" - Minas Gerais', 'Pacote de 4 dias explorando o caminho do ouro e a cultura colonial mineira. Inclui visitas a cidades históricas.', 3400.00, 'imagens/pacotes/caminho_ouro_mg.jpg', 5, '', 0, '2025-11-25 20:22:06', '2025-11-29 01:06:53', 'pacote'),
(36, 'Pacote \"Maré Manaus\" - Delta do Parnaíba, Piauí', 'Pacote de 5 dias explorando o Delta do Parnaíba. Inclui passeios de barco, observação de fauna e flora local.', 3600.00, 'imagens/pacotes/delta_parnaiba.jpg', 6, '', 0, '2025-11-25 20:22:06', '2025-11-29 01:06:53', 'pacote'),
(37, 'Pacote \"Chapada dos Encantos\" - Chapada Diamantina, Bahia', 'Pacote de 3 dias de aventura na Chapada Diamantina. Inclui trilhas, cachoeiras e mirantes deslumbrantes.', 4200.00, 'imagens/pacotes/chapada_diamantina.jpg', 8, '', 0, '2025-11-25 20:22:06', '2025-11-29 01:06:53', 'pacote'),
(38, 'Pacote \"Ilha dos Sabores\" - Ilha do Marajó, Pará', 'Pacote de 4 dias na Ilha do Marajó com foco na gastronomia paraense. Inclui degustações e experiências culturais.', 3800.00, 'imagens/pacotes/ilha_marajo.jpg', 5, '', 0, '2025-11-25 20:22:06', '2025-11-29 01:06:53', 'pacote'),
(39, 'Pacote \"Pantanal Selvagem\" - Mato Grosso do Sul', 'Pacote de 5 dias de safari no Pantanal. Inclui observação de animais, focagem noturna e passeios de barco.', 4600.00, 'imagens/pacotes/pantanal_ms.jpg', 4, '', 0, '2025-11-25 20:22:06', '2025-11-29 01:06:53', 'pacote'),
(40, 'Pacote \"Coração do Cerrado\" - Jalapão, Tocantins', 'Pacote de 5 dias de aventura no Jalapão. Inclui visitas a cachoeiras, dunas e fervedouros.', 4500.00, 'imagens/pacotes/jalapao_to.jpg', 6, '', 0, '2025-11-25 20:22:06', '2025-11-29 01:06:53', 'pacote'),
(41, 'Pacote \"Praias Secretas do Espírito Santo\" - Regência e região', 'Pacote de 6 dias explorando as praias secretas do Espírito Santo, incluindo Regência e região. Inclui hospedagem, passeios e gastronomia local.', 3800.00, 'imagens/pacotes/praias_espirito_santo.jpg', 7, '', 0, '2025-11-25 20:22:21', '2025-11-29 01:06:53', 'pacote'),
(42, 'Pacote \"Rios e Sabores do Xingu\" - Pará/Mato Grosso', 'Pacote de 5 dias explorando os rios e sabores da região do Xingu, na divisa entre Pará e Mato Grosso. Inclui experiências culturais e gastronômicas.', 4800.00, 'imagens/pacotes/xingu_para_mt.jpg', 4, '', 0, '2025-11-25 20:22:21', '2025-11-29 01:06:53', 'pacote'),
(43, 'Pacote \"Belezas do Jalapão\" - Tocantins', 'Pacote diário explorando as belezas do Jalapão no Tocantins. Inclui visitas a cachoeiras, dunas e fervedouros. Preço por dia.', 3900.00, 'imagens/pacotes/belezas_jalapao.jpg', 8, '', 0, '2025-11-25 20:22:21', '2025-11-29 01:06:53', 'pacote'),
(44, 'Pacote \"Rota das Emoções\" - Ceará, Piauí e Maranhão', 'Pacote diário pela Rota das Emoções, passando por Ceará, Piauí e Maranhão. Inclui Lençóis Maranhenses, Delta do Parnaíba e Jericoacoara. Preço por dia.', 4100.00, 'imagens/pacotes/rota_emocoes.jpg', 6, '', 0, '2025-11-25 20:22:21', '2025-11-29 01:06:53', 'pacote'),
(45, 'Pacote \"História e Sabor no Recôncavo\" - Bahia', 'Pacote diário explorando a história e sabores do Recôncavo Baiano. Inclui visitas a cidades históricas e experiências gastronômicas. Preço por dia.', 3600.00, 'imagens/pacotes/reconcavo_baiano.jpg', 9, '', 0, '2025-11-25 20:22:21', '2025-11-29 01:06:53', 'pacote');

-- --------------------------------------------------------

--
-- Estrutura para tabela `registro_clientes`
--

CREATE TABLE `registro_clientes` (
  `id` int(11) NOT NULL,
  `nome_completo` varchar(255) NOT NULL,
  `email` varchar(255) NOT NULL,
  `cpf` varchar(14) NOT NULL,
  `senha_hash` varchar(255) NOT NULL,
  `tipo_usuario` enum('cliente','anfitriao','admin','administrador') NOT NULL DEFAULT 'cliente',
  `data_criacao` timestamp NOT NULL DEFAULT current_timestamp(),
  `data_atualizacao` timestamp NOT NULL DEFAULT current_timestamp() ON UPDATE current_timestamp(),
  `status_conta` enum('ativo','inativo') DEFAULT 'ativo',
  `data_nascimento` date DEFAULT NULL,
  `foto_perfil` varchar(255) DEFAULT NULL
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_general_ci;

--
-- Despejando dados para a tabela `registro_clientes`
--

INSERT INTO `registro_clientes` (`id`, `nome_completo`, `email`, `cpf`, `senha_hash`, `tipo_usuario`, `data_criacao`, `data_atualizacao`, `status_conta`, `data_nascimento`, `foto_perfil`) VALUES
(11, '123', '321@gmail.com', '49097803861', '$2y$10$jdOYkQYsKJzhrl9HVCS6EOWzfZsdEBy2GZh9aJLbQeVt5TSGKGt.i', 'cliente', '2025-11-18 11:52:55', '2025-11-18 11:52:55', 'ativo', NULL, NULL),
(12, 'lopes', 'lucas@gmail.com', '22222222222', '$2y$10$i6AcJelRYakl.WLdtjWn9eUFMvCp2M5aME2im23Q7sZq2tvmnMX6C', 'anfitriao', '2025-11-18 11:53:32', '2025-11-18 11:53:32', 'ativo', NULL, NULL),
(13, 'Daniel Camelo Rodrigues', 'dcamelorodrigues@gmail.com', '49712875822', '$2y$10$7r776tIOTQAhQvtppLWfWedQpTY6CDpEW45NTuMhZj/CmL3Z4GasW', 'administrador', '2025-11-22 14:23:33', '2025-11-29 14:39:56', 'ativo', NULL, NULL),
(14, 'Maria', 'maria@gmail.com', '1234567', '$2y$10$EaYIwrKXxSj3riiARGMGdei9qkJX3AziX7KkHxHMLTYjDvVI0qrZW', 'administrador', '2025-11-25 10:48:15', '2025-11-29 14:39:56', 'ativo', NULL, NULL),
(15, 'susu', 'susu@gmail.com', '13212', '$2y$10$.iZo5RQrO2nOW88QO5j1bOVxTPRHAVXQ1GUZRoWTDEMB6C3fgZ35.', 'anfitriao', '2025-11-25 11:06:54', '2025-11-29 14:51:05', 'ativo', '0000-00-00', NULL),
(16, 'Admin Immersia', 'admin@immersia.com', '', '$2y$10$92IXUNpkjO0rOQ5byMi.Ye4oKoEa3Ro9llC/.og/at2.uheWG/igi', 'cliente', '2025-11-29 00:16:01', '2025-12-02 13:52:01', 'ativo', '2000-01-06', NULL),
(17, 'Anfitrião Immersia', 'anfitriao@immersia.com', '', '$2y$10$92IXUNpkjO0rOQ5byMi.Ye4oKoEa3Ro9llC/.og/at2.uheWG/igi', 'anfitriao', '2025-11-29 00:16:01', '2025-11-29 00:16:01', 'ativo', NULL, NULL),
(18, 'Cliente Immersia', 'cliente@immersia.com', '', '$2y$10$92IXUNpkjO0rOQ5byMi.Ye4oKoEa3Ro9llC/.og/at2.uheWG/igi', 'cliente', '2025-11-29 00:16:01', '2025-11-29 00:16:01', 'ativo', NULL, NULL),
(21, 'Admin1', 'daniel@gmail.com', '12345678', '$2y$10$nXbvaIbpaR6SHqCdP1M99eTHY3UaV5BPd7Xrv56qu/zDSAD5fG0E6', 'cliente', '2025-12-02 16:46:32', '2025-12-02 16:46:32', 'ativo', NULL, NULL);

--
-- Índices para tabelas despejadas
--

--
-- Índices de tabela `contatos`
--
ALTER TABLE `contatos`
  ADD PRIMARY KEY (`id`);

--
-- Índices de tabela `cupons`
--
ALTER TABLE `cupons`
  ADD PRIMARY KEY (`id`),
  ADD UNIQUE KEY `codigo` (`codigo`);

--
-- Índices de tabela `cupons_usados`
--
ALTER TABLE `cupons_usados`
  ADD PRIMARY KEY (`id`),
  ADD KEY `usuario_id` (`usuario_id`),
  ADD KEY `cupom_id` (`cupom_id`);

--
-- Índices de tabela `favoritos`
--
ALTER TABLE `favoritos`
  ADD PRIMARY KEY (`id`),
  ADD KEY `usuario_id` (`usuario_id`);

--
-- Índices de tabela `itens_pedido`
--
ALTER TABLE `itens_pedido`
  ADD PRIMARY KEY (`id`),
  ADD KEY `fk_pedido_id` (`pedido_id`),
  ADD KEY `fk_produto_id` (`produto_id`);

--
-- Índices de tabela `pedidos`
--
ALTER TABLE `pedidos`
  ADD PRIMARY KEY (`id`),
  ADD KEY `fk_usuario_id` (`usuario_id`);

--
-- Índices de tabela `produtos`
--
ALTER TABLE `produtos`
  ADD PRIMARY KEY (`id`);

--
-- Índices de tabela `registro_clientes`
--
ALTER TABLE `registro_clientes`
  ADD PRIMARY KEY (`id`),
  ADD UNIQUE KEY `email` (`email`);

--
-- AUTO_INCREMENT para tabelas despejadas
--

--
-- AUTO_INCREMENT de tabela `contatos`
--
ALTER TABLE `contatos`
  MODIFY `id` int(11) NOT NULL AUTO_INCREMENT, AUTO_INCREMENT=3;

--
-- AUTO_INCREMENT de tabela `cupons`
--
ALTER TABLE `cupons`
  MODIFY `id` int(11) NOT NULL AUTO_INCREMENT, AUTO_INCREMENT=6;

--
-- AUTO_INCREMENT de tabela `cupons_usados`
--
ALTER TABLE `cupons_usados`
  MODIFY `id` int(11) NOT NULL AUTO_INCREMENT;

--
-- AUTO_INCREMENT de tabela `favoritos`
--
ALTER TABLE `favoritos`
  MODIFY `id` int(11) NOT NULL AUTO_INCREMENT, AUTO_INCREMENT=53;

--
-- AUTO_INCREMENT de tabela `itens_pedido`
--
ALTER TABLE `itens_pedido`
  MODIFY `id` int(11) NOT NULL AUTO_INCREMENT, AUTO_INCREMENT=29;

--
-- AUTO_INCREMENT de tabela `pedidos`
--
ALTER TABLE `pedidos`
  MODIFY `id` int(11) NOT NULL AUTO_INCREMENT, AUTO_INCREMENT=30;

--
-- AUTO_INCREMENT de tabela `produtos`
--
ALTER TABLE `produtos`
  MODIFY `id` int(11) NOT NULL AUTO_INCREMENT, AUTO_INCREMENT=47;

--
-- AUTO_INCREMENT de tabela `registro_clientes`
--
ALTER TABLE `registro_clientes`
  MODIFY `id` int(11) NOT NULL AUTO_INCREMENT, AUTO_INCREMENT=22;

--
-- Restrições para tabelas despejadas
--

--
-- Restrições para tabelas `cupons_usados`
--
ALTER TABLE `cupons_usados`
  ADD CONSTRAINT `cupons_usados_ibfk_1` FOREIGN KEY (`usuario_id`) REFERENCES `registro_clientes` (`id`) ON DELETE CASCADE,
  ADD CONSTRAINT `cupons_usados_ibfk_2` FOREIGN KEY (`cupom_id`) REFERENCES `cupons` (`id`) ON DELETE CASCADE;

--
-- Restrições para tabelas `favoritos`
--
ALTER TABLE `favoritos`
  ADD CONSTRAINT `favoritos_ibfk_1` FOREIGN KEY (`usuario_id`) REFERENCES `registro_clientes` (`id`) ON DELETE CASCADE;

--
-- Restrições para tabelas `itens_pedido`
--
ALTER TABLE `itens_pedido`
  ADD CONSTRAINT `fk_itens_pedidos` FOREIGN KEY (`pedido_id`) REFERENCES `pedidos` (`id`),
  ADD CONSTRAINT `fk_itens_produtos` FOREIGN KEY (`produto_id`) REFERENCES `produtos` (`id`);

--
-- Restrições para tabelas `pedidos`
--
ALTER TABLE `pedidos`
  ADD CONSTRAINT `fk_pedidos_usuarios` FOREIGN KEY (`usuario_id`) REFERENCES `registro_clientes` (`id`);
COMMIT;

/*!40101 SET CHARACTER_SET_CLIENT=@OLD_CHARACTER_SET_CLIENT */;
/*!40101 SET CHARACTER_SET_RESULTS=@OLD_CHARACTER_SET_RESULTS */;
/*!40101 SET COLLATION_CONNECTION=@OLD_COLLATION_CONNECTION */;
