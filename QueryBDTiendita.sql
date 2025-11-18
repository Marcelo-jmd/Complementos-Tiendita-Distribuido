-- phpMyAdmin SQL Dump
-- version 5.2.1
-- https://www.phpmyadmin.net/
--
-- Servidor: 127.0.0.1
-- Tiempo de generación: 18-11-2025 a las 02:39:58
-- Versión del servidor: 10.4.32-MariaDB
-- Versión de PHP: 8.0.30

SET SQL_MODE = "NO_AUTO_VALUE_ON_ZERO";
START TRANSACTION;
SET time_zone = "+00:00";


/*!40101 SET @OLD_CHARACTER_SET_CLIENT=@@CHARACTER_SET_CLIENT */;
/*!40101 SET @OLD_CHARACTER_SET_RESULTS=@@CHARACTER_SET_RESULTS */;
/*!40101 SET @OLD_COLLATION_CONNECTION=@@COLLATION_CONNECTION */;
/*!40101 SET NAMES utf8mb4 */;

--
-- Base de datos: `sesion07`
--

-- --------------------------------------------------------

--
-- Estructura de tabla para la tabla `altusuario`
--

CREATE TABLE `altusuario` (
  `codUsuario` varchar(1000) NOT NULL,
  `Fec_Creacion` varchar(20) NOT NULL,
  `Fec_Eiminacion` varchar(20) NOT NULL,
  `Fec_Modificacion` varchar(20) NOT NULL,
  `Fec_UltimoAcceso` varchar(20) NOT NULL,
  `Hor_Creacion` varchar(20) NOT NULL,
  `Hor_UltimoAcceso` varchar(20) NOT NULL,
  `Hor_Eliminacion` varchar(20) NOT NULL,
  `Hor_Modificacion` varchar(20) NOT NULL
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_general_ci;

--
-- Volcado de datos para la tabla `altusuario`
--

INSERT INTO `altusuario` (`codUsuario`, `Fec_Creacion`, `Fec_Eiminacion`, `Fec_Modificacion`, `Fec_UltimoAcceso`, `Hor_Creacion`, `Hor_UltimoAcceso`, `Hor_Eliminacion`, `Hor_Modificacion`) VALUES
('PriUser001', '', '', '', '2025-11-17', '', '20:21:24', '', '');

-- --------------------------------------------------------

--
-- Estructura de tabla para la tabla `catusuario`
--

CREATE TABLE `catusuario` (
  `codUsuario` varchar(20) NOT NULL,
  `Permisos` varchar(100) NOT NULL DEFAULT 'Usuario nomal',
  `Estados` varchar(100) NOT NULL,
  `EnLinea` int(11) NOT NULL,
  `Num_Ingresos` int(11) NOT NULL
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_general_ci;

--
-- Volcado de datos para la tabla `catusuario`
--

INSERT INTO `catusuario` (`codUsuario`, `Permisos`, `Estados`, `EnLinea`, `Num_Ingresos`) VALUES
('PriUser001', 'Administrador', 'Activo', 1, 93);

-- --------------------------------------------------------

--
-- Estructura de tabla para la tabla `cliente`
--

CREATE TABLE `cliente` (
  `idCliente` varchar(6) DEFAULT NULL,
  `apellidos` varchar(50) DEFAULT NULL,
  `nombres` varchar(50) DEFAULT NULL,
  `direccion` varchar(100) DEFAULT NULL,
  `DNI` varchar(8) DEFAULT NULL,
  `telefono` varchar(11) DEFAULT NULL,
  `movil` varchar(11) DEFAULT NULL
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_general_ci;

--
-- Volcado de datos para la tabla `cliente`
--

INSERT INTO `cliente` (`idCliente`, `apellidos`, `nombres`, `direccion`, `DNI`, `telefono`, `movil`) VALUES
('CLI002', 'Diaz', 'Jorge', 'Av. Uva, Surco', '5432345', '999999988', '5555544'),
('CLI003', 'Diaz', 'Marcelo', 'Av. Paseo de la República 8831 B 402, Surco', '21451453', '999999991', '8855554');

-- --------------------------------------------------------

--
-- Estructura de tabla para la tabla `datosusuarios`
--

CREATE TABLE `datosusuarios` (
  `codUsuario` varchar(1000) NOT NULL,
  `usuario` varchar(100) NOT NULL,
  `password` varchar(100) NOT NULL,
  `nombres` varchar(100) NOT NULL,
  `apellidos` varchar(100) NOT NULL,
  `email` varchar(100) NOT NULL
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_general_ci;

--
-- Volcado de datos para la tabla `datosusuarios`
--

INSERT INTO `datosusuarios` (`codUsuario`, `usuario`, `password`, `nombres`, `apellidos`, `email`) VALUES
('PriUser001', 'admin', 'Hik12345', 'Ivan Anthony', 'Martinez Castillo', 'admin@gmail.com');

-- --------------------------------------------------------

--
-- Estructura de tabla para la tabla `detalle_pedido`
--

CREATE TABLE `detalle_pedido` (
  `idDetalle` int(11) NOT NULL,
  `idPedido` varchar(10) DEFAULT NULL,
  `idProducto` varchar(20) DEFAULT NULL,
  `cantidad` int(11) DEFAULT NULL,
  `precioUnitario` decimal(10,2) DEFAULT NULL,
  `igv` decimal(10,2) DEFAULT NULL,
  `subtotal` decimal(10,2) DEFAULT NULL
) ENGINE=MyISAM DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_general_ci;

-- --------------------------------------------------------

--
-- Estructura de tabla para la tabla `pedido`
--

CREATE TABLE `pedido` (
  `idPedido` int(11) NOT NULL,
  `idCliente` varchar(6) DEFAULT NULL,
  `fechaPedido` date DEFAULT NULL,
  `montoTotal` decimal(10,2) DEFAULT NULL,
  `estado` varchar(20) DEFAULT NULL
) ENGINE=MyISAM DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_general_ci;

--
-- Volcado de datos para la tabla `pedido`
--

INSERT INTO `pedido` (`idPedido`, `idCliente`, `fechaPedido`, `montoTotal`, `estado`) VALUES
(1, 'CLI003', '2025-11-17', 10.03, 'Pendiente');

-- --------------------------------------------------------

--
-- Estructura de tabla para la tabla `producto`
--

CREATE TABLE `producto` (
  `idProducto` varchar(20) NOT NULL,
  `nombre` varchar(20) NOT NULL,
  `cantidad` varchar(20) NOT NULL,
  `precio` varchar(20) NOT NULL
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_general_ci;

--
-- Volcado de datos para la tabla `producto`
--

INSERT INTO `producto` (`idProducto`, `nombre`, `cantidad`, `precio`) VALUES
('PRO004', 'Platano', '18', '19'),
('PRO005', 'Uva', '25', '17.8'),
('PRO006', 'Manzana', '10', '8.5'),
('PRO007', 'Platano Verde', '34', '8.5');

-- --------------------------------------------------------

--
-- Estructura de tabla para la tabla `usuario`
--

CREATE TABLE `usuario` (
  `itemAi` int(11) NOT NULL,
  `idUsuario` varchar(1000) DEFAULT NULL,
  `codUsuario` varchar(1000) DEFAULT NULL
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_general_ci;

--
-- Volcado de datos para la tabla `usuario`
--

INSERT INTO `usuario` (`itemAi`, `idUsuario`, `codUsuario`) VALUES
(1, 'PriUser', 'PriUser001');

--
-- Índices para tablas volcadas
--

--
-- Indices de la tabla `catusuario`
--
ALTER TABLE `catusuario`
  ADD UNIQUE KEY `codUsuario` (`codUsuario`);

--
-- Indices de la tabla `detalle_pedido`
--
ALTER TABLE `detalle_pedido`
  ADD PRIMARY KEY (`idDetalle`),
  ADD KEY `idPedido` (`idPedido`),
  ADD KEY `idProducto` (`idProducto`);

--
-- Indices de la tabla `pedido`
--
ALTER TABLE `pedido`
  ADD PRIMARY KEY (`idPedido`),
  ADD KEY `idCliente` (`idCliente`);

--
-- Indices de la tabla `producto`
--
ALTER TABLE `producto`
  ADD PRIMARY KEY (`idProducto`);

--
-- Indices de la tabla `usuario`
--
ALTER TABLE `usuario`
  ADD PRIMARY KEY (`itemAi`);

--
-- AUTO_INCREMENT de las tablas volcadas
--

--
-- AUTO_INCREMENT de la tabla `detalle_pedido`
--
ALTER TABLE `detalle_pedido`
  MODIFY `idDetalle` int(11) NOT NULL AUTO_INCREMENT;

--
-- AUTO_INCREMENT de la tabla `pedido`
--
ALTER TABLE `pedido`
  MODIFY `idPedido` int(11) NOT NULL AUTO_INCREMENT, AUTO_INCREMENT=2;

--
-- AUTO_INCREMENT de la tabla `usuario`
--
ALTER TABLE `usuario`
  MODIFY `itemAi` int(11) NOT NULL AUTO_INCREMENT, AUTO_INCREMENT=2;
COMMIT;

/*!40101 SET CHARACTER_SET_CLIENT=@OLD_CHARACTER_SET_CLIENT */;
/*!40101 SET CHARACTER_SET_RESULTS=@OLD_CHARACTER_SET_RESULTS */;
/*!40101 SET COLLATION_CONNECTION=@OLD_COLLATION_CONNECTION */;
