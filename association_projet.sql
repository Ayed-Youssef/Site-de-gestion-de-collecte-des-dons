-- phpMyAdmin SQL Dump
-- version 5.2.1
-- https://www.phpmyadmin.net/
--
-- Host: 127.0.0.1
-- Generation Time: Apr 27, 2025 at 09:53 PM
-- Server version: 10.4.32-MariaDB
-- PHP Version: 8.2.12

SET SQL_MODE = "NO_AUTO_VALUE_ON_ZERO";
START TRANSACTION;
SET time_zone = "+00:00";


/*!40101 SET @OLD_CHARACTER_SET_CLIENT=@@CHARACTER_SET_CLIENT */;
/*!40101 SET @OLD_CHARACTER_SET_RESULTS=@@CHARACTER_SET_RESULTS */;
/*!40101 SET @OLD_COLLATION_CONNECTION=@@COLLATION_CONNECTION */;
/*!40101 SET NAMES utf8mb4 */;

--
-- Database: `association_projet`
--

-- --------------------------------------------------------

--
-- Table structure for table `donateurs`
--

CREATE TABLE `donateurs` (
  `id` int(11) NOT NULL,
  `pseudo` varchar(50) NOT NULL,
  `password` varchar(255) NOT NULL,
  `cin` varchar(8) NOT NULL,
  `nom` varchar(255) NOT NULL,
  `prenom` varchar(255) NOT NULL,
  `email` varchar(255) NOT NULL,
  `date_inscription` timestamp NOT NULL DEFAULT current_timestamp()
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_general_ci;

--
-- Dumping data for table `donateurs`
--

INSERT INTO `donateurs` (`id`, `pseudo`, `password`, `cin`, `nom`, `prenom`, `email`, `date_inscription`) VALUES
(1, 'wefa', 'wefa2025#', '15432687', 'bziouich', 'Wefa', 'wefabziouich29@gmail.com', '2025-04-20 12:01:44'),
(2, 'yahia', 'yahia2025#', '12569874', 'Saidi', 'Yahia', 'yahiasaidi@gmail.com', '2025-04-20 12:02:16');

-- --------------------------------------------------------

--
-- Table structure for table `dons`
--

CREATE TABLE `dons` (
  `id` int(11) NOT NULL,
  `donateur_id` int(11) NOT NULL,
  `projet_id` int(11) NOT NULL,
  `montant` decimal(10,2) NOT NULL,
  `date_don` timestamp NOT NULL DEFAULT current_timestamp()
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_general_ci;

--
-- Dumping data for table `dons`
--

INSERT INTO `dons` (`id`, `donateur_id`, `projet_id`, `montant`, `date_don`) VALUES
(1, 1, 2, 500.00, '2025-04-26 23:36:36'),
(2, 2, 1, 1000.00, '2025-04-27 01:53:13'),
(3, 1, 1, 250.00, '2025-04-27 11:33:10');

-- --------------------------------------------------------

--
-- Table structure for table `projets`
--

CREATE TABLE `projets` (
  `id` int(11) NOT NULL,
  `responsable_id` int(11) NOT NULL,
  `nom_projet` varchar(255) NOT NULL,
  `description` text NOT NULL,
  `montant_total` decimal(10,2) NOT NULL,
  `date_creation` timestamp NOT NULL DEFAULT current_timestamp(),
  `date_limite` date NOT NULL,
  `montant_collecte` decimal(10,2) NOT NULL DEFAULT 0.00
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_general_ci;

--
-- Dumping data for table `projets`
--

INSERT INTO `projets` (`id`, `responsable_id`, `nom_projet`, `description`, `montant_total`, `date_creation`, `date_limite`, `montant_collecte`) VALUES
(1, 2, 'Promotion digitale du tourisme tunisien', 'Mettre en place une campagne multicanal (réseaux sociaux, blog voyage, partenariats avec influenceurs) pour valoriser les destinations phares de Tunisie (Sahara, côte méditerranéenne, sites historiques). Objectif : augmenter de 20 % les réservations en ligne de séjours d’ici 6 mois.', 5000.00, '2025-04-20 12:19:24', '2025-05-31', 1250.00),
(2, 1, 'Marketplace des artisans tunisiens', 'Développement et lancement d’une plateforme e‑commerce mettant en avant l’artisanat local (céramique, textile, bijouterie). Campagne de contenus (vidéos “making‑of”, interviews d’artisans) et publicité ciblée sur Facebook/Instagram pour générer 5 000 visites uniques par mois et soutenir l’économie locale.', 2400.00, '2025-04-20 12:21:31', '2025-06-15', 500.00),
(7, 1, 'Projet expiré', 'projet expiré', 4000.00, '2025-04-27 01:39:32', '2025-04-26', 2000.00);

-- --------------------------------------------------------

--
-- Table structure for table `responsables`
--

CREATE TABLE `responsables` (
  `id` int(11) NOT NULL,
  `pseudo` varchar(50) NOT NULL,
  `password` varchar(255) NOT NULL,
  `cin` varchar(8) NOT NULL,
  `id_fiscal` varchar(6) NOT NULL,
  `nom` varchar(50) NOT NULL,
  `prenom` varchar(50) NOT NULL,
  `email` varchar(100) NOT NULL,
  `association` varchar(100) NOT NULL,
  `date_inscription` timestamp NOT NULL DEFAULT current_timestamp()
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_general_ci;

--
-- Dumping data for table `responsables`
--

INSERT INTO `responsables` (`id`, `pseudo`, `password`, `cin`, `id_fiscal`, `nom`, `prenom`, `email`, `association`, `date_inscription`) VALUES
(1, 'ghozii', 'ghazibey2005#', '09649547', '$XXX00', 'bey', 'ghazi', 'ghazibey96@gmail.com', 'ghaziEvent', '2025-04-19 22:08:40'),
(2, 'jojo', 'youssef2025#', '14655432', '$YYY00', 'ayed', 'youssef', 'youssefayed0987@gmail.com', 'youssef Event', '2025-04-19 22:12:28'),
(13, 'jojoo', 'youssef#', '14655431', '$YYY01', 'Ayed', 'Youssef', 'youssefayed098@gmail.com', 'Youssef Ayed', '2025-04-27 11:38:22');

--
-- Indexes for dumped tables
--

--
-- Indexes for table `donateurs`
--
ALTER TABLE `donateurs`
  ADD PRIMARY KEY (`id`),
  ADD UNIQUE KEY `cin` (`cin`),
  ADD UNIQUE KEY `email` (`email`),
  ADD UNIQUE KEY `pseudo` (`pseudo`);

--
-- Indexes for table `dons`
--
ALTER TABLE `dons`
  ADD PRIMARY KEY (`id`),
  ADD KEY `donateur_id` (`donateur_id`),
  ADD KEY `projet_id` (`projet_id`);

--
-- Indexes for table `projets`
--
ALTER TABLE `projets`
  ADD PRIMARY KEY (`id`),
  ADD KEY `responsable_id` (`responsable_id`);

--
-- Indexes for table `responsables`
--
ALTER TABLE `responsables`
  ADD PRIMARY KEY (`id`),
  ADD UNIQUE KEY `cin` (`cin`),
  ADD UNIQUE KEY `id_fiscal` (`id_fiscal`),
  ADD UNIQUE KEY `email` (`email`),
  ADD UNIQUE KEY `pseudo` (`pseudo`),
  ADD UNIQUE KEY `pseudo_2` (`pseudo`),
  ADD UNIQUE KEY `pseudo_3` (`pseudo`);

--
-- AUTO_INCREMENT for dumped tables
--

--
-- AUTO_INCREMENT for table `donateurs`
--
ALTER TABLE `donateurs`
  MODIFY `id` int(11) NOT NULL AUTO_INCREMENT, AUTO_INCREMENT=15;

--
-- AUTO_INCREMENT for table `dons`
--
ALTER TABLE `dons`
  MODIFY `id` int(11) NOT NULL AUTO_INCREMENT, AUTO_INCREMENT=4;

--
-- AUTO_INCREMENT for table `projets`
--
ALTER TABLE `projets`
  MODIFY `id` int(11) NOT NULL AUTO_INCREMENT, AUTO_INCREMENT=9;

--
-- AUTO_INCREMENT for table `responsables`
--
ALTER TABLE `responsables`
  MODIFY `id` int(11) NOT NULL AUTO_INCREMENT, AUTO_INCREMENT=14;

--
-- Constraints for dumped tables
--

--
-- Constraints for table `dons`
--
ALTER TABLE `dons`
  ADD CONSTRAINT `dons_ibfk_1` FOREIGN KEY (`donateur_id`) REFERENCES `donateurs` (`id`) ON DELETE CASCADE,
  ADD CONSTRAINT `dons_ibfk_2` FOREIGN KEY (`projet_id`) REFERENCES `projets` (`id`) ON DELETE CASCADE;

--
-- Constraints for table `projets`
--
ALTER TABLE `projets`
  ADD CONSTRAINT `projets_ibfk_1` FOREIGN KEY (`responsable_id`) REFERENCES `responsables` (`id`);
COMMIT;

/*!40101 SET CHARACTER_SET_CLIENT=@OLD_CHARACTER_SET_CLIENT */;
/*!40101 SET CHARACTER_SET_RESULTS=@OLD_CHARACTER_SET_RESULTS */;
/*!40101 SET COLLATION_CONNECTION=@OLD_COLLATION_CONNECTION */;
