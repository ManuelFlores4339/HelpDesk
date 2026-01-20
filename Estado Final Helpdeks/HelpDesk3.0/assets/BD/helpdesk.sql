-- phpMyAdmin SQL Dump
-- version 5.2.2
-- https://www.phpmyadmin.net/
--
-- Servidor: localhost
-- Tiempo de generación: 03-06-2025 a las 19:06:26
-- Versión del servidor: 9.3.0
-- Versión de PHP: 8.3.16

SET SQL_MODE = "NO_AUTO_VALUE_ON_ZERO";
START TRANSACTION;
SET time_zone = "+00:00";


/*!40101 SET @OLD_CHARACTER_SET_CLIENT=@@CHARACTER_SET_CLIENT */;
/*!40101 SET @OLD_CHARACTER_SET_RESULTS=@@CHARACTER_SET_RESULTS */;
/*!40101 SET @OLD_COLLATION_CONNECTION=@@COLLATION_CONNECTION */;
/*!40101 SET NAMES utf8mb4 */;

--
-- Base de datos: `helpdesk2.0`
--

-- --------------------------------------------------------

--
-- Estructura de tabla para la tabla `computadoras`
--

CREATE TABLE `computadoras` (
  `ID` int NOT NULL,
  `LAB` varchar(50) NOT NULL,
  `Descripcion` varchar(50) NOT NULL,
  `Marca` varchar(50) NOT NULL,
  `Modelo` varchar(50) NOT NULL,
  `Numero_Serie` varchar(50) NOT NULL,
  `Numero_ITJMM` varchar(50) NOT NULL,
  `Mesa` int NOT NULL,
  `Numero_Posicion` int NOT NULL,
  `SO` varchar(50) NOT NULL,
  `Procesador` varchar(50) NOT NULL,
  `RAM` varchar(50) NOT NULL,
  `Disco_Duro` varchar(50) NOT NULL,
  `Tarjeta` varchar(50) NOT NULL,
  `Estado` enum('ACTIVO','INACTIVO') NOT NULL
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_0900_ai_ci;

--
-- Volcado de datos para la tabla `computadoras`
--

INSERT INTO `computadoras` (`ID`, `LAB`, `Descripcion`, `Marca`, `Modelo`, `Numero_Serie`, `Numero_ITJMM`, `Mesa`, `Numero_Posicion`, `SO`, `Procesador`, `RAM`, `Disco_Duro`, `Tarjeta`, `Estado`) VALUES
(1, 'LDR', 'CPU', 'HP', 'HP Pro 6300', 'SN001', 'NA', 1, 1, 'Windows 10', 'Intel i5', '8 GB', '500 GB', 'ETHERNET', 'ACTIVO'),
(2, 'LDR', 'CPU', 'HP', 'HP CONÁQ PRO 6300 SMALL FOR FACTOR ', 'MXL3390KW1', 'NA', 1, 2, 'Windows 10 pro, 64BITS, Procesador x64', 'Intel (R)core™i5-3570 cpu@3.40ghz3.40ghz', '4 GB', 'c-465gbites', 'ETHERNET', 'ACTIVO'),
(3, 'LDR', 'CPU', 'HP', 'HP CONÁQ PRO 6300 SMALL FOR FACTOR ', 'MXL3390KW2', 'ITJMM-62013-5150-00680', 2, 3, 'Windows 10 pro, 64BITS, Procesador x64', 'Intel (R)core™i5-3570 cpu@3.40ghz3.40ghz', '4 GB', 'c-465gbites', 'ETHERNET', 'ACTIVO'),
(4, 'LDR', 'CPU', 'HP', 'HP CONÁQ PRO 6300 SMALL FOR FACTOR ', 'MXL3390KWB', 'ITJMM-62013-5150-00674', 3, 1, 'Windows 10 pro, 64BITS, Procesador x64', 'Intel (R)core™i5-3570 cpu@3.40ghz3.40ghz', '4 GB', 'c-465gbites', 'ETHERNET', 'ACTIVO'),
(5, 'LDR', 'CPU', 'HP', 'HP CONÁQ PRO 6300 SMALL FOR FACTOR ', 'MXL3390KW5', 'ITJMM-62013-5150-00684', 3, 2, 'Windows 10 pro, 64BITS, Procesador x64', 'Intel (R)core™i5-3570 cpu@3.40ghz3.40ghz', '4 GB', 'c-465gbites', 'ETHERNET', 'ACTIVO'),
(6, 'LDR', 'CPU', 'HP', 'HP CONÁQ PRO 6300 SMALL FOR FACTOR ', 'MXL3390KWV', 'ITJMM-62013-5150-00679', 4, 3, 'Windows 10 pro, 64BITS, Procesador x64', 'Intel (R)core™i5-3570 cpu@3.40ghz3.40ghz', '4 GB', 'c-465gbites', 'ETHERNET', 'ACTIVO'),
(7, 'LDR', 'CPU', 'HP', 'HP CONÁQ PRO 6300 SMALL FOR FACTOR ', 'MXL3390KW0', 'ITJMM-62013-5150-00683', 5, 1, 'Windows 10 pro, 64BITS, Procesador x64', 'Intel (R)core™i5-3570 cpu@3.40ghz3.40ghz', '4 GB', 'c-465gbites', 'ETHERNET', 'ACTIVO'),
(8, 'LDR', 'CPU', 'HP', 'HP CONÁQ PRO 6300 SMALL FOR FACTOR ', 'MXL3390KWX', 'ITJMM-62013-5150-00681', 5, 2, 'Windows 10 pro, 64BITS, Procesador x64', 'Intel (R)core™i5-3570 cpu@3.40ghz3.40ghz', '4 GB', 'c-465gbites', 'ETHERNET', 'ACTIVO'),
(9, 'LDR', 'CPU', 'HP', 'HP CONÁQ PRO 6300 SMALL FOR FACTOR ', 'MXL3390KW6', 'ITJMM-62013-5150-00678', 6, 3, 'Windows 10 pro, 64BITS, Procesador x64', 'Intel (R)core™i5-3570 cpu@3.40ghz3.40ghz', '4 GB', 'c-465gbites', 'ETHERNET', 'ACTIVO'),
(10, 'LDR', 'CPU', 'HP', 'HP CONÁQ PRO 6300 SMALL FOR FACTOR ', 'MXL3390KVW', 'NA', 7, 1, 'Windows 10 pro, 64BITS, Procesador x64', 'Intel (R)core™i5-3570 cpu@3.40ghz3.40ghz', '4 GB', 'c-465gbites', 'ETHERNET', 'ACTIVO'),
(11, 'LDR', 'CPU', 'HP', 'HP CONÁQ PRO 6300 SMALL FOR FACTOR ', 'MXL3390KVR', 'ITJMM-62013-5150-00677', 7, 2, 'Windows 10 pro, 64BITS, Procesador x64', 'Intel (R)core™i5-3570 cpu@3.40ghz3.40ghz', '4 GB', 'c-465gbites', 'ETHERNET', 'ACTIVO'),
(12, 'LDR', 'CPU', 'HP', 'HP CONÁQ PRO 6300 SMALL FOR FACTOR ', 'MXL3390KVS', 'ITJMM-62013-5150-00685', 8, 3, 'Windows 10 pro, 64BITS, Procesador x64', 'Intel (R)core™i5-3570 cpu@3.40ghz3.40ghz', '4 GB', 'c-465gbites', 'ETHERNET', 'ACTIVO'),
(13, 'LDR', 'CPU', 'HP', 'HP CONÁQ PRO 6300 SMALL FOR FACTOR ', 'MXL3390KW8', 'ITJMM-62013-5150-00687', 9, 1, 'Windows 10 pro, 64BITS, Procesador x64', 'Intel (R)core™i5-3570 cpu@3.40ghz3.40ghz', '4 GB', 'c-465gbites', 'ETHERNET', 'ACTIVO'),
(14, 'LDR', 'CPU', 'HP', 'HP CONÁQ PRO 6300 SMALL FOR FACTOR ', 'MXL3390KVY', 'ITJMM-62013-5150-00672', 9, 2, 'Windows 10 pro, 64BITS, Procesador x64', 'Intel (R)core™i5-3570 cpu@3.40ghz3.40ghz', '4 GB', 'c-465gbites', 'ETHERNET', 'ACTIVO'),
(15, 'LDR', 'CPU', 'HP', 'HP CONÁQ PRO 6300 SMALL FOR FACTOR ', 'MXL3390KW9', 'ITJMM-62013-5150-00669', 10, 1, 'Windows 10 pro, 64BITS, Procesador x64', 'Intel (R)core™i5-3570 cpu@3.40ghz3.40ghz', '4 GB', 'c-465gbites', 'ETHERNET', 'ACTIVO'),
(16, 'LDR', 'CPU', 'HP', 'HP CONÁQ PRO 6300 SMALL FOR FACTOR ', 'MXL3390KVQ', 'ITJMM-62013-5150-00670', 10, 2, 'Windows 10 pro, 64BITS, Procesador x64', 'Intel (R)core™i5-3570 cpu@3.40ghz3.40ghz', '4 GB', 'c-465gbites', 'ETHERNET', 'ACTIVO'),
(17, 'LDR', 'CPU', 'HP', 'HP CONÁQ PRO 6300 SMALL FOR FACTOR ', 'MXL3351603', 'NA', 11, 1, 'Windows 10 pro, 64BITS, Procesador x64', 'Intel (R)core™i5-3570 cpu@3.40ghz3.40ghz', '4 GB', 'c-465gbites', 'ETHERNET', 'INACTIVO'),
(18, 'LDR', 'NA', 'NA', 'NA', 'NA', 'NA', 0, 0, 'NA', 'NA', 'NA', 'NA', 'NA', 'ACTIVO'),
(19, 'LDR', 'MONITOR', 'HP', 'HPLV1911 MONITOR', '6CM3331VH8', 'ITJMM-62013-5150-00692', 1, 1, 'NA', 'NA', 'NA', 'NA', 'NA', 'ACTIVO'),
(20, 'LDR', 'MONITOR', 'HP', 'HPLV1911 MONITOR', '6CM3331T3L', 'ITJMM-62013-5150-00700', 2, 2, 'NA', 'NA', 'NA', 'NA', 'NA', 'ACTIVO'),
(21, 'LDR', 'MONITOR', 'HP', 'HPLV1911 MONITOR', '6CM3331W2M', 'ITJMM-62013-5150-00699', 2, 3, 'NA', 'NA', 'NA', 'NA', 'NA', 'ACTIVO'),
(22, 'LDR', 'MONITOR', 'HP', 'HPLV1911 MONITOR', '6CM33331T37', 'ITJMM-62013-5150-00701', 3, 1, 'NA', 'NA', 'NA', 'NA', 'NA', 'ACTIVO'),
(23, 'LDR', 'MONITOR', 'HP', 'HPLV1911 MONITOR', '6CM3331T31', 'ITJMM-62013-5150-00703', 4, 2, 'NA', 'NA', 'NA', 'NA', 'NA', 'ACTIVO'),
(24, 'LDR', 'MONITOR', 'HP', 'HPLV1911 MONITOR', '6CM33313H', 'ITJMM-62013-5150-00695', 4, 3, 'NA', 'NA', 'NA', 'NA', 'NA', 'ACTIVO'),
(25, 'LDR', 'MONITOR', 'HP', 'HPLV1911 MONITOR', '6CM3331W2M', 'ITJMM-62013-5150-00704', 5, 1, 'NA', 'NA', 'NA', 'NA', 'NA', 'ACTIVO'),
(26, 'LDR', 'MONITOR', 'HP', 'HPLV1911 MONITOR', '6CM3331W2P', 'ITJMM-62013-5150-00689', 6, 2, 'NA', 'NA', 'NA', 'NA', 'NA', 'ACTIVO'),
(27, 'LDR', 'MONITOR', 'HP', 'HPLV1911 MONITOR', '6CM3331W2V', 'ITJMM-62013-5150-00697', 6, 3, 'NA', 'NA', 'NA', 'NA', 'NA', 'ACTIVO'),
(28, 'LDR', 'MONITOR', 'HP', 'HPLV1911 MONITOR', '6CM3331W2Y', 'ITJMM-62013-5150-00707', 7, 1, 'NA', 'NA', 'NA', 'NA', 'NA', 'ACTIVO'),
(29, 'LDR', 'MONITOR', 'HP', 'HPLV1911 MONITOR', '6CM3331T39', 'ITJMM-62013-5150-00688', 8, 2, 'NA', 'NA', 'NA', 'NA', 'NA', 'ACTIVO'),
(30, 'LDR', 'MONITOR', 'HP', 'HPLV1911 MONITOR', '6CM3331VH6', 'ITJMM-62013-5150-00693', 8, 3, 'NA', 'NA', 'NA', 'NA', 'NA', 'ACTIVO'),
(31, 'LDR', 'MONITOR', 'HP', 'HPLV1911 MONITOR', '6CM3331VH9', 'ITJMM-62013-5150-00702', 9, 1, 'NA', 'NA', 'NA', 'NA', 'NA', 'ACTIVO'),
(32, 'LDR', 'MONITOR', 'HP', 'HPLV1911 MONITOR', '6CM3331w2z', 'ITJMM-62013-5150-00698', 9, 2, 'NA', 'NA', 'NA', 'NA', 'NA', 'ACTIVO'),
(33, 'LDR', 'MONITOR', 'HP', 'HPLV1911 MONITOR', '6CM3331VH2', 'ITJMM-62013-5150-00705', 10, 1, 'NA', 'NA', 'NA', 'NA', 'NA', 'ACTIVO'),
(34, 'LDR', 'MONITOR', 'HP', 'HPLV1911 MONITOR', '6CM3331T3V', 'ITJMM-62013-5150-00694', 10, 2, 'NA', 'NA', 'NA', 'NA', 'NA', 'ACTIVO'),
(35, 'LDR', 'MONITOR', 'HP', 'HPLV1911 MONITOR', '6CM3331VGY', 'ITJMM-62013-5150-00696', 11, 1, 'NA', 'NA', 'NA', 'NA', 'NA', 'ACTIVO'),
(36, 'LDR', 'MONITOR', 'HP', 'HPLV1911 MONITOR', '6CM3331VH5', 'ITJMM-62013-5150-00691', 11, 2, 'NA', 'NA', 'NA', 'NA', 'NA', 'ACTIVO'),
(37, 'LDR', 'MONITOR', 'HP', 'HPLV1911 MONITOR', '6CM3331VGR', 'NA', 12, 1, 'NA', 'NA', 'NA', 'NA', 'NA', 'INACTIVO'),
(38, 'LWI', 'CPU', 'Lenovo', 'TINK CENTER M80S', 'MJ0GPJ24', 'ITJMM-62013-5150-02520', 1, 1, 'Windows 10 pro, 64BITS, Procesador x64', 'Intel (R)core™i5-10400 cpu@2.90ghz2.90ghz', '8GB', 'C-237GB', 'ETHERNET', 'ACTIVO'),
(39, 'LWI', 'CPU', 'Lenovo', 'TINK CENTER M80S', 'MJ0GPJ23', 'ITJMM-62013-5150-02518', 1, 2, 'Windows 10 pro, 64BITS, Procesador x64', 'Intel (R)core™i5-10400 cpu@2.90ghz2.90ghz', '8GB', 'C-237GB', 'ETHERNET', 'ACTIVO'),
(40, 'LWI', 'CPU', 'Lenovo', 'TINK CENTER M80S', 'MJ0GPJ22', 'ITJMM-62013-5150-02516', 2, 3, 'Windows 10 pro, 64BITS, Procesador x64', 'Intel (R)core™i5-10400 cpu@2.90ghz2.90ghz', '8GB', 'C-237GB', 'ETHERNET', 'ACTIVO'),
(41, 'LWI', 'CPU', 'Lenovo', 'TINK CENTER M80S', 'MJ0GPJ21', 'ITJMM-62013-5150-02514', 2, 4, 'Windows 10 pro, 64BITS, Procesador x64', 'Intel (R)core™i5-10400 cpu@2.90ghz2.90ghz', '8GB', 'C-237GB', 'ETHERNET', 'ACTIVO'),
(42, 'LWI', 'CPU', 'Lenovo', 'TINK CENTER M80S', 'MJ0GPJ20', 'ITJMM-62013-5150-02512', 3, 5, 'Windows 10 pro, 64BITS, Procesador x64', 'Intel (R)core™i5-10400 cpu@2.90ghz2.90ghz', '8GB', 'C-237GB', 'ETHERNET', 'ACTIVO'),
(43, 'LWI', 'CPU', 'Lenovo', 'TINK CENTER M80S', 'MJ0GPJ1Z', 'ITJMM-62013-5150-02510', 3, 6, 'Windows 10 pro, 64BITS, Procesador x64', 'Intel (R)core™i5-10400 cpu@2.90ghz2.90ghz', '8GB', 'C-237GB', 'ETHERNET', 'ACTIVO'),
(44, 'LWI', 'CPU', 'Lenovo', 'TINK CENTER M80S', 'MJ0GPJ1Y', 'ITJMM-62013-5150-02508', 4, 7, 'Windows 10 pro, 64BITS, Procesador x64', 'Intel (R)core™i5-10400 cpu@2.90ghz2.90ghz', '8GB', 'C-237GB', 'ETHERNET', 'ACTIVO'),
(45, 'LWI', 'CPU', 'Lenovo', 'TINK CENTER M80S', 'MJ0GPJ2C', 'ITJMM-62013-5150-02536', 5, 1, 'Windows 10 pro, 64BITS, Procesador x64', 'Intel (R)core™i5-10400 cpu@2.90ghz2.90ghz', '8GB', 'C-237GB', 'ETHERNET', 'ACTIVO'),
(46, 'LWI', 'CPU', 'Lenovo', 'TINK CENTER M80S', 'MJ0GPJ2B', 'ITJMM-62013-5150-02534', 5, 2, 'Windows 10 pro, 64BITS, Procesador x64', 'Intel (R)core™i5-10400 cpu@2.90ghz2.90ghz', '8GB', 'C-237GB', 'ETHERNET', 'ACTIVO'),
(47, 'LWI', 'CPU', 'Lenovo', 'TINK CENTER M80S', 'MJ0GPJ2A', 'ITJMM-62013-5150-02532', 6, 3, 'Windows 10 pro, 64BITS, Procesador x64', 'Intel (R)core™i5-10400 cpu@2.90ghz2.90ghz', '8GB', 'C-237GB', 'ETHERNET', 'ACTIVO'),
(48, 'LWI', 'CPU', 'Lenovo', 'TINK CENTER M80S', 'MJ0GPJ29', 'ITJMM-62013-5150-02530', 6, 4, 'Windows 10 pro, 64BITS, Procesador x64', 'Intel (R)core™i5-10400 cpu@2.90ghz2.90ghz', '8GB', 'C-237GB', 'ETHERNET', 'ACTIVO'),
(49, 'LWI', 'CPU', 'Lenovo', 'TINK CENTER M80S', 'MJ0GPJ28', 'ITJMM-62013-5150-02528', 7, 5, 'Windows 10 pro, 64BITS, Procesador x64', 'Intel (R)core™i5-10400 cpu@2.90ghz2.90ghz', '8GB', 'C-237GB', 'ETHERNET', 'ACTIVO'),
(50, 'LWI', 'CPU', 'Lenovo', 'TINK CENTER M80S', 'MJ0GPJ27', 'ITJMM-62013-5150-02526', 7, 6, 'Windows 10 pro, 64BITS, Procesador x64', 'Intel (R)core™i5-10400 cpu@2.90ghz2.90ghz', '8GB', 'C-237GB', 'ETHERNET', 'ACTIVO'),
(51, 'LWI', 'CPU', 'Lenovo', 'TINK CENTER M80S', 'MJ0GPJ26', 'ITJMM-62013-5150-02524', 8, 7, 'Windows 10 pro, 64BITS, Procesador x64', 'Intel (R)core™i5-10400 cpu@2.90ghz2.90ghz', '8GB', 'C-237GB', 'ETHERNET', 'ACTIVO'),
(52, 'LWI', 'CPU', 'Lenovo', 'TINK CENTER M80S', 'MJ0GPJ25', 'ITJMM-62013-5150-02522', 8, 8, 'Windows 10 pro, 64BITS, Procesador x64', 'Intel (R)core™i5-10400 cpu@2.90ghz2.90ghz', '8GB', 'C-237GB', 'ETHERNET', 'ACTIVO'),
(53, 'LWI', 'CPU', 'Lenovo', 'TINK CENTER M80S', 'MJ0GPJ2K', 'ITJMM-62013-5150-02548', 9, 1, 'Windows 10 pro, 64BITS, Procesador x64', 'Intel (R)core™i5-10400 cpu@2.90ghz2.90ghz', '8GB', 'C-237GB', 'ETHERNET', 'ACTIVO'),
(54, 'LWI', 'CPU', 'Lenovo', 'TINK CENTER M80S', 'MJ0GPJ2J', 'ITJMM-62013-5150-02546', 9, 2, 'Windows 10 pro, 64BITS, Procesador x64', 'Intel (R)core™i5-10400 cpu@2.90ghz2.90ghz', '8GB', 'C-237GB', 'ETHERNET', 'ACTIVO'),
(55, 'LWI', 'CPU', 'Lenovo', 'TINK CENTER M80S', 'MJ0GPJ2H', 'ITJMM-62013-5150-02544', 10, 3, 'Windows 10 pro, 64BITS, Procesador x64', 'Intel (R)core™i5-10400 cpu@2.90ghz2.90ghz', '8GB', 'C-237GB', 'ETHERNET', 'ACTIVO'),
(56, 'LWI', 'CPU', 'Lenovo', 'TINK CENTER M80S', 'MJ0GPJ2F', 'ITJMM-62013-5150-02542', 10, 4, 'Windows 10 pro, 64BITS, Procesador x64', 'Intel (R)core™i5-10400 cpu@2.90ghz2.90ghz', '8GB', 'C-237GB', 'ETHERNET', 'ACTIVO'),
(57, 'LWI', 'CPU', 'Lenovo', 'TINK CENTER M80S', 'MJ0GPJ2E', 'ITJMM-62013-5150-02540', 11, 5, 'Windows 10 pro, 64BITS, Procesador x64', 'Intel (R)core™i5-10400 cpu@2.90ghz2.90ghz', '8GB', 'C-237GB', 'ETHERNET', 'ACTIVO'),
(58, 'LWI', 'CPU', 'Lenovo', 'TINK CENTER M80S', 'MJ0GPJ2D', 'ITJMM-62013-5150-02538', 11, 6, 'Windows 10 pro, 64BITS, Procesador x64', 'Intel (R)core™i5-10400 cpu@2.90ghz2.90ghz', '8GB', 'C-237GB', 'ETHERNET', 'ACTIVO'),
(59, 'LWI', 'MONITOR', 'Lenovo', 'LENOVO REDWOOD', 'VKHT4855', 'ITJMM-62013-5150-02519', 1, 1, 'NA', 'NA', 'NA', 'NA', 'NA', 'ACTIVO'),
(60, 'LWI', 'MONITOR', 'Lenovo', 'LENOVO REDWOOD', 'VKHT4854', 'ITJMM-62013-5150-02517', 1, 2, 'NA', 'NA', 'NA', 'NA', 'NA', 'ACTIVO'),
(61, 'LWI', 'MONITOR', 'Lenovo', 'LENOVO REDWOOD', 'VKHT4853', 'ITJMM-62013-5150-02515', 2, 3, 'NA', 'NA', 'NA', 'NA', 'NA', 'ACTIVO'),
(62, 'LWI', 'MONITOR', 'Lenovo', 'LENOVO REDWOOD', 'VKHT4852', 'ITJMM-62013-5150-02513', 2, 4, 'NA', 'NA', 'NA', 'NA', 'NA', 'ACTIVO'),
(63, 'LWI', 'MONITOR', 'Lenovo', 'LENOVO REDWOOD', 'VKHT4851', 'ITJMM-62013-5150-02511', 3, 5, 'NA', 'NA', 'NA', 'NA', 'NA', 'ACTIVO'),
(64, 'LWI', 'MONITOR', 'Lenovo', 'LENOVO REDWOOD', 'VKHT4850', 'ITJMM-62013-5150-02509', 3, 6, 'NA', 'NA', 'NA', 'NA', 'NA', 'ACTIVO'),
(65, 'LWI', 'MONITOR', 'Lenovo', 'LENOVO REDWOOD', 'VKHT4849', 'ITJMM-62013-5150-02507', 4, 7, 'NA', 'NA', 'NA', 'NA', 'NA', 'ACTIVO'),
(66, 'LWI', 'MONITOR', 'Lenovo', 'LENOVO REDWOOD', 'VKHT4865', 'ITJMM-62013-5150-02535', 5, 1, 'NA', 'NA', 'NA', 'NA', 'NA', 'ACTIVO'),
(67, 'LWI', 'MONITOR', 'Lenovo', 'LENOVO REDWOOD', 'VKHT4862', 'ITJMM-62013-5150-02533', 5, 2, 'NA', 'NA', 'NA', 'NA', 'NA', 'ACTIVO'),
(68, 'LWI', 'MONITOR', 'Lenovo', 'LENOVO REDWOOD', 'VKHT4861', 'ITJMM-62013-5150-02531', 6, 3, 'NA', 'NA', 'NA', 'NA', 'NA', 'ACTIVO'),
(69, 'LWI', 'MONITOR', 'Lenovo', 'LENOVO REDWOOD', 'VKHT4860', 'ITJMM-62013-5150-02529', 6, 4, 'NA', 'NA', 'NA', 'NA', 'NA', 'ACTIVO'),
(70, 'LWI', 'MONITOR', 'Lenovo', 'LENOVO REDWOOD', 'VKHT4859', 'ITJMM-62013-5150-02527', 7, 5, 'NA', 'NA', 'NA', 'NA', 'NA', 'ACTIVO'),
(71, 'LWI', 'MONITOR', 'Lenovo', 'LENOVO REDWOOD', 'VKHT4858', 'ITJMM-62013-5150-02525', 7, 6, 'NA', 'NA', 'NA', 'NA', 'NA', 'ACTIVO'),
(72, 'LWI', 'MONITOR', 'Lenovo', 'LENOVO REDWOOD', 'VKHT4857', 'ITJMM-62013-5150-02523', 8, 7, 'NA', 'NA', 'NA', 'NA', 'NA', 'ACTIVO'),
(73, 'LWI', 'MONITOR', 'Lenovo', 'LENOVO REDWOOD', 'VKHT4856', 'ITJMM-62013-5150-02521', 8, 8, 'NA', 'NA', 'NA', 'NA', 'NA', 'ACTIVO'),
(74, 'LWI', 'MONITOR', 'Lenovo', 'LENOVO REDWOOD', 'VKHT4914', 'ITJMM-62013-5150-02547', 9, 1, 'NA', 'NA', 'NA', 'NA', 'NA', 'ACTIVO'),
(75, 'LWI', 'MONITOR', 'Lenovo', 'LENOVO REDWOOD', 'VKHT4913', 'ITJMM-62013-5150-02545', 9, 2, 'NA', 'NA', 'NA', 'NA', 'NA', 'ACTIVO'),
(76, 'LWI', 'MONITOR', 'Lenovo', 'LENOVO REDWOOD', 'VKHT4909', 'ITJMM-62013-5150-02543', 10, 3, 'NA', 'NA', 'NA', 'NA', 'NA', 'ACTIVO'),
(77, 'LWI', 'MONITOR', 'Lenovo', 'LENOVO REDWOOD', 'VKHT4907', 'ITJMM-62013-5150-02541', 10, 4, 'NA', 'NA', 'NA', 'NA', 'NA', 'ACTIVO'),
(78, 'LWI', 'MONITOR', 'Lenovo', 'LENOVO REDWOOD', 'VKHT4871', 'ITJMM-62013-5150-02539', 11, 5, 'NA', 'NA', 'NA', 'NA', 'NA', 'ACTIVO'),
(79, 'LWI', 'MONITOR', 'Lenovo', 'LENOVO REDWOOD', 'VKHT4870', 'ITJMM-62013-5150-02537', 11, 6, 'NA', 'NA', 'NA', 'NA', 'NA', 'ACTIVO'),
(80, 'LIA', 'CPU', 'HP', 'DESTOK-HIQIBKIJ', 'MXL3432Y3C', 'NA', 1, 1, 'Windows 11, versión 22H2', '12th Gen Intel(R Core™ i9-12900K 3.20GHz', '32.0GB', '378GB', 'ETHERNET', 'ACTIVO'),
(81, 'LIA', 'CPU', 'HP', 'DESTOK-HIQIBKIJ', 'MXL3432Y5N', 'NA', 1, 2, 'Windows 11, versión 22H2', '12th Gen Intel(R Core™ i9-12900K 3.20GHz', '32.0GB', '378GB', 'ETHERNET', 'ACTIVO'),
(82, 'LIA', 'CPU', 'HP', 'DESTOK-HIQIBKIJ', 'MXL3432Y3Q', 'NA', 2, 3, 'Windows 11, versión 22H2', '12th Gen Intel(R Core™ i9-12900K 3.20GHz', '32.0GB', '378GB', 'ETHERNET', 'ACTIVO'),
(83, 'LIA', 'CPU', 'HP', 'DESTOK-HIQIBKIJ', 'MXL3432Y64', 'NA', 2, 4, 'Windows 11, versión 22H2', '12th Gen Intel(R Core™ i9-12900K 3.20GHz', '32.0GB', '378GB', 'ETHERNET', 'ACTIVO'),
(84, 'LIA', 'LAPTOP', 'Le novo', 'THINKPAT L14 G 1', 'PF-2HF53W', 'ITJMM-62013-5150-02308', 3, 1, 'Ubuntu 24.04.2 LTS, Linux 6.8', '12th Gen Intel(R Core™ i5-10210Ux8 64BITS', '8,0 GIB', '256,1GB', 'INALAMBRICA', 'ACTIVO'),
(85, 'LIA', 'LAPTOP', 'Lenovo', 'THINKPAT L14 G 1', 'PF-2HHAM', 'ITJMM-62013-5150-02309', 3, 2, 'Ubuntu 24.04.2 LTS, Linux 6.8', '12th Gen Intel(R Core™ i5-10210Ux8 64BITS', '8,0 GIB', '256,1GB', 'INALAMBRICA', 'ACTIVO'),
(86, 'LIA', 'CPU', 'HP', 'DESTOK-HIQIBKIJ', 'MXL3432Y3D', 'NA', 4, 3, 'Windows 11, versión 22H2', '12th Gen Intel(R Core™ i9-12900K 3.20GHz', '32.0GB', '378GB', 'ETHERNET', 'ACTIVO'),
(87, 'LIA', 'CPU', 'HP', 'DESTOK-HIQIBKIJ', 'MXL3432Y6T', 'NA', 4, 4, 'Windows 11, versión 22H2', '12th Gen Intel(R Core™ i9-12900K 3.20GHz', '32.0GB', '378GB', 'ETHERNET', 'ACTIVO'),
(88, 'LIA', 'CPU', 'HP', 'DESTOK-HIQIBKIJ', 'MXL3432Y3W', 'NA', 5, 1, 'Windows 11, versión 22H2', '12th Gen Intel(R Core™ i9-12900K 3.20GHz', '32.0GB', '378GB', 'ETHERNET', 'ACTIVO'),
(89, 'LIA', 'CPU', 'HP', 'DESTOK-HIQIBKIJ', 'MXL3432Y3H', 'NA', 5, 2, 'Windows 11, versión 22H2', '12th Gen Intel(R Core™ i9-12900K 3.20GHz', '32.0GB', '378GB', 'ETHERNET', 'ACTIVO'),
(90, 'LIA', 'CPU', 'HP', 'DESTOK-HIQIBKIJ', 'MXL3432Y4B', 'NA', 6, 3, 'Windows 11, versión 22H2', '12th Gen Intel(R Core™ i9-12900K 3.20GHz', '32.0GB', '378GB', 'ETHERNET', 'ACTIVO'),
(91, 'LIA', 'CPU', 'HP', 'DESTOK-HIQIBKIJ', 'MXL3432Y3L', 'NA', 6, 4, 'Windows 11, versión 22H2', '12th Gen Intel(R Core™ i9-12900K 3.20GHz', '32.0GB', '378GB', 'ETHERNET', 'ACTIVO'),
(92, 'LIA', 'Laptop', 'Lenovo', 'TINK PAD L14 GEN 1', 'PF-2HHHVX', 'ITJMM-62013-5150-02312', 7, 1, 'Ubuntu 24.04.2 LTS, Linux 6.9', '12th Gen Intel(R Core™ i5-10210Ux8 64BITS', '8,0 GIB', '256,1GB', 'INALAMBRICA', 'ACTIVO'),
(93, 'LIA', 'Laptop', 'Lenovo', 'TINK PAD L14 GEN 1', 'PF-2HGS66', 'ITJMM-62013-5150-02303', 7, 2, 'Ubuntu 24.04.2 LTS, Linux 6.9', '12th Gen Intel(R Core™ i5-10210Ux8 64BITS', '8,0 GIB', '256,1GB', 'INALAMBRICA', 'ACTIVO'),
(94, 'LIA', 'CPU', 'HP', 'DESTOK-HIQIBKIJ', 'MXL3432Y54H', 'NA', 8, 3, 'Windows 11, versión 22H2', '12th Gen Intel(R Core™ i9-12900K 3.20GHz', '32.0GB', '378GB', 'ETHERNET', 'ACTIVO'),
(95, 'LIA', 'CPU', 'HP', 'DESTOK-HIQIBKIJ', 'MXL3432Y40', 'NA', 8, 4, 'Windows 11, versión 22H2', '12th Gen Intel(R Core™ i9-12900K 3.20GHz', '32.0GB', '378GB', 'ETHERNET', 'ACTIVO'),
(96, 'LIA', 'CPU', 'HP', 'DESTOK-HIQIBKIJ', 'MXL3432Y62', 'NA', 9, 1, 'Windows 11, versión 22H2', '12th Gen Intel(R Core™ i9-12900K 3.20GHz', '32.0GB', '378GB', 'ETHERNET', 'ACTIVO'),
(97, 'LIA', 'CPU', 'HP', 'DESTOK-HIQIBKIJ', 'MXL3432Y4W', 'NA', 9, 2, 'Windows 11, versión 22H2', '12th Gen Intel(R Core™ i9-12900K 3.20GHz', '32.0GB', '378GB', 'ETHERNET', 'ACTIVO'),
(98, 'LIA', 'CPU', 'HP', 'DESTOK-HIQIBKIJ', 'MXL3432Y4N', 'NA', 10, 3, 'Windows 11, versión 22H2', '12th Gen Intel(R Core™ i9-12900K 3.20GHz', '32.0GB', '378GB', 'ETHERNET', 'ACTIVO'),
(99, 'LIA', 'CPU', 'HP', 'DESTOK-HIQIBKIJ', 'MXL3432Y32', 'NA', 10, 4, 'Windows 11, versión 22H2', '12th Gen Intel(R Core™ i9-12900K 3.20GHz', '32.0GB', '378GB', 'ETHERNET', 'ACTIVO'),
(100, 'LIA', 'Laptop', 'Lenovo', 'TINK PAD L14 GEN 1', 'PF-2HH5NE', 'ITJMM-62013-5150-02306', 11, 1, 'Ubuntu 24.04.2 LTS, Linux 6.9', '12th Gen Intel(R Core™ i5-10210Ux8 64BITS', '8,0 GIB', '256,1GB', 'INALAMBRICA', 'ACTIVO'),
(101, 'LIA', 'Laptop', 'Lenovo', 'TINK PAD L14 GEN 1', 'PF-2HG195', 'ITJMM-62023-5150-02302', 11, 2, 'Ubuntu 24.04.2 LTS, Linux 6.9', '12th Gen Intel(R Core™ i5-10210Ux8 64BITS', '8,0 GIB', '256,1GB', 'INALAMBRICA', 'ACTIVO'),
(102, 'LIA', 'CPU', 'HP', 'DESTOK-HIQIBKIJ', 'MXL3432Y4R', 'NA', 12, 3, 'Windows 11, versión 22H2', '12th Gen Intel(R Core™ i9-12900K 3.20GHz', '32.0GB', '378GB', 'ETHERNET', 'ACTIVO'),
(103, 'LIA', 'CPU', 'HP', 'DESTOK-HIQIBKIJ', 'MXL3432Y35', 'NA', 12, 4, 'Windows 11, versión 22H2', '12th Gen Intel(R Core™ i9-12900K 3.20GHz', '32.0GB', '378GB', 'ETHERNET', 'ACTIVO'),
(122, 'LIS', 'CPU', 'Lenovo', 'THINKSTATION LX-338', 'MZ00GNWJ', 'ITJMM-62013-5151-2024-02616', 5, 1, 'Windows 10pro', '13th Gen Intel (R ) Core ™ I7-14700 2.10GHz', '16.0 GB', '356 GB', 'INALAMBRICA', 'ACTIVO'),
(123, 'LIS', 'CPU', 'Lenovo', 'THINKSTATION LX-338', 'MZ00GNWQ', 'ITJMM-62013-5151-2024-02617', 5, 2, 'Windows 10pro', '13th Gen Intel (R ) Core ™ I7-14700 2.10GHz', '16.0 GB', '356 GB', 'INALAMBRICA', 'ACTIVO'),
(124, 'LIS', 'CPU', 'Lenovo', 'THINKSTATION LX-338', 'MZ00GNWP', 'ITJMM-62013-5151-2024-02618', 6, 3, 'Windows 10pro', '13th Gen Intel (R ) Core ™ I7-14700 2.10GHz', '16.0 GB', '356 GB', 'INALAMBRICA', 'ACTIVO'),
(125, 'LIS', 'CPU', 'Lenovo', 'THINKSTATION LX-338', 'MZ00GNWG', 'ITJMM-62013-5151-2024-02619', 6, 4, 'Windows 10pro', '13th Gen Intel (R ) Core ™ I7-14700 2.10GHz', '16.0 GB', '356 GB', 'INALAMBRICA', 'ACTIVO'),
(126, 'LIS', 'CPU', 'Lenovo', 'THINKSTATION LX-338', 'MZ00GNX8', 'ITJMM-62013-5151-2024-02620', 7, 1, 'Windows 10pro', '13th Gen Intel (R ) Core ™ I7-14700 2.10GHz', '16.0 GB', '356 GB', 'INALAMBRICA', 'ACTIVO'),
(127, 'LIS', 'CPU', 'Lenovo', 'THINKSTATION LX-338', 'MZ00GNXA', 'ITJMM-62013-5151-2024-02621', 7, 2, 'Windows 10pro', '13th Gen Intel (R ) Core ™ I7-14700 2.10GHz', '16.0 GB', '356 GB', 'INALAMBRICA', 'ACTIVO'),
(128, 'LIS', 'CPU', 'Lenovo', 'THINKSTATION LX-338', 'MZ00GNXC', 'ITJMM-62013-5151-2024-02622', 8, 3, 'Windows 10pro', '13th Gen Intel (R ) Core ™ I7-14700 2.10GHz', '16.0 GB', '356 GB', 'INALAMBRICA', 'ACTIVO'),
(129, 'LIS', 'CPU', 'Lenovo', 'THINKSTATION LX-338', 'MZ00GNY1', 'ITJMM-62013-5151-2024-02623', 8, 4, 'Windows 10pro', '13th Gen Intel (R ) Core ™ I7-14700 2.10GHz', '16.0 GB', '356 GB', 'INALAMBRICA', 'ACTIVO'),
(130, 'LIS', 'CPU', 'Lenovo', 'THINKSTATION LX-338', 'MZ00GNWR', 'ITJMM-62013-5151-2024-02614', 10, 3, 'Windows 10pro', '13th Gen Intel (R ) Core ™ I7-14700 2.10GHz', '16.0 GB', '356 GB', 'INALAMBRICA', 'ACTIVO'),
(131, 'LIS', 'CPU', 'Lenovo', 'THINKSTATION LX-338', 'MZ00GNXE', 'ITJMM-62013-5151-2024-02715', 10, 4, 'Windows 10pro', '13th Gen Intel (R ) Core ™ I7-14700 2.10GHz', '16.0 GB', '356 GB', 'INALAMBRICA', 'ACTIVO'),
(132, 'LIS', 'MONITOR', 'Lenovo', 'LENOVO C23238FE0', 'VNNA2WV8', 'ITJMM-62013-5151-2024-02616', 5, 1, 'NA', 'NA', 'NA', 'NA', 'NA', 'ACTIVO'),
(133, 'LIS', 'MONITOR', 'Lenovo', 'LENOVO C23238FE0', 'VNNA2WV6', 'ITJMM-62013-5151-2024-02617', 5, 2, 'NA', 'NA', 'NA', 'NA', 'NA', 'ACTIVO'),
(134, 'LIS', 'MONITOR', 'Lenovo', 'LENOVO C23238FE0', 'VNNA2WVX', 'ITJMM-62013-5151-2024-02618', 6, 3, 'NA', 'NA', 'NA', 'NA', 'NA', 'ACTIVO'),
(135, 'LIS', 'MONITOR', 'Lenovo', 'LENOVO C23238FE0', 'VNNA2WVR', 'ITJMM-62013-5151-2024-02619', 6, 4, 'NA', 'NA', 'NA', 'NA', 'NA', 'ACTIVO'),
(136, 'LIS', 'MONITOR', 'Lenovo', 'LENOVO C23238FE0', 'VNNA2WW8', 'ITJMM-62013-5151-2024-02620', 7, 1, 'NA', 'NA', 'NA', 'NA', 'NA', 'ACTIVO'),
(137, 'LIS', 'MONITOR', 'Lenovo', 'LENOVO C23238FE0', 'VNNA2WV7', 'ITJMM-62013-5151-2024-02621', 7, 2, 'NA', 'NA', 'NA', 'NA', 'NA', 'ACTIVO'),
(138, 'LIS', 'MONITOR', 'Lenovo', 'LENOVO C23238FE0', 'VNNA2WVD', 'ITJMM-62013-5151-2024-02622', 8, 3, 'NA', 'NA', 'NA', 'NA', 'NA', 'ACTIVO'),
(139, 'LIS', 'MONITOR', 'Lenovo', 'LENOVO C23238FE0', 'VNNA1M75', 'ITJMM-62013-5151-2024-02623', 8, 4, 'NA', 'NA', 'NA', 'NA', 'NA', 'ACTIVO'),
(140, 'LIS', 'MONITOR', 'Lenovo', 'LENOVO C23238FE0', 'VNNA2WV3', 'ITJMM-62013-5151-2024-02614', 10, 3, 'NA', 'NA', 'NA', 'NA', 'NA', 'ACTIVO'),
(141, 'LIS', 'MONITOR', 'Lenovo', 'LENOVO C23238FE0', 'VNNA2WV2', 'ITJMM-62013-5151-2024-02715', 10, 4, 'NA', 'NA', 'NA', 'NA', 'NA', 'ACTIVO'),
(170, 'LTE', 'CPU', 'Lenovo', 'M70S-01', 'MZ00L435', 'ITJMM-62013-5151-2024-02726', 1, 1, 'Windows 10pro', '13th Gen Intel (R ) Core ™ I5-13400 2.50GHz', '16.0 GB', '237 GB', 'ETHERNET', 'ACTIVO'),
(171, 'LTE', 'CPU', 'Lenovo', 'M70S-01', 'MZ00L42M', 'ITJMM-62013-5151-2024-02725', 1, 2, 'Windows 10pro', '13th Gen Intel (R ) Core ™ I5-13400 2.50GHz', '16.0 GB', '237 GB', 'ETHERNET', 'ACTIVO'),
(172, 'LTE', 'CPU', 'Lenovo', 'M70S-01', 'MZ00L42Z', 'ITJMM-62013-5151-2024-02724', 2, 3, 'Windows 10pro', '13th Gen Intel (R ) Core ™ I5-13400 2.50GHz', '16.0 GB', '237 GB', 'ETHERNET', 'ACTIVO'),
(173, 'LTE', 'CPU', 'Lenovo', 'M70S-01', 'MZ00L429', 'ITJMM-62013-5151-2024-02723', 2, 4, 'Windows 10pro', '13th Gen Intel (R ) Core ™ I5-13400 2.50GHz', '16.0 GB', '237 GB', 'ETHERNET', 'ACTIVO'),
(174, 'LTE', 'CPU', 'Lenovo', 'M70S-01', 'MZ00L3ZC', 'ITJMM-62013-5151-2024-02722', 3, 1, 'Windows 10pro', '13th Gen Intel (R ) Core ™ I5-13400 2.50GHz', '16.0 GB', '238 GB', 'ETHERNET', 'ACTIVO'),
(175, 'LTE', 'CPU', 'Lenovo', 'M70S-01', 'MZ00L3YL', 'ITJMM-62013-5151-2024-02721', 3, 2, 'Windows 10pro', '13th Gen Intel (R ) Core ™ I5-13400 2.50GHz', '16.0 GB', '239 GB', 'ETHERNET', 'ACTIVO'),
(176, 'LTE', 'CPU', 'Lenovo', 'M70S-01', 'MZ00L3YJ', 'ITJMM-62013-5151-2024-02720', 4, 3, 'Windows 10pro', '13th Gen Intel (R ) Core ™ I5-13400 2.50GHz', '16.0 GB', '240 GB', 'ETHERNET', 'ACTIVO'),
(177, 'LTE', 'CPU', 'Lenovo', 'M70S-01', 'MZ00L3ZY', 'ITJMM-62013-5151-2024-02719', 4, 4, 'Windows 10pro', '13th Gen Intel (R ) Core ™ I5-13400 2.50GHz', '16.0 GB', '241 GB', 'ETHERNET', 'ACTIVO'),
(178, 'LTE', 'CPU', 'Lenovo', 'M70S-01', 'MZ00L41Z', 'ITJMM-62013-5151-2024-02734', 5, 1, 'Windows 10pro', '13th Gen Intel (R ) Core ™ I5-13400 2.50GHz', '16.0 GB', '237 GB', 'ETHERNET', 'ACTIVO'),
(179, 'LTE', 'CPU', 'Lenovo', 'M70S-01', 'MZ00L40J', 'ITJMM-62013-5151-2024-02733', 5, 2, 'Windows 10pro', '13th Gen Intel (R ) Core ™ I5-13400 2.50GHz', '16.0 GB', '237 GB', 'ETHERNET', 'ACTIVO'),
(180, 'LTE', 'CPU', 'Lenovo', 'M70S-01', 'MZ00L413', 'ITJMM-62013-5151-2024-02732', 6, 3, 'Windows 10pro', '13th Gen Intel (R ) Core ™ I5-13400 2.50GHz', '16.0 GB', '237 GB', 'ETHERNET', 'ACTIVO'),
(181, 'LTE', 'CPU', 'Lenovo', 'M70S-01', 'MZ00L406', 'ITJMM-62013-5151-2024-02731', 6, 4, 'Windows 10pro', '13th Gen Intel (R ) Core ™ I5-13400 2.50GHz', '16.0 GB', '237 GB', 'ETHERNET', 'ACTIVO'),
(182, 'LTE', 'CPU', 'Lenovo', 'M70S-01', 'MZ00L408', 'ITJMM-62013-5151-2024-02730', 7, 1, 'Windows 10pro', '13th Gen Intel (R ) Core ™ I5-13400 2.50GHz', '16.0 GB', '237 GB', 'ETHERNET', 'ACTIVO'),
(183, 'LTE', 'CPU', 'Lenovo', 'M70S-01', 'MZ00L400', 'ITJMM-62013-5151-2024-02729', 7, 2, 'Windows 10pro', '13th Gen Intel (R ) Core ™ I5-13400 2.50GHz', '16.0 GB', '237 GB', 'ETHERNET', 'ACTIVO'),
(184, 'LTE', 'CPU', 'Lenovo', 'M70S-01', 'MZ00L40A', 'ITJMM-62013-5151-2024-02728', 8, 3, 'Windows 10pro', '13th Gen Intel (R ) Core ™ I5-13400 2.50GHz', '16.0 GB', '237 GB', 'ETHERNET', 'ACTIVO'),
(185, 'LTE', 'CPU', 'Lenovo', 'M70S-01', 'MZ00L42S', 'ITJMM-62013-5151-2024-02727', 8, 4, 'Windows 10pro', '13th Gen Intel (R ) Core ™ I5-13400 2.50GHz', '16.0 GB', '237 GB', 'ETHERNET', 'ACTIVO'),
(186, 'LTE', 'CPU', 'Lenovo', 'M70S-01', 'MZ00L42B', 'ITJMM-62013-5151-2024-02738', 9, 1, 'Windows 10pro', '13th Gen Intel (R ) Core ™ I5-13400 2.50GHz', '16.0 GB', '237 GB', 'ETHERNET', 'ACTIVO'),
(187, 'LTE', 'CPU', 'Lenovo', 'M70S-01', 'MZ00L41B', 'ITJMM-62013-5151-2024-02737', 9, 2, 'Windows 10pro', '13th Gen Intel (R ) Core ™ I5-13400 2.50GHz', '16.0 GB', '237 GB', 'ETHERNET', 'ACTIVO'),
(188, 'LTE', 'CPU', 'Lenovo', 'M70S-01', 'MZ00L41G', 'ITJMM-62013-5151-2024-02736', 10, 3, 'Windows 10pro', '13th Gen Intel (R ) Core ™ I5-13400 2.50GHz', '16.0 GB', '237 GB', 'ETHERNET', 'ACTIVO'),
(189, 'LTE', 'CPU', 'Lenovo', 'M70S-01', 'MZ00L41X', 'ITJMM-62013-5151-2024-02735', 10, 4, 'Windows 10pro', '13th Gen Intel (R ) Core ™ I5-13400 2.50GHz', '16.0 GB', '237 GB', 'ETHERNET', 'ACTIVO'),
(190, 'LTE', 'CPU', 'APPLE', 'NA', 'NA', 'NA', 11, 1, 'NA', 'NA', 'NA', 'NA', 'NA', 'INACTIVO'),
(191, 'LTE', 'CPU', 'APPLE', 'NA', 'NA', 'NA', 11, 2, 'NA', 'NA', 'NA', 'NA', 'NA', 'INACTIVO'),
(192, 'LTE', 'CPU', 'APPLE', 'NA', 'NA', 'NA', 12, 3, 'NA', 'NA', 'NA', 'NA', 'NA', 'INACTIVO'),
(193, 'LTE', 'CPU', 'APPLE', 'NA', 'NA', 'NA', 12, 4, 'NA', 'NA', 'NA', 'NA', 'NA', 'INACTIVO'),
(239, 'LTI', 'CPU', 'HP', 'HP COMPAC 6305 Small Ford Factor', 'MXL3390J3T', 'NA', 1, 1, 'Windows 10pro', 'AMD A4-5300B APU with Radeon ™ HD Graphics 3.40GHz', '4.00 GB', '465 GB', 'ETHERNET', 'ACTIVO'),
(240, 'LTI', 'CPU', 'HP', 'HP COMPAC 6305 Small Ford Factor', 'MXL3390J3J', 'NA', 2, 2, 'Windows 10pro', 'AMD A4-5300B APU with Radeon ™ HD Graphics 3.40GHz', '4.00 GB', '465 GB', 'ETHERNET', 'ACTIVO'),
(241, 'LTI', 'CPU', 'HP', 'HP COMPAC 6305 Small Ford Factor', 'MXL33515Z6', 'NA', 2, 3, 'Windows 10pro', 'AMD A4-5300B APU with Radeon ™ HD Graphics 3.40GHz', '4.00 GB', '465 GB', 'ETHERNET', 'ACTIVO'),
(242, 'LTI', 'CPU', 'HP', 'HP COMPAC 6305 Small Ford Factor', 'MXL335160M', 'NA', 3, 1, 'Windows 10pro', 'AMD A4-5300B APU with Radeon ™ HD Graphics 3.40GHz', '4.00 GB', '465 GB', 'ETHERNET', 'ACTIVO'),
(243, 'LTI', 'CPU', 'HP', 'HP COMPAC 6305 Small Ford Factor', 'MXL335160Q', 'ITJMM-62013-5150-00057', 3, 2, 'Windows 10pro', 'AMD A4-5300B APU with Radeon ™ HD Graphics 3.40GHz', '4.00 GB', '465 GB', 'ETHERNET', 'ACTIVO'),
(244, 'LTI', 'CPU', 'HP', 'HP COMPAC 6305 Small Ford Factor', 'MXL335160R', 'NA', 4, 3, 'Windows 10pro', 'AMD A4-5300B APU with Radeon ™ HD Graphics 3.40GHz', '4.00 GB', '465 GB', 'ETHERNET', 'ACTIVO'),
(245, 'LTI', 'CPU', 'HP', 'HP COMPAC 6305 Small Ford Factor', 'MXL335160Y', 'NA', 4, 4, 'Windows 10pro', 'AMD A4-5300B APU with Radeon ™ HD Graphics 3.40GHz', '4.00 GB', '465 GB', 'ETHERNET', 'ACTIVO'),
(246, 'LTI', 'CPU', 'HP', 'HP COMPAC 6305 Small Ford Factor', 'MXL3351615', 'NA', 5, 1, 'Windows 10pro', 'AMD A4-5300B APU with Radeon ™ HD Graphics 3.40GHz', '4.00 GB', '465 GB', 'ETHERNET', 'ACTIVO'),
(247, 'LTI', 'CPU', 'HP', 'HP COMPAC 6305 Small Ford Factor', 'MXL33515Z8', 'ITJMM-62013-5150-00023', 5, 2, 'Windows 10pro', 'AMD A4-5300B APU with Radeon ™ HD Graphics 3.40GHz', '4.00 GB', '465 GB', 'ETHERNET', 'ACTIVO'),
(248, 'LTI', 'CPU', 'HP', 'HP COMPAC 6305 Small Ford Factor', 'MXL33515ZT', 'ITJMM-62013-5150-00137', 6, 3, 'Windows 10pro', 'AMD A4-5300B APU with Radeon ™ HD Graphics 3.40GHz', '4.00 GB', '465 GB', 'ETHERNET', 'ACTIVO'),
(249, 'LTI', 'CPU', 'HP', 'HP COMPAC 6305 Small Ford Factor', 'MXL33515ZS', 'ITJMM-62013-5150-00019', 6, 4, 'Windows 10pro', 'AMD A4-5300B APU with Radeon ™ HD Graphics 3.40GHz', '4.00 GB', '465 GB', 'ETHERNET', 'ACTIVO'),
(250, 'LTI', 'CPU', 'HP', 'HP COMPAC 6305 Small Ford Factor', 'MXL335160H', 'NA', 7, 1, 'Windows 10pro', 'AMD A4-5300B APU with Radeon ™ HD Graphics 3.40GHz', '4.00 GB', '465 GB', 'ETHERNET', 'ACTIVO'),
(251, 'LTI', 'CPU', 'HP', 'HP COMPAC 6305 Small Ford Factor', 'MXL3351613', 'ITJMM-62013-5150-00192', 7, 2, 'Windows 10pro', 'AMD A4-5300B APU with Radeon ™ HD Graphics 3.40GHz', '4.00 GB', '465 GB', 'ETHERNET', 'ACTIVO'),
(252, 'LTI', 'CPU', 'HP', 'HP COMPAC 6305 Small Ford Factor', 'MXL33515ZR', 'NA', 8, 3, 'Windows 10pro', 'AMD A4-5300B APU with Radeon ™ HD Graphics 3.40GHz', '4.00 GB', '465 GB', 'ETHERNET', 'ACTIVO'),
(253, 'LTI', 'CPU', 'HP', 'HP COMPAC 6305 Small Ford Factor', 'MXL335160N', 'ITJMM-62013-5150-00092', 8, 4, 'Windows 10pro', 'AMD A4-5300B APU with Radeon ™ HD Graphics 3.40GHz', '4.00 GB', '465 GB', 'ETHERNET', 'ACTIVO'),
(254, 'LTI', 'CPU', 'HP', 'HP COMPAC 6305 Small Ford Factor', 'MXL335160D', 'ITJMM-62013-5150-00147', 9, 1, 'Windows 10pro', 'AMD A4-5300B APU with Radeon ™ HD Graphics 3.40GHz', '4.00 GB', '465 GB', 'ETHERNET', 'ACTIVO'),
(255, 'LTI', 'CPU', 'HP', 'HP COMPAC 6305 Small Ford Factor', 'MXL335161B', 'ITJMM-62013-5150-00104', 9, 2, 'Windows 10pro', 'AMD A4-5300B APU with Radeon ™ HD Graphics 3.40GHz', '4.00 GB', '465 GB', 'ETHERNET', 'ACTIVO'),
(256, 'LTI', 'CPU', 'HP', 'HP COMPAC 6305 Small Ford Factor', 'MXL33515ZW', 'NA', 10, 3, 'Windows 10pro', 'AMD A4-5300B APU with Radeon ™ HD Graphics 3.40GHz', '4.00 GB', '465 GB', 'ETHERNET', 'ACTIVO'),
(257, 'LTI', 'CPU', 'HP', 'HP COMPAC 6305 Small Ford Factor', 'MXL33515604', 'NA', 10, 4, 'Windows 10pro', 'AMD A4-5300B APU with Radeon ™ HD Graphics 3.40GHz', '4.00 GB', '465 GB', 'ETHERNET', 'ACTIVO'),
(258, 'LTI', 'CPU', 'HP', 'HP COMPAC 6305 Small Ford Factor', 'MXL33515ZA', 'NA', 11, 1, 'Windows 10pro', 'AMD A4-5300B APU with Radeon ™ HD Graphics 3.40GHz', '4.00 GB', '465 GB', 'ETHERNET', 'ACTIVO'),
(259, 'LTI', 'CPU', 'HP', 'HP COMPAC 6305 Small Ford Factor', 'MXL335165ZJ', 'ITJMM-62013-5150-00152', 11, 2, 'Windows 10pro', 'AMD A4-5300B APU with Radeon ™ HD Graphics 3.40GHz', '4.00 GB', '465 GB', 'ETHERNET', 'ACTIVO'),
(260, 'LTI', 'CPU', 'HP', 'HP COMPAC 6305 Small Ford Factor', 'MXL3351608', 'ITJMM-62013-5150-00128', 12, 3, 'Windows 10pro', 'AMD A4-5300B APU with Radeon ™ HD Graphics 3.40GHz', '4.00 GB', '465 GB', 'ETHERNET', 'ACTIVO'),
(261, 'LTI', 'CPU', 'HP', 'HP COMPAC 6305 Small Ford Factor', 'MXL335115ZL', 'NA', 12, 4, 'Windows 10pro', 'AMD A4-5300B APU with Radeon ™ HD Graphics 3.40GHz', '4.00 GB', '465 GB', 'ETHERNET', 'ACTIVO'),
(262, 'LTI', 'MONITOR', 'HP', 'HPLV 1911', '6CM3331T30', 'NA', 1, 1, 'NA', 'NA', 'NA', 'NA', 'NA', 'ACTIVO'),
(263, 'LTI', 'MONITOR', 'HP', 'HPLV 1911', '6CM3331T32', 'NA', 2, 2, 'NA', 'NA', 'NA', 'NA', 'NA', 'ACTIVO'),
(264, 'LTI', 'MONITOR', 'HP', 'HPLV 1911', '6CM3331T3N', 'NA', 2, 3, 'NA', 'NA', 'NA', 'NA', 'NA', 'ACTIVO'),
(265, 'LTI', 'MONITOR', 'HP', 'HPLV 1911', '6CM3331VSH', 'NA', 3, 1, 'NA', 'NA', 'NA', 'NA', 'NA', 'ACTIVO'),
(266, 'LTI', 'MONITOR', 'HP', 'HPLV 1911', '6CM3331VH7', 'NA', 3, 2, 'NA', 'NA', 'NA', 'NA', 'NA', 'ACTIVO'),
(267, 'LTI', 'MONITOR', 'HP', 'HPLV 1911', '6CM3331T3J', 'ITJMM-62013-5150-00006', 4, 3, 'NA', 'NA', 'NA', 'NA', 'NA', 'ACTIVO'),
(268, 'LTI', 'MONITOR', 'HP', 'HPLV 1911', '6CM3331TKT', 'ITJMM-62013-5150-00195', 4, 4, 'NA', 'NA', 'NA', 'NA', 'NA', 'ACTIVO'),
(269, 'LTI', 'MONITOR', 'HP', 'HPLV 1911', '6CM3331VGX', 'NA', 5, 1, 'NA', 'NA', 'NA', 'NA', 'NA', 'ACTIVO'),
(270, 'LTI', 'MONITOR', 'HP', 'HPLV 1911', '6CM3331T33', 'ITJMM-62013-5150-00024', 5, 2, 'NA', 'NA', 'NA', 'NA', 'NA', 'ACTIVO'),
(271, 'LTI', 'MONITOR', 'HP', 'HPLV 1911', '6CM3331T22', 'NA', 6, 3, 'NA', 'NA', 'NA', 'NA', 'NA', 'ACTIVO'),
(272, 'LTI', 'MONITOR', 'HP', 'HPLV 1911', '6CM3331T3S', 'ITJMM-62013-5150-00020', 6, 4, 'NA', 'NA', 'NA', 'NA', 'NA', 'ACTIVO'),
(273, 'LTI', 'MONITOR', 'HP', 'HPLV 1911', '6CM3331VHC', 'ITJMM-62013-5150-00022', 7, 1, 'NA', 'NA', 'NA', 'NA', 'NA', 'ACTIVO'),
(274, 'LTI', 'MONITOR', 'HP', 'HPLV 1911', '6CM3331VH3', 'ITJMM-62013-5150-00193', 7, 2, 'NA', 'NA', 'NA', 'NA', 'NA', 'ACTIVO'),
(275, 'LTI', 'MONITOR', 'HP', 'HPLV 1911', '6CM3331T2X', 'ITJMM-62013-5150-00047', 8, 3, 'NA', 'NA', 'NA', 'NA', 'NA', 'ACTIVO'),
(276, 'LTI', 'MONITOR', 'HP', 'HPLV 1911', '6CM3331T3C', 'ITJMM-62013-5150-00093', 8, 4, 'NA', 'NA', 'NA', 'NA', 'NA', 'ACTIVO'),
(277, 'LTI', 'MONITOR', 'HP', 'HPLV 1911', '6CM3331T3K', 'ITJMM-62013-5150-00148', 9, 1, 'NA', 'NA', 'NA', 'NA', 'NA', 'ACTIVO'),
(278, 'LTI', 'MONITOR', 'HP', 'HPLV 1911', '6CM3331VGZ', 'ITJMM-62013-5150-00101', 9, 2, 'NA', 'NA', 'NA', 'NA', 'NA', 'ACTIVO'),
(279, 'LTI', 'MONITOR', 'HP', 'HPLV 1911', '6CM3331T3P', 'NA', 10, 3, 'NA', 'NA', 'NA', 'NA', 'NA', 'ACTIVO'),
(280, 'LTI', 'MONITOR', 'HP', 'HPLV 1911', '6CM3331VH1', 'NA', 10, 4, 'NA', 'NA', 'NA', 'NA', 'NA', 'ACTIVO'),
(281, 'LTI', 'MONITOR', 'HP', 'HPLV 1911', '6CM3331W2T', 'NA', 11, 1, 'NA', 'NA', 'NA', 'NA', 'NA', 'ACTIVO'),
(282, 'LTI', 'MONITOR', 'HP', 'HPLV 1911', '6CM3331T2Y', 'ITJMM-62013-5150-00126', 11, 2, 'NA', 'NA', 'NA', 'NA', 'NA', 'ACTIVO'),
(283, 'LTI', 'MONITOR', 'HP', 'HPLV 1911', '6CM3331W2Q', 'ITJMM-62013-5150-00129', 12, 3, 'NA', 'NA', 'NA', 'NA', 'NA', 'ACTIVO'),
(284, 'LDS', 'CPU', 'Lenovo', 'M70S-01', 'MZ00L42D', 'ITJMM-62013-5151-2024-02702', 1, 1, 'Windows 10pro', '13th Gen Intel (R ) Core ™ I5-13400 2.50GHz', '16.0 GB', '237 GB', 'ETHERNET', 'ACTIVO'),
(285, 'LDS', 'CPU', 'Lenovo', 'M70S-01', 'MZ00L3Z2', 'ITJMM-62013-5151-2024-02701', 1, 2, 'Windows 10pro', '13th Gen Intel (R ) Core ™ I5-13400 2.50GHz', '16.0 GB', '237 GB', 'ETHERNET', 'ACTIVO'),
(286, 'LDS', 'CPU', 'Lenovo', 'M70S-01', 'MZ00L3YG', 'ITJMM-62013-5151-2024-02700', 2, 3, 'Windows 10pro', '13th Gen Intel (R ) Core ™ I5-13400 2.50GHz', '16.0 GB', '237 GB', 'ETHERNET', 'ACTIVO'),
(287, 'LDS', 'CPU', 'Lenovo', 'M70S-01', 'MZ00L43B', 'ITJMM-62013-5151-2024-02699', 2, 4, 'Windows 10pro', '13th Gen Intel (R ) Core ™ I5-13400 2.50GHz', '16.0 GB', '237 GB', 'ETHERNET', 'ACTIVO'),
(288, 'LDS', 'CPU', 'Lenovo', 'M70S-01', 'MZ00L3ZS', 'ITJMM-62013-5151-2024-02710', 5, 1, 'Windows 10pro', '13th Gen Intel (R ) Core ™ I5-13400 2.50GHz', '16.0 GB', '237 GB', 'ETHERNET', 'ACTIVO'),
(289, 'LDS', 'CPU', 'Lenovo', 'M70S-01', 'MZ00L4DV', 'ITJMM-62013-5151-2024-02709', 5, 2, 'Windows 10pro', '13th Gen Intel (R ) Core ™ I5-13400 2.50GHz', '16.0 GB', '237 GB', 'ETHERNET', 'ACTIVO'),
(290, 'LDS', 'CPU', 'Lenovo', 'M70S-01', 'MZ00L40X', 'ITJMM-62013-5151-2024-02708', 6, 3, 'Windows 10pro', '13th Gen Intel (R ) Core ™ I5-13400 2.50GHz', '16.0 GB', '237 GB', 'ETHERNET', 'ACTIVO'),
(291, 'LDS', 'CPU', 'Lenovo', 'M70S-01', 'MZ00L41K', 'ITJMM-62013-5151-2024-02707', 6, 4, 'Windows 10pro', '13th Gen Intel (R ) Core ™ I5-13400 2.50GHz', '16.0 GB', '237 GB', 'ETHERNET', 'ACTIVO'),
(292, 'LDS', 'CPU', 'Lenovo', 'M70S-01', 'MZ00L437', 'ITJMM-62013-5151-2024-02706', 7, 1, 'Windows 10pro', '13th Gen Intel (R ) Core ™ I5-13400 2.50GHz', '16.0 GB', '237 GB', 'ETHERNET', 'ACTIVO'),
(293, 'LDS', 'CPU', 'Lenovo', 'M70S-01', 'MZ00L427', 'ITJMM-62013-5151-2024-02705', 7, 2, 'Windows 10pro', '13th Gen Intel (R ) Core ™ I5-13400 2.50GHz', '16.0 GB', '237 GB', 'ETHERNET', 'ACTIVO'),
(294, 'LDS', 'CPU', 'Lenovo', 'M70S-01', 'MZ00L439', 'ITJMM-62013-5151-2024-02704', 8, 3, 'Windows 10pro', '13th Gen Intel (R ) Core ™ I5-13400 2.50GHz', '16.0 GB', '237 GB', 'ETHERNET', 'ACTIVO'),
(295, 'LDS', 'CPU', 'Lenovo', 'M70S-01', 'MZ00L42H', 'ITJMM-62013-5151-2024-02703', 8, 4, 'Windows 10pro', '13th Gen Intel (R ) Core ™ I5-13400 2.50GHz', '16.0 GB', '237 GB', 'ETHERNET', 'ACTIVO'),
(296, 'LDS', 'CPU', 'Lenovo', 'M70S-01', 'MZ00L3ZT', 'ITJMM-62013-5151-2024-02718', 9, 1, 'Windows 10pro', '13th Gen Intel (R ) Core ™ I5-13400 2.50GHz', '16.0 GB', '237 GB', 'ETHERNET', 'ACTIVO'),
(297, 'LDS', 'CPU', 'Lenovo', 'M70S-01', 'MZ00L3YX', 'ITJMM-62013-5151-2024-02717', 9, 2, 'Windows 10pro', '13th Gen Intel (R ) Core ™ I5-13400 2.50GHz', '16.0 GB', '237 GB', 'ETHERNET', 'ACTIVO'),
(298, 'LDS', 'CPU', 'Lenovo', 'M70S-01', 'MZ00L43T', 'ITJMM-62013-5151-2024-02716', 10, 3, 'Windows 10pro', '13th Gen Intel (R ) Core ™ I5-13400 2.50GHz', '16.0 GB', '237 GB', 'ETHERNET', 'ACTIVO'),
(299, 'LDS', 'CPU', 'Lenovo', 'M70S-01', 'MZ00L419', 'ITJMM-62013-5151-2024-02715', 10, 4, 'Windows 10pro', '13th Gen Intel (R ) Core ™ I5-13400 2.50GHz', '16.0 GB', '237 GB', 'ETHERNET', 'ACTIVO'),
(300, 'LDS', 'CPU', 'Lenovo', 'M70S-01', 'MZ00L41C', 'ITJMM-62013-5151-2024-02714', 11, 1, 'Windows 10pro', '13th Gen Intel (R ) Core ™ I5-13400 2.50GHz', '16.0 GB', '237 GB', 'ETHERNET', 'ACTIVO'),
(301, 'LDS', 'CPU', 'Lenovo', 'M70S-01', 'MZ00L40F', 'NA', 11, 2, 'Windows 10pro', '13th Gen Intel (R ) Core ™ I5-13400 2.50GHz', '16.0 GB', '237 GB', 'ETHERNET', 'ACTIVO'),
(302, 'LDS', 'CPU', 'Lenovo', 'M70S-01', 'MZ00L40S', 'ITJMM-62013-5151-2024-02712', 12, 3, 'Windows 10pro', '13th Gen Intel (R ) Core ™ I5-13400 2.50GHz', '16.0 GB', '237 GB', 'ETHERNET', 'ACTIVO'),
(303, 'LDS', 'CPU', 'Lenovo', 'M70S-01', 'MZ00L40Z', 'ITJMM-62013-5151-2024-02711', 12, 4, 'Windows 10pro', '13th Gen Intel (R ) Core ™ I5-13400 2.50GHz', '16.0 GB', '237 GB', 'ETHERNET', 'ACTIVO'),
(304, 'LDS', 'MONITOR', 'Lenovo', 'LENOVO C23238FE0', 'VNAA2R66', 'ITJMM-62013-5151-2024-02702', 1, 1, 'NA', 'NA', 'NA', 'NA', 'NA', 'ACTIVO'),
(305, 'LDS', 'MONITOR', 'Lenovo', 'LENOVO C23238FE0', 'VNAA2R5Y', 'ITJMM-62013-5151-2024-02701', 1, 2, 'NA', 'NA', 'NA', 'NA', 'NA', 'ACTIVO'),
(306, 'LDS', 'MONITOR', 'Lenovo', 'LENOVO C23238FE0', 'VNNA2R51', 'ITJMM-62013-5151-2024-02700', 2, 3, 'NA', 'NA', 'NA', 'NA', 'NA', 'ACTIVO'),
(307, 'LDS', 'MONITOR', 'Lenovo', 'LENOVO C23238FE0', 'VNNA2PYL', 'ITJMM-62013-5151-2024-02699', 2, 4, 'NA', 'NA', 'NA', 'NA', 'NA', 'ACTIVO'),
(308, 'LDS', 'MONITOR', 'Lenovo', 'LENOVO C23238FE0', 'VNNA1M7K', 'ITJMM-62013-5151-2024-02710', 5, 1, 'NA', 'NA', 'NA', 'NA', 'NA', 'ACTIVO'),
(309, 'LDS', 'MONITOR', 'Lenovo', 'LENOVO C23238FE0', 'VNNA2W55', 'ITJMM-62013-5151-2024-02709', 5, 2, 'NA', 'NA', 'NA', 'NA', 'NA', 'ACTIVO'),
(310, 'LDS', 'MONITOR', 'Lenovo', 'LENOVO C23238FE0', 'VNNA2R5C', 'ITJMM-62013-5151-2024-02708', 6, 3, 'NA', 'NA', 'NA', 'NA', 'NA', 'ACTIVO'),
(311, 'LDS', 'MONITOR', 'Lenovo', 'LENOVO C23238FE0', 'VNNA2R5T', 'ITJMM-62013-5151-2024-02707', 6, 4, 'NA', 'NA', 'NA', 'NA', 'NA', 'ACTIVO'),
(312, 'LDS', 'MONITOR', 'Lenovo', 'LENOVO C23238FE0', 'VNNA2R5V', 'ITJMM-62013-5151-2024-02706', 7, 1, 'NA', 'NA', 'NA', 'NA', 'NA', 'ACTIVO'),
(313, 'LDS', 'MONITOR', 'Lenovo', 'LENOVO C23238FE0', 'VNNA2W68', 'ITJMM-62013-5151-2024-02705', 7, 2, 'NA', 'NA', 'NA', 'NA', 'NA', 'ACTIVO'),
(314, 'LDS', 'MONITOR', 'Lenovo', 'LENOVO C23238FE0', 'VNNA2R68', 'ITJMM-62013-5151-2024-02704', 8, 3, 'NA', 'NA', 'NA', 'NA', 'NA', 'ACTIVO'),
(315, 'LDS', 'MONITOR', 'Lenovo', 'LENOVO C23238FE0', 'VNNA2R63', 'ITJMM-62013-5151-2024-02703', 8, 4, 'NA', 'NA', 'NA', 'NA', 'NA', 'ACTIVO'),
(316, 'LDS', 'MONITOR', 'Lenovo', 'LENOVO C23238FE0', 'VNNA1M86', 'ITJMM-62013-5151-2024-02718', 9, 1, 'NA', 'NA', 'NA', 'NA', 'NA', 'ACTIVO'),
(317, 'LDS', 'MONITOR', 'Lenovo', 'LENOVO C23238FE0', 'VNNA2WXK', 'ITJMM-62013-5151-2024-02717', 9, 2, 'NA', 'NA', 'NA', 'NA', 'NA', 'ACTIVO'),
(318, 'LDS', 'MONITOR', 'Lenovo', 'LENOVO C23238FE0', 'VNNA1M8N', 'ITJMM-62013-5151-2024-02716', 10, 3, 'NA', 'NA', 'NA', 'NA', 'NA', 'ACTIVO'),
(319, 'LDS', 'MONITOR', 'Lenovo', 'LENOVO C23238FE0', 'VNNA2N7N', 'ITJMM-62013-5151-2024-02715', 10, 4, 'NA', 'NA', 'NA', 'NA', 'NA', 'ACTIVO'),
(320, 'LDS', 'MONITOR', 'Lenovo', 'LENOVO C23238FE0', 'VNNA2WTK', 'ITJMM-62013-5151-2024-02714', 11, 1, 'NA', 'NA', 'NA', 'NA', 'NA', 'ACTIVO'),
(321, 'LDS', 'MONITOR', 'Lenovo', 'LENOVO C23238FE0', 'VNNA2MVC', 'NA', 11, 2, 'NA', 'NA', 'NA', 'NA', 'NA', 'ACTIVO'),
(322, 'LDS', 'MONITOR', 'Lenovo', 'LENOVO C23238FE0', 'VNNA2R5X', 'ITJMM-62013-5151-2024-02712', 12, 3, 'NA', 'NA', 'NA', 'NA', 'NA', 'ACTIVO'),
(323, 'LDS', 'MONITOR', 'Lenovo', 'LENOVO C23238FE0', 'VNNA2W6A', 'ITJMM-62013-5151-2024-02711', 12, 4, 'NA', 'NA', 'NA', 'NA', 'NA', 'ACTIVO'),
(324, 'LIA', 'MONITOR', 'HP', 'HPP24VG5FHD', 'CNC33121XV', 'ITJMM-62013-5150-02633', 1, 1, 'NA', 'NA', 'NA', 'NA', 'NA', 'ACTIVO'),
(325, 'LIA', 'MONITOR', 'HP', 'HPP24VG5FHD', 'CNC3321FCW', 'ITJMM-62013-5150-02635', 1, 2, 'NA', 'NA', 'NA', 'NA', 'NA', 'ACTIVO'),
(326, 'LIA', 'MONITOR', 'HP', 'HPP24VG5FHD', 'CNC331226K', 'ITJMM-62013-5150-02636', 2, 3, 'NA', 'NA', 'NA', 'NA', 'NA', 'ACTIVO'),
(327, 'LIA', 'MONITOR', 'HP', 'HPP24VG5FHD', 'CNC3312272', 'ITJMM-62013-5150-02638', 2, 4, 'NA', 'NA', 'NA', 'NA', 'NA', 'ACTIVO'),
(328, 'LIA', 'MONITOR', 'HP', 'HPP24VG5FHD', 'CNC331225V', 'ITJMM-62013-5150-02637', 4, 3, 'NA', 'NA', 'NA', 'NA', 'NA', 'ACTIVO'),
(329, 'LIA', 'MONITOR', 'HP', 'HPP24VG5FHD', 'CNC3312263', 'ITJMM-62013-5150-02639', 4, 4, 'NA', 'NA', 'NA', 'NA', 'NA', 'ACTIVO'),
(330, 'LIA', 'MONITOR', 'HP', 'HPP24VG5FHD', 'CNC331226W', 'ITJMM-62013-5150-02617', 5, 1, 'NA', 'NA', 'NA', 'NA', 'NA', 'ACTIVO'),
(331, 'LIA', 'MONITOR', 'HP', 'HPP24VG5FHD', 'CNC3312275', 'ITJMM-62013-5150-02642', 5, 2, 'NA', 'NA', 'NA', 'NA', 'NA', 'ACTIVO'),
(332, 'LIA', 'MONITOR', 'HP', 'HPP24VG5FHD', 'CNC3321FD2', 'ITJMM-62013-5150-02614', 6, 3, 'NA', 'NA', 'NA', 'NA', 'NA', 'ACTIVO'),
(333, 'LIA', 'MONITOR', 'HP', 'HPP24VG5FHD', 'CNC33121XS', 'ITJMM-62013-5150-02643', 6, 4, 'NA', 'NA', 'NA', 'NA', 'NA', 'ACTIVO'),
(334, 'LIA', 'MONITOR', 'HP', 'HPP24VG5FHD', 'CNC3312274', 'ITJMM-62013-5150-02616', 8, 3, 'NA', 'NA', 'NA', 'NA', 'NA', 'ACTIVO'),
(335, 'LIA', 'MONITOR', 'HP', 'HPP24VG5FHD', 'CNC331225H', 'ITJMM-62013-5150-02615', 8, 4, 'NA', 'NA', 'NA', 'NA', 'NA', 'ACTIVO'),
(336, 'LIA', 'MONITOR', 'HP', 'HPP24VG5FHD', 'CNC331226C', 'ITJMM-62013-5150-02628', 9, 1, 'NA', 'NA', 'NA', 'NA', 'NA', 'ACTIVO'),
(337, 'LIA', 'MONITOR', 'HP', 'HPP24VG5FHD', 'CNC3321FDC', 'ITJMM-62013-5150-02627', 9, 2, 'NA', 'NA', 'NA', 'NA', 'NA', 'ACTIVO'),
(338, 'LIA', 'MONITOR', 'HP', 'HPP24VG5FHD', 'CNC3321FDG', 'ITJMM-62013-5150-02626', 10, 3, 'NA', 'NA', 'NA', 'NA', 'NA', 'ACTIVO'),
(339, 'LIA', 'MONITOR', 'HP', 'HPP24VG5FHD', 'CNC331225W', 'ITJMM-62013-5150-02619', 10, 4, 'NA', 'NA', 'NA', 'NA', 'NA', 'ACTIVO'),
(340, 'LIA', 'MONITOR', 'HP', 'HPP24VG5FHD', 'CNC331226N', 'ITJMM-62013-5150-02623', 12, 3, 'NA', 'NA', 'NA', 'NA', 'NA', 'ACTIVO'),
(341, 'LIA', 'MONITOR', 'HP', 'HPP24VG5FHD', 'CNC3321FD0', 'ITJMM-62013-5150-02624', 12, 4, 'NA', 'NA', 'NA', 'NA', 'NA', 'ACTIVO'),
(342, 'LTE', 'MONITOR', 'Lenovo', 'LENOVO C23238FE0', 'VNAA2WXF', 'ITJMM-62013-5151-2024-02726', 1, 1, 'NA', 'NA', 'NA', 'NA', 'NA', 'ACTIVO'),
(343, 'LTE', 'MONITOR', 'Lenovo', 'LENOVO C23238FE0', 'VNAA2WX1', 'ITJMM-62013-5151-2024-02725', 1, 2, 'NA', 'NA', 'NA', 'NA', 'NA', 'ACTIVO'),
(344, 'LTE', 'MONITOR', 'Lenovo', 'LENOVO C23238FE0', 'VNNA2WWY', 'ITJMM-62013-5151-2024-02724', 2, 3, 'NA', 'NA', 'NA', 'NA', 'NA', 'ACTIVO'),
(345, 'LTE', 'MONITOR', 'Lenovo', 'LENOVO C23238FE0', 'VNNA2WX2', 'ITJMM-62013-5151-2024-02723', 2, 4, 'NA', 'NA', 'NA', 'NA', 'NA', 'ACTIVO'),
(346, 'LTE', 'MONITOR', 'Lenovo', 'LENOVO C23238FE1', 'VNNA2X29', 'ITJMM-62013-5151-2024-02722', 3, 1, 'NA', 'NA', 'NA', 'NA', 'NA', 'ACTIVO'),
(347, 'LTE', 'MONITOR', 'Lenovo', 'LENOVO C23238FE2', 'VNNA2WVZ', 'ITJMM-62013-5151-2024-02721', 3, 2, 'NA', 'NA', 'NA', 'NA', 'NA', 'ACTIVO'),
(348, 'LTE', 'MONITOR', 'Lenovo', 'LENOVO C23238FE3', 'VNNA2X2W', 'ITJMM-62013-5151-2024-02720', 4, 3, 'NA', 'NA', 'NA', 'NA', 'NA', 'ACTIVO'),
(349, 'LTE', 'MONITOR', 'Lenovo', 'LENOVO C23238FE4', 'VNNA2R6R', 'ITJMM-62013-5151-2024-02719', 4, 4, 'NA', 'NA', 'NA', 'NA', 'NA', 'ACTIVO'),
(350, 'LTE', 'MONITOR', 'Lenovo', 'LENOVO C23238FE0', 'VNNA2WV1', 'ITJMM-62013-5151-2024-02734', 5, 1, 'NA', 'NA', 'NA', 'NA', 'NA', 'ACTIVO'),
(351, 'LTE', 'MONITOR', 'Lenovo', 'LENOVO C23238FE0', 'VNNA2WTY', 'ITJMM-62013-5151-2024-02733', 5, 2, 'NA', 'NA', 'NA', 'NA', 'NA', 'ACTIVO'),
(352, 'LTE', 'MONITOR', 'Lenovo', 'LENOVO C23238FE0', 'VNNA2WTT', 'ITJMM-62013-5151-2024-02732', 6, 3, 'NA', 'NA', 'NA', 'NA', 'NA', 'ACTIVO'),
(353, 'LTE', 'MONITOR', 'Lenovo', 'LENOVO C23238FE0', 'VNNA2WTL', 'ITJMM-62013-5151-2024-02731', 6, 4, 'NA', 'NA', 'NA', 'NA', 'NA', 'ACTIVO'),
(354, 'LTE', 'MONITOR', 'Lenovo', 'LENOVO C23238FE0', 'VNNA2WTR', 'ITJMM-62013-5151-2024-02730', 7, 1, 'NA', 'NA', 'NA', 'NA', 'NA', 'ACTIVO'),
(355, 'LTE', 'MONITOR', 'Lenovo', 'LENOVO C23238FE0', 'VNNA2WTN', 'ITJMM-62013-5151-2024-02729', 7, 2, 'NA', 'NA', 'NA', 'NA', 'NA', 'ACTIVO'),
(356, 'LTE', 'MONITOR', 'Lenovo', 'LENOVO C23238FE0', 'VNNA2WTZ', 'ITJMM-62013-5151-2024-02728', 8, 3, 'NA', 'NA', 'NA', 'NA', 'NA', 'ACTIVO'),
(357, 'LTE', 'MONITOR', 'Lenovo', 'LENOVO C23238FE0', 'VNNA2WVY', 'ITJMM-62013-5151-2024-02727', 8, 4, 'NA', 'NA', 'NA', 'NA', 'NA', 'ACTIVO'),
(358, 'LTE', 'MONITOR', 'Lenovo', 'LENOVO C23238FE0', 'VNNA2WVA', 'ITJMM-62013-5151-2024-02738', 9, 1, 'NA', 'NA', 'NA', 'NA', 'NA', 'ACTIVO'),
(359, 'LTE', 'MONITOR', 'Lenovo', 'LENOVO C23238FE0', 'VNNA2WTX', 'ITJMM-62013-5151-2024-02737', 9, 2, 'NA', 'NA', 'NA', 'NA', 'NA', 'ACTIVO'),
(360, 'LTE', 'MONITOR', 'Lenovo', 'LENOVO C23238FE0', 'VNNA2WVL', 'ITJMM-62013-5151-2024-02736', 10, 3, 'NA', 'NA', 'NA', 'NA', 'NA', 'ACTIVO'),
(361, 'LTE', 'MONITOR', 'Lenovo', 'LENOVO C23238FE0', 'VNNA2WVB', 'ITJMM-62013-5151-2024-02735', 10, 4, 'NA', 'NA', 'NA', 'NA', 'NA', 'ACTIVO'),
(362, 'LTE', 'MONITOR', 'APPLE', 'NA', 'NA', 'NA', 11, 1, 'NA', 'NA', 'NA', 'NA', 'NA', 'INACTIVO'),
(363, 'LTE', 'MONITOR', 'APPLE', 'NA', 'NA', 'NA', 11, 2, 'NA', 'NA', 'NA', 'NA', 'NA', 'INACTIVO'),
(364, 'LTE', 'MONITOR', 'APPLE', 'NA', 'NA', 'NA', 12, 3, 'NA', 'NA', 'NA', 'NA', 'NA', 'INACTIVO'),
(365, 'LTE', 'MONITOR', 'APPLE', 'NA', 'NA', 'NA', 12, 4, 'NA', 'NA', 'NA', 'NA', 'NA', 'INACTIVO'),
(366, 'LTI', 'Monitor', 'HP', 'HPLV 1911', '6CM3331VGT', 'ITJMM-62013-5150-00087', 12, 4, 'NA', 'NA', 'NA', 'NA', 'NA', 'ACTIVO'),
(367, 'PRU', 'HP', 'CPU', 'HP EliteDesk 800 G1', 'SN-CPU-PRU01', 'ITJMM-PRU-0001', 1, 1, 'Windows 10 Pro', 'Intel Core i5-4570', '8GB', '500GB', 'ETHERNET', 'ACTIVO'),
(368, 'PRU', 'HP', 'MONITOR', 'HP LV1911', 'SN-MON-PRU01', 'ITJMM-PRU-0002', 1, 2, 'NA', 'NA', 'NA', 'NA', 'NA', 'ACTIVO');

-- --------------------------------------------------------

--
-- Estructura de tabla para la tabla `reportes`
--

CREATE TABLE `reportes` (
  `ID_Reporte` int NOT NULL,
  `id_computadora` int NOT NULL,
  `Problema` varchar(100) NOT NULL,
  `Descripcion_Problema` varchar(255) DEFAULT NULL,
  `Estatus` enum('Pendiente','En Revision','Completado') NOT NULL,
  `id_tecnico` int DEFAULT NULL,
  `id_reportante` int NOT NULL,
  `Prioridad` int NOT NULL
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_0900_ai_ci;

--
-- Volcado de datos para la tabla `reportes`
--

INSERT INTO `reportes` (`ID_Reporte`, `id_computadora`, `Problema`, `Descripcion_Problema`, `Estatus`, `id_tecnico`, `id_reportante`, `Prioridad`) VALUES
(1, 1, 'Falla de software', 'No enciende correctamente', 'Completado', 1, 2, 3),
(7, 1, 'Sin periféricos', 'mouse cortado', 'Completado', 5, 4, 4),
(8, 2, 'Falla de software', 'no inicia windous', 'Completado', 9, 4, 2),
(9, 3, 'Falla de software', 'bla bla bla', 'Completado', 1, 2, 1),
(10, 4, 'Sin periféricos', 'no tiene ni teclado ni mouse', 'Completado', 5, 2, 4),
(11, 5, 'No enciende', 'no enciende mi pc', 'Completado', 7, 2, 3),
(12, 6, 'No enciende', 'no prende ni nada y sí está conectada', 'Completado', 9, 2, 1),
(13, 7, 'Sin periféricos', 'no tiene nada', 'Completado', 9, 2, 1),
(14, 8, 'Falla de software', 'bla bla bla', 'Completado', 1, 2, 1),
(15, 3, 'No enciende', 'estaba usando la computadora en la clase de redes y un compañero me la desconecto y eso causo que se apagara y ya no quiere prender, aunque la conecte', 'Completado', 13, 2, 4),
(20, 1, 'No enciende', 'no enciente la compu, si esta conectada y todo pero nada', 'Completado', 15, 2, 1),
(21, 31, 'Líneas verticales u horizontales', 'le pegue por accidente con mi mochila y ahora esta asi', 'Completado', 13, 16, 3),
(22, 1, 'Se apaga repentinamente', 'sandundwadawdasd', 'Completado', 13, 16, 3),
(23, 5, 'No enciende', 'aSDWASDWA', 'Completado', 13, 24, 4),
(24, 32, 'Líneas verticales u horizontales', 'asdawdwada', 'Completado', 15, 25, 4),
(42, 259, 'Se apaga repentinamente', 'asdwas', 'Completado', 15, 14, 3),
(43, 84, 'Ruidos extraños (clicks, zumbidos)', 'LA laptop suena como turbina de avión', 'Completado', 15, 15, 3),
(44, 1, 'Se apaga repentinamente', 'sidnjowma', 'Completado', 15, 27, 3),
(45, 1, 'No enciende', 'dasdwa', 'Completado', 15, 2, 4),
(46, 170, 'No arranca el sistema operativo', 'asdwa', 'Pendiente', NULL, 28, 1);

-- --------------------------------------------------------

--
-- Estructura de tabla para la tabla `seguimiento_reportes`
--

CREATE TABLE `seguimiento_reportes` (
  `id` int NOT NULL,
  `id_reporte` int NOT NULL,
  `fecha_reporte` date NOT NULL,
  `fecha_prioridad` date DEFAULT NULL,
  `fecha_asignacion` date DEFAULT NULL,
  `fecha_reparacion` date DEFAULT NULL,
  `fecha_finalizacion` date DEFAULT NULL,
  `tecnico_asignado` varchar(100) DEFAULT NULL
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_0900_ai_ci;

--
-- Volcado de datos para la tabla `seguimiento_reportes`
--

INSERT INTO `seguimiento_reportes` (`id`, `id_reporte`, `fecha_reporte`, `fecha_prioridad`, `fecha_asignacion`, `fecha_reparacion`, `fecha_finalizacion`, `tecnico_asignado`) VALUES
(1, 1, '2025-05-29', '2025-05-29', '2025-05-29', '2025-05-29', '2025-05-29', 'Gerry'),
(2, 11, '2025-05-12', '2025-05-12', '2025-05-14', '2025-05-16', '2025-05-19', 'ANDONAEGUI PARRA AKARY GEORGINA'),
(3, 12, '2025-05-29', '2025-05-29', '2025-05-29', '2025-05-29', '2025-05-29', 'Salvador Badillo Gutierrez'),
(4, 13, '2025-05-29', '2025-05-29', '2025-05-29', '2025-05-29', '2025-05-29', 'Salvador Badillo Gutierrez'),
(5, 9, '2025-05-29', '2025-05-29', '2025-05-29', '2025-05-29', '2025-05-29', 'Gerry'),
(6, 14, '2025-05-29', '2025-05-29', '2025-05-29', '2025-05-29', '2025-05-29', 'Gerry'),
(7, 15, '2025-05-29', '2025-05-29', '2025-05-29', '2025-05-29', '2025-05-29', 'Jesus J'),
(12, 20, '2025-05-31', '2025-05-31', '2025-05-31', '2025-05-31', '2025-05-31', 'Erne F'),
(13, 21, '2025-05-31', '2025-05-31', '2025-05-31', '2025-05-31', '2025-05-31', 'Jesus J'),
(14, 22, '2025-05-31', '2025-05-31', '2025-05-31', '2025-05-31', '2025-06-02', 'Jesus J'),
(15, 23, '2025-05-31', '2025-05-31', '2025-05-31', '2025-05-31', '2025-06-02', 'Jesus J'),
(16, 24, '2025-05-31', '2025-05-31', '2025-05-31', '2025-05-31', '2025-05-31', 'Erne F'),
(18, 42, '2025-06-02', '2025-06-02', '2025-06-02', '2025-06-02', '2025-06-02', 'Erne F'),
(19, 43, '2025-06-02', '2025-06-02', '2025-06-02', '2025-06-02', '2025-06-02', 'Erne F'),
(20, 44, '2025-06-02', '2025-06-02', '2025-06-02', '2025-06-02', '2025-06-02', 'Erne F'),
(21, 45, '2025-06-03', '2025-06-03', '2025-06-03', '2025-06-03', '2025-06-03', 'Erne F'),
(22, 46, '2025-06-03', '2025-06-03', NULL, NULL, NULL, NULL);

-- --------------------------------------------------------

--
-- Estructura de tabla para la tabla `usuarios`
--

CREATE TABLE `usuarios` (
  `idusuarios` int NOT NULL,
  `Nombre` varchar(255) DEFAULT NULL,
  `Correo` varchar(50) NOT NULL,
  `Numero_Empleado` varchar(256) NOT NULL,
  `Puesto` enum('Tecnico Mantenimiento','Jefe Carrera','Jefe Mantenimiento','Laboratorista','Alumno','Profesor') NOT NULL
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_0900_ai_ci;

--
-- Volcado de datos para la tabla `usuarios`
--

INSERT INTO `usuarios` (`idusuarios`, `Nombre`, `Correo`, `Numero_Empleado`, `Puesto`) VALUES
(1, 'Gerry', 'gerry@example.com', '1001', 'Tecnico Mantenimiento'),
(2, 'Manuel', 'manuel@example.com', '1002', 'Jefe Carrera'),
(3, 'Yair', 'yair@example.com', '1003', 'Tecnico Mantenimiento'),
(4, 'Erick', 'erick@zapopan.tecmm.edu.mx', '01234', 'Jefe Mantenimiento'),
(5, 'Yair Yeroboam Jashar Cerda Ibarra', 'za19011328@zapopan.tecmm.edu.mx', '1357', 'Tecnico Mantenimiento'),
(7, 'ANDONAEGUI PARRA AKARY GEORGINA', 'za19012118@zapopan.tecmm.edu.mx', '1256', 'Tecnico Mantenimiento'),
(9, 'Salvador Badillo Gutierrez', 'salvador.badillo@zapopan.tecmm.edu.mx', '124578', 'Tecnico Mantenimiento'),
(11, 'ERICK DE LA TORRE MORALES', 'erik.delatorre@zapopan.tecmm.edu.mx', '123789', 'Tecnico Mantenimiento'),
(12, 'Ernesto Flores', 'zap20011022@zapopan.tecmm.edu.mx', '1111', 'Jefe Mantenimiento'),
(13, 'Jesus J', 'JesusJ@gmail.com', '1113', 'Tecnico Mantenimiento'),
(14, 'Mara M', 'MaraM@gmail.com', '1116', 'Laboratorista'),
(15, 'Erne F', 'zap0729@zapopan.tecmm.edu.mx', '1213', 'Tecnico Mantenimiento'),
(16, 'Fabian Jared', 'ernefn.i@gmail.com', '20011022', 'Alumno'),
(24, 'juantio', 'jn@gmail.com', '209012', 'Alumno'),
(25, 'aviña', 'avi@gmail.com', '123213', 'Alumno'),
(26, 'Jesus M', 'yisus@gmail.com', '1414', 'Alumno'),
(27, 'Aviña M', 'Pavi@gmail.com', '1010', 'Profesor'),
(28, 'Jesus P', 'yP@gmail.com', '1414', 'Alumno');

--
-- Índices para tablas volcadas
--

--
-- Indices de la tabla `computadoras`
--
ALTER TABLE `computadoras`
  ADD PRIMARY KEY (`ID`);

--
-- Indices de la tabla `reportes`
--
ALTER TABLE `reportes`
  ADD PRIMARY KEY (`ID_Reporte`),
  ADD KEY `id_computadora` (`id_computadora`),
  ADD KEY `id_tecnico` (`id_tecnico`),
  ADD KEY `id_reportante` (`id_reportante`);

--
-- Indices de la tabla `seguimiento_reportes`
--
ALTER TABLE `seguimiento_reportes`
  ADD PRIMARY KEY (`id`),
  ADD KEY `id_reporte` (`id_reporte`);

--
-- Indices de la tabla `usuarios`
--
ALTER TABLE `usuarios`
  ADD PRIMARY KEY (`idusuarios`),
  ADD UNIQUE KEY `uc_correo` (`Correo`),
  ADD UNIQUE KEY `uc_usuario` (`Nombre`);

--
-- AUTO_INCREMENT de las tablas volcadas
--

--
-- AUTO_INCREMENT de la tabla `computadoras`
--
ALTER TABLE `computadoras`
  MODIFY `ID` int NOT NULL AUTO_INCREMENT, AUTO_INCREMENT=369;

--
-- AUTO_INCREMENT de la tabla `reportes`
--
ALTER TABLE `reportes`
  MODIFY `ID_Reporte` int NOT NULL AUTO_INCREMENT, AUTO_INCREMENT=47;

--
-- AUTO_INCREMENT de la tabla `seguimiento_reportes`
--
ALTER TABLE `seguimiento_reportes`
  MODIFY `id` int NOT NULL AUTO_INCREMENT, AUTO_INCREMENT=23;

--
-- AUTO_INCREMENT de la tabla `usuarios`
--
ALTER TABLE `usuarios`
  MODIFY `idusuarios` int NOT NULL AUTO_INCREMENT, AUTO_INCREMENT=29;

--
-- Restricciones para tablas volcadas
--

--
-- Filtros para la tabla `reportes`
--
ALTER TABLE `reportes`
  ADD CONSTRAINT `reportes_ibfk_1` FOREIGN KEY (`id_computadora`) REFERENCES `computadoras` (`ID`) ON DELETE CASCADE,
  ADD CONSTRAINT `reportes_ibfk_2` FOREIGN KEY (`id_tecnico`) REFERENCES `usuarios` (`idusuarios`),
  ADD CONSTRAINT `reportes_ibfk_3` FOREIGN KEY (`id_reportante`) REFERENCES `usuarios` (`idusuarios`);

--
-- Filtros para la tabla `seguimiento_reportes`
--
ALTER TABLE `seguimiento_reportes`
  ADD CONSTRAINT `seguimiento_reportes_ibfk_1` FOREIGN KEY (`id_reporte`) REFERENCES `reportes` (`ID_Reporte`) ON DELETE CASCADE;
COMMIT;

/*!40101 SET CHARACTER_SET_CLIENT=@OLD_CHARACTER_SET_CLIENT */;
/*!40101 SET CHARACTER_SET_RESULTS=@OLD_CHARACTER_SET_RESULTS */;
/*!40101 SET COLLATION_CONNECTION=@OLD_COLLATION_CONNECTION */;
