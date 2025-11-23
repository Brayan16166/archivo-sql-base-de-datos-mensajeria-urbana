-- phpMyAdmin SQL Dump
-- version 5.2.1
-- https://www.phpmyadmin.net/
--
-- Servidor: 127.0.0.1
-- Tiempo de generación: 23-11-2025 a las 20:30:10
-- Versión del servidor: 10.4.32-MariaDB
-- Versión de PHP: 8.2.12

SET SQL_MODE = "NO_AUTO_VALUE_ON_ZERO";
START TRANSACTION;
SET time_zone = "+00:00";


/*!40101 SET @OLD_CHARACTER_SET_CLIENT=@@CHARACTER_SET_CLIENT */;
/*!40101 SET @OLD_CHARACTER_SET_RESULTS=@@CHARACTER_SET_RESULTS */;
/*!40101 SET @OLD_COLLATION_CONNECTION=@@COLLATION_CONNECTION */;
/*!40101 SET NAMES utf8mb4 */;

--
-- Base de datos: `mensajeria_urbana`
--

-- --------------------------------------------------------

--
-- Estructura de tabla para la tabla `auditoria`
--

CREATE TABLE `auditoria` (
  `id_evento` int(11) NOT NULL,
  `usuario` varchar(100) DEFAULT NULL,
  `accion` varchar(100) DEFAULT NULL,
  `entidad` varchar(100) DEFAULT NULL,
  `fecha_hora` datetime DEFAULT current_timestamp()
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_general_ci;

--
-- Volcado de datos para la tabla `auditoria`
--

INSERT INTO `auditoria` (`id_evento`, `usuario`, `accion`, `entidad`, `fecha_hora`) VALUES
(1, 'admin', 'INSERT', 'Cliente', '2025-10-10 09:15:00'),
(2, 'operador1', 'UPDATE', 'Envio', '2025-10-10 10:45:00'),
(3, 'admin', 'DELETE', 'Mensajero', '2025-10-11 14:20:00'),
(4, 'soporte1', 'INSERT', 'Pago', '2025-10-12 08:55:00'),
(5, 'operador2', 'UPDATE', 'Entrega', '2025-10-13 13:30:00'),
(6, 'auditor1', 'SELECT', 'Factura', '2025-10-14 11:10:00'),
(7, 'admin', 'INSERT', 'Devolucion', '2025-10-15 16:05:00'),
(8, 'soporte2', 'UPDATE', 'Ruta', '2025-10-16 17:25:00');

-- --------------------------------------------------------

--
-- Estructura de tabla para la tabla `cliente`
--

CREATE TABLE `cliente` (
  `id_cliente` int(11) NOT NULL,
  `nombre` varchar(100) NOT NULL,
  `tipo_cliente` varchar(20) DEFAULT NULL CHECK (`tipo_cliente` in ('individual','corporativo')),
  `identificacion` varchar(30) NOT NULL,
  `email` varchar(100) DEFAULT NULL,
  `telefono` varchar(20) DEFAULT NULL,
  `direccion` varchar(200) DEFAULT NULL
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_general_ci;

--
-- Volcado de datos para la tabla `cliente`
--

INSERT INTO `cliente` (`id_cliente`, `nombre`, `tipo_cliente`, `identificacion`, `email`, `telefono`, `direccion`) VALUES
(6, 'Brayan Moreno', 'individual', '1014861517', 'bmorenoalbarracin@gmail.com', '3143222989', 'effwefwfe'),
(16, 'Brayan Moreno', 'individual', '1014861518', 'bmorenoalbarracin@gmail.com', '3143222989', 'Calle 45 #10-23, Bogotá'),
(17, 'María González', 'individual', '1025896321', 'maria.gonzalez@example.com', '3112458796', 'Carrera 72 #15-44, Medellín'),
(18, 'Andrés Pérez', 'individual', '1002547896', 'andres.perez@example.com', '3204789632', 'Calle 12 #8-90, Cali'),
(19, 'Laura Rodríguez', 'individual', '1036589741', 'laura.rodriguez@example.com', '3004789512', 'Carrera 50 #22-11, Barranquilla'),
(20, 'TecnoExpress S.A.S.', 'corporativo', '900123456', 'contacto@tecnoexpress.com', '6017428596', 'Av. El Dorado #95-25, Bogotá'),
(21, 'LogiSmart Ltda.', 'corporativo', '900789654', 'info@logismart.com', '6047891235', 'Cra 43A #10-60, Medellín'),
(22, 'EnvíaYa S.A.', 'corporativo', '901245896', 'soporte@enviaya.com', '3026589741', 'Av. Roosevelt #40-25, Cali'),
(23, 'Distribuciones Delta', 'corporativo', '902147589', 'ventas@deltadistribuciones.com', '3058963214', 'Cra 20 #100-15, Bucaramanga');

-- --------------------------------------------------------

--
-- Estructura de tabla para la tabla `conveniocorporativo`
--

CREATE TABLE `conveniocorporativo` (
  `id_convenio` int(11) NOT NULL,
  `id_cliente` int(11) NOT NULL,
  `tarifa_especial` decimal(10,2) DEFAULT NULL,
  `fecha_inicio` date DEFAULT NULL,
  `fecha_fin` date DEFAULT NULL
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_general_ci;

--
-- Volcado de datos para la tabla `conveniocorporativo`
--

INSERT INTO `conveniocorporativo` (`id_convenio`, `id_cliente`, `tarifa_especial`, `fecha_inicio`, `fecha_fin`) VALUES
(9, 20, 8500.00, '2025-01-10', '2025-12-31'),
(10, 20, 8200.00, '2025-03-01', '2025-09-30'),
(11, 21, 9000.00, '2025-02-15', '2025-12-15'),
(12, 21, 8700.00, '2025-05-01', '2025-11-30'),
(13, 22, 7500.00, '2025-04-10', '2026-04-09'),
(14, 22, 7800.00, '2025-06-01', '2026-05-31'),
(15, 23, 8800.00, '2025-01-01', '2025-12-31'),
(16, 23, 8600.00, '2025-07-01', '2026-06-30');

-- --------------------------------------------------------

--
-- Estructura de tabla para la tabla `devolucion`
--

CREATE TABLE `devolucion` (
  `id_devolucion` int(11) NOT NULL,
  `id_envio` int(11) NOT NULL,
  `motivo` varchar(255) DEFAULT NULL,
  `fecha` datetime DEFAULT current_timestamp(),
  `estado` varchar(20) DEFAULT 'pendiente' CHECK (`estado` in ('pendiente','procesada','rechazada'))
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_general_ci;

--
-- Volcado de datos para la tabla `devolucion`
--

INSERT INTO `devolucion` (`id_devolucion`, `id_envio`, `motivo`, `fecha`, `estado`) VALUES
(1, 6, 'Dirección incorrecta del destinatario', '2025-10-10 16:20:00', 'procesada'),
(2, 8, 'El cliente no se encontraba en el lugar', '2025-10-11 10:15:00', 'pendiente'),
(3, 33, 'Daño en el paquete durante el envío', '2025-10-12 13:40:00', 'procesada'),
(4, 34, 'Rechazo por parte del destinatario', '2025-10-13 09:50:00', 'rechazada'),
(5, 35, 'Falta de pago del servicio', '2025-10-14 11:25:00', 'procesada'),
(6, 36, 'Problemas con la dirección registrada', '2025-10-15 14:00:00', 'pendiente'),
(7, 37, 'Paquete no reclamado en punto de entrega', '2025-10-16 16:30:00', 'pendiente'),
(8, 38, 'Error logístico en la asignación del envío', '2025-10-17 18:05:00', 'procesada');

-- --------------------------------------------------------

--
-- Estructura de tabla para la tabla `entrega`
--

CREATE TABLE `entrega` (
  `id_entrega` int(11) NOT NULL,
  `id_envio` int(11) NOT NULL,
  `id_mensajero` int(11) NOT NULL,
  `fecha_asignacion` datetime DEFAULT NULL,
  `fecha_entrega` datetime DEFAULT NULL,
  `estado` varchar(20) DEFAULT 'asignado' CHECK (`estado` in ('asignado','en curso','entregado','fallido')),
  `receptor` varchar(100) DEFAULT NULL,
  `firma_digital` varchar(255) DEFAULT NULL
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_general_ci;

--
-- Volcado de datos para la tabla `entrega`
--

INSERT INTO `entrega` (`id_entrega`, `id_envio`, `id_mensajero`, `fecha_asignacion`, `fecha_entrega`, `estado`, `receptor`, `firma_digital`) VALUES
(9, 6, 1, '2025-10-10 15:00:00', '2025-10-10 18:30:00', 'entregado', 'Carlos Gómez', 'firma_carlos.png'),
(10, 8, 2, '2025-10-11 09:00:00', NULL, 'asignado', NULL, NULL),
(11, 33, 3, '2025-10-12 08:30:00', '2025-10-12 13:15:00', 'entregado', 'María González', 'firma_maria.png'),
(12, 34, 4, '2025-10-13 10:45:00', NULL, 'en curso', NULL, NULL),
(13, 35, 5, '2025-10-14 11:00:00', '2025-10-14 14:50:00', 'entregado', 'Andrés Pérez', 'firma_andres.png'),
(14, 36, 6, '2025-10-15 09:30:00', NULL, 'asignado', NULL, NULL),
(15, 37, 7, '2025-10-16 08:00:00', '2025-10-16 11:25:00', 'entregado', 'Laura Rodríguez', 'firma_laura.png'),
(16, 38, 8, '2025-10-17 07:45:00', NULL, 'en curso', NULL, NULL),
(18, 6, 2, '2025-10-17 14:28:25', '2025-10-17 14:28:25', 'entregado', 'Juan Gómez', NULL),
(19, 6, 2, '2025-10-17 14:30:09', '2025-10-17 14:30:09', 'entregado', 'Juan Gómez', NULL);

-- --------------------------------------------------------

--
-- Estructura de tabla para la tabla `envio`
--

CREATE TABLE `envio` (
  `id_envio` int(11) NOT NULL,
  `id_cliente` int(11) NOT NULL,
  `origen` varchar(200) NOT NULL,
  `destino` varchar(200) NOT NULL,
  `tipo` varchar(20) DEFAULT NULL CHECK (`tipo` in ('documento','paquete')),
  `prioridad` varchar(20) DEFAULT NULL CHECK (`prioridad` in ('normal','expres')),
  `estado` enum('pendiente','enviado','entregado') NOT NULL DEFAULT 'pendiente',
  `fecha_creacion` datetime DEFAULT current_timestamp()
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_general_ci;

--
-- Volcado de datos para la tabla `envio`
--

INSERT INTO `envio` (`id_envio`, `id_cliente`, `origen`, `destino`, `tipo`, `prioridad`, `estado`, `fecha_creacion`) VALUES
(6, 6, 'suba', 'ciudad bolivar', 'paquete', 'normal', 'enviado', '2025-10-10 14:55:34'),
(8, 6, 'suba', 'Oficina B', 'paquete', 'exprés', 'pendiente', '2025-10-10 15:29:49'),
(33, 6, 'Calle 45 #10-23, Bogotá', 'Carrera 72 #15-44, Medellín', 'paquete', 'expres', 'pendiente', '2025-10-17 13:49:10'),
(34, 16, 'Carrera 72 #15-44, Medellín', 'Calle 12 #8-90, Cali', 'documento', 'normal', 'enviado', '2025-10-17 13:49:10'),
(35, 17, 'Calle 12 #8-90, Cali', 'Carrera 50 #22-11, Barranquilla', 'paquete', 'expres', 'entregado', '2025-10-17 13:49:10'),
(36, 18, 'Carrera 50 #22-11, Barranquilla', 'Av. El Dorado #95-25, Bogotá', 'paquete', 'normal', 'pendiente', '2025-10-17 13:49:10'),
(37, 19, 'Av. El Dorado #95-25, Bogotá', 'Av. Roosevelt #40-25, Cali', 'documento', 'expres', 'enviado', '2025-10-17 13:49:10'),
(38, 20, 'Av. Roosevelt #40-25, Cali', 'Cra 20 #100-15, Bucaramanga', 'paquete', 'expres', 'entregado', '2025-10-17 13:49:10'),
(39, 22, 'Cra 20 #100-15, Bucaramanga', 'Cra 43A #10-60, Medellín', 'documento', 'normal', 'pendiente', '2025-10-17 13:49:10'),
(40, 23, 'Cra 43A #10-60, Medellín', 'Calle 45 #10-23, Bogotá', 'paquete', 'expres', 'pendiente', '2025-10-17 13:49:10');

-- --------------------------------------------------------

--
-- Estructura de tabla para la tabla `factura`
--

CREATE TABLE `factura` (
  `id_factura` int(11) NOT NULL,
  `id_cliente` int(11) NOT NULL,
  `fecha_emision` datetime DEFAULT current_timestamp(),
  `monto_total` decimal(10,2) DEFAULT NULL,
  `estado` varchar(20) DEFAULT 'pendiente' CHECK (`estado` in ('pendiente','pagada','anulada'))
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_general_ci;

--
-- Volcado de datos para la tabla `factura`
--

INSERT INTO `factura` (`id_factura`, `id_cliente`, `fecha_emision`, `monto_total`, `estado`) VALUES
(1, 6, '2025-10-10 10:30:00', 12000.00, 'pagada'),
(2, 16, '2025-10-11 09:45:00', 18500.00, 'pendiente'),
(3, 17, '2025-10-12 11:15:00', 9500.00, 'pagada'),
(4, 18, '2025-10-13 14:50:00', 10500.00, 'anulada'),
(5, 19, '2025-10-14 16:25:00', 14200.00, 'pendiente'),
(6, 20, '2025-10-15 08:40:00', 18800.00, 'pagada'),
(7, 21, '2025-10-16 12:10:00', 9600.00, 'pendiente'),
(8, 22, '2025-10-17 17:55:00', 17500.00, 'pagada');

-- --------------------------------------------------------

--
-- Estructura de tabla para la tabla `mensajero`
--

CREATE TABLE `mensajero` (
  `id_mensajero` int(11) NOT NULL,
  `nombre` varchar(100) NOT NULL,
  `identificacion` varchar(30) NOT NULL,
  `telefono` varchar(20) DEFAULT NULL,
  `medio_transporte` varchar(10) DEFAULT NULL CHECK (`medio_transporte` in ('moto','bici','pie')),
  `estado` varchar(15) DEFAULT 'activo' CHECK (`estado` in ('activo','inactivo'))
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_general_ci;

--
-- Volcado de datos para la tabla `mensajero`
--

INSERT INTO `mensajero` (`id_mensajero`, `nombre`, `identificacion`, `telefono`, `medio_transporte`, `estado`) VALUES
(1, 'Carlos Ruiz', '987654', '3105551234', 'moto', 'activo'),
(2, 'Carlos Ramírez', '1012457890', '3104567890', 'moto', 'activo'),
(3, 'Juan Torres', '1019876543', '3156789012', 'bici', 'activo'),
(4, 'Andrés López', '1023456789', '3207894561', 'pie', 'inactivo'),
(5, 'María Castro', '1034567890', '3112345678', 'moto', 'activo'),
(6, 'Luisa Fernández', '1045678901', '3123456789', 'bici', 'activo'),
(7, 'Pedro Gutiérrez', '1056789012', '3009876543', 'moto', 'inactivo'),
(8, 'Sofía Herrera', '1067890123', '3224567890', 'bici', 'activo'),
(9, 'Miguel Rojas', '1078901234', '3015678901', 'pie', 'activo');

-- --------------------------------------------------------

--
-- Estructura de tabla para la tabla `pago`
--

CREATE TABLE `pago` (
  `id_pago` int(11) NOT NULL,
  `id_envio` int(11) NOT NULL,
  `monto` decimal(10,2) DEFAULT NULL,
  `metodo` varchar(20) DEFAULT NULL CHECK (`metodo` in ('efectivo','transferencia','pasarela')),
  `fecha` datetime DEFAULT current_timestamp(),
  `estado` varchar(20) DEFAULT 'pendiente' CHECK (`estado` in ('pendiente','confirmado','rechazado'))
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_general_ci;

--
-- Volcado de datos para la tabla `pago`
--

INSERT INTO `pago` (`id_pago`, `id_envio`, `monto`, `metodo`, `fecha`, `estado`) VALUES
(1, 6, 12000.00, 'efectivo', '2025-10-10 15:00:00', 'confirmado'),
(2, 8, 18500.00, 'transferencia', '2025-10-11 11:30:00', 'pendiente'),
(3, 33, 9500.00, 'pasarela', '2025-10-12 09:45:00', 'confirmado'),
(4, 34, 10500.00, 'efectivo', '2025-10-13 10:10:00', 'rechazado'),
(5, 35, 14500.00, 'transferencia', '2025-10-14 14:20:00', 'confirmado'),
(6, 36, 11000.00, 'efectivo', '2025-10-15 16:05:00', 'pendiente'),
(7, 37, 17500.00, 'pasarela', '2025-10-16 09:30:00', 'confirmado'),
(8, 38, 9800.00, 'transferencia', '2025-10-17 12:15:00', 'pendiente');

-- --------------------------------------------------------

--
-- Estructura de tabla para la tabla `puntoentrega`
--

CREATE TABLE `puntoentrega` (
  `id_punto` int(11) NOT NULL,
  `id_envio` int(11) NOT NULL,
  `direccion` varchar(200) DEFAULT NULL,
  `barrio` varchar(100) DEFAULT NULL,
  `coordenadas_gps` varchar(100) DEFAULT NULL
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_general_ci;

--
-- Volcado de datos para la tabla `puntoentrega`
--

INSERT INTO `puntoentrega` (`id_punto`, `id_envio`, `direccion`, `barrio`, `coordenadas_gps`) VALUES
(1, 6, 'Calle 45 #12-34', 'Chapinero', '4.6486,-74.0652'),
(2, 8, 'Carrera 80 #45-22', 'Engativá', '4.7012,-74.1089'),
(3, 33, 'Calle 10 #5-15', 'La Candelaria', '4.5964,-74.0721'),
(4, 34, 'Carrera 50 #20-80', 'Puente Aranda', '4.6215,-74.1062'),
(5, 35, 'Calle 140 #15-70', 'Usaquén', '4.7251,-74.0293'),
(6, 36, 'Carrera 30 #25-90', 'Teusaquillo', '4.6365,-74.0867'),
(7, 37, 'Calle 60 #75-18', 'Suba', '4.7450,-74.0851'),
(8, 38, 'Carrera 100 #25-60', 'Fontibón', '4.6793,-74.1458');

-- --------------------------------------------------------

--
-- Estructura de tabla para la tabla `ruta`
--

CREATE TABLE `ruta` (
  `id_ruta` int(11) NOT NULL,
  `id_mensajero` int(11) NOT NULL,
  `fecha` date DEFAULT NULL,
  `distancia_total` decimal(10,2) DEFAULT NULL,
  `tiempo_estimado` decimal(10,2) DEFAULT NULL
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_general_ci;

--
-- Volcado de datos para la tabla `ruta`
--

INSERT INTO `ruta` (`id_ruta`, `id_mensajero`, `fecha`, `distancia_total`, `tiempo_estimado`) VALUES
(1, 1, '2025-10-10', 12.50, 1.30),
(2, 2, '2025-10-11', 8.40, 0.95),
(3, 3, '2025-10-12', 15.20, 2.10),
(4, 4, '2025-10-13', 10.75, 1.20),
(5, 5, '2025-10-14', 9.80, 1.05),
(6, 6, '2025-10-15', 18.60, 2.45),
(7, 7, '2025-10-16', 14.25, 1.80),
(8, 8, '2025-10-17', 7.90, 0.85);

-- --------------------------------------------------------

--
-- Estructura de tabla para la tabla `tarifa`
--

CREATE TABLE `tarifa` (
  `id_tarifa` int(11) NOT NULL,
  `tipo_envio` varchar(20) DEFAULT NULL CHECK (`tipo_envio` in ('documento','paquete')),
  `prioridad` varchar(20) DEFAULT NULL CHECK (`prioridad` in ('normal','expres')),
  `precio_base` decimal(10,2) DEFAULT NULL,
  `recargo_km` decimal(10,2) DEFAULT NULL
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_general_ci;

--
-- Volcado de datos para la tabla `tarifa`
--

INSERT INTO `tarifa` (`id_tarifa`, `tipo_envio`, `prioridad`, `precio_base`, `recargo_km`) VALUES
(1, 'documento', 'normal', 5000.00, 300.00),
(2, 'documento', 'exprés', 8000.00, 450.00),
(3, 'paquete', 'normal', 7000.00, 400.00),
(4, 'paquete', 'exprés', 10000.00, 600.00),
(5, 'documento', 'normal', 5500.00, 320.00),
(6, 'documento', 'exprés', 8200.00, 470.00),
(7, 'paquete', 'normal', 7500.00, 420.00),
(8, 'paquete', 'exprés', 10500.00, 650.00);

--
-- Índices para tablas volcadas
--

--
-- Indices de la tabla `auditoria`
--
ALTER TABLE `auditoria`
  ADD PRIMARY KEY (`id_evento`);

--
-- Indices de la tabla `cliente`
--
ALTER TABLE `cliente`
  ADD PRIMARY KEY (`id_cliente`),
  ADD UNIQUE KEY `identificacion` (`identificacion`);

--
-- Indices de la tabla `conveniocorporativo`
--
ALTER TABLE `conveniocorporativo`
  ADD PRIMARY KEY (`id_convenio`),
  ADD KEY `id_cliente` (`id_cliente`);

--
-- Indices de la tabla `devolucion`
--
ALTER TABLE `devolucion`
  ADD PRIMARY KEY (`id_devolucion`),
  ADD KEY `id_envio` (`id_envio`);

--
-- Indices de la tabla `entrega`
--
ALTER TABLE `entrega`
  ADD PRIMARY KEY (`id_entrega`),
  ADD KEY `id_envio` (`id_envio`),
  ADD KEY `id_mensajero` (`id_mensajero`);

--
-- Indices de la tabla `envio`
--
ALTER TABLE `envio`
  ADD PRIMARY KEY (`id_envio`),
  ADD KEY `id_cliente` (`id_cliente`);

--
-- Indices de la tabla `factura`
--
ALTER TABLE `factura`
  ADD PRIMARY KEY (`id_factura`),
  ADD KEY `id_cliente` (`id_cliente`);

--
-- Indices de la tabla `mensajero`
--
ALTER TABLE `mensajero`
  ADD PRIMARY KEY (`id_mensajero`),
  ADD UNIQUE KEY `identificacion` (`identificacion`);

--
-- Indices de la tabla `pago`
--
ALTER TABLE `pago`
  ADD PRIMARY KEY (`id_pago`),
  ADD KEY `id_envio` (`id_envio`);

--
-- Indices de la tabla `puntoentrega`
--
ALTER TABLE `puntoentrega`
  ADD PRIMARY KEY (`id_punto`),
  ADD KEY `id_envio` (`id_envio`);

--
-- Indices de la tabla `ruta`
--
ALTER TABLE `ruta`
  ADD PRIMARY KEY (`id_ruta`),
  ADD KEY `id_mensajero` (`id_mensajero`);

--
-- Indices de la tabla `tarifa`
--
ALTER TABLE `tarifa`
  ADD PRIMARY KEY (`id_tarifa`);

--
-- AUTO_INCREMENT de las tablas volcadas
--

--
-- AUTO_INCREMENT de la tabla `auditoria`
--
ALTER TABLE `auditoria`
  MODIFY `id_evento` int(11) NOT NULL AUTO_INCREMENT, AUTO_INCREMENT=9;

--
-- AUTO_INCREMENT de la tabla `cliente`
--
ALTER TABLE `cliente`
  MODIFY `id_cliente` int(11) NOT NULL AUTO_INCREMENT, AUTO_INCREMENT=24;

--
-- AUTO_INCREMENT de la tabla `conveniocorporativo`
--
ALTER TABLE `conveniocorporativo`
  MODIFY `id_convenio` int(11) NOT NULL AUTO_INCREMENT, AUTO_INCREMENT=17;

--
-- AUTO_INCREMENT de la tabla `devolucion`
--
ALTER TABLE `devolucion`
  MODIFY `id_devolucion` int(11) NOT NULL AUTO_INCREMENT, AUTO_INCREMENT=9;

--
-- AUTO_INCREMENT de la tabla `entrega`
--
ALTER TABLE `entrega`
  MODIFY `id_entrega` int(11) NOT NULL AUTO_INCREMENT, AUTO_INCREMENT=20;

--
-- AUTO_INCREMENT de la tabla `envio`
--
ALTER TABLE `envio`
  MODIFY `id_envio` int(11) NOT NULL AUTO_INCREMENT, AUTO_INCREMENT=41;

--
-- AUTO_INCREMENT de la tabla `factura`
--
ALTER TABLE `factura`
  MODIFY `id_factura` int(11) NOT NULL AUTO_INCREMENT, AUTO_INCREMENT=9;

--
-- AUTO_INCREMENT de la tabla `mensajero`
--
ALTER TABLE `mensajero`
  MODIFY `id_mensajero` int(11) NOT NULL AUTO_INCREMENT, AUTO_INCREMENT=10;

--
-- AUTO_INCREMENT de la tabla `pago`
--
ALTER TABLE `pago`
  MODIFY `id_pago` int(11) NOT NULL AUTO_INCREMENT, AUTO_INCREMENT=9;

--
-- AUTO_INCREMENT de la tabla `puntoentrega`
--
ALTER TABLE `puntoentrega`
  MODIFY `id_punto` int(11) NOT NULL AUTO_INCREMENT, AUTO_INCREMENT=9;

--
-- AUTO_INCREMENT de la tabla `ruta`
--
ALTER TABLE `ruta`
  MODIFY `id_ruta` int(11) NOT NULL AUTO_INCREMENT, AUTO_INCREMENT=9;

--
-- AUTO_INCREMENT de la tabla `tarifa`
--
ALTER TABLE `tarifa`
  MODIFY `id_tarifa` int(11) NOT NULL AUTO_INCREMENT, AUTO_INCREMENT=9;

--
-- Restricciones para tablas volcadas
--

--
-- Filtros para la tabla `conveniocorporativo`
--
ALTER TABLE `conveniocorporativo`
  ADD CONSTRAINT `conveniocorporativo_ibfk_1` FOREIGN KEY (`id_cliente`) REFERENCES `cliente` (`id_cliente`);

--
-- Filtros para la tabla `devolucion`
--
ALTER TABLE `devolucion`
  ADD CONSTRAINT `devolucion_ibfk_1` FOREIGN KEY (`id_envio`) REFERENCES `envio` (`id_envio`);

--
-- Filtros para la tabla `entrega`
--
ALTER TABLE `entrega`
  ADD CONSTRAINT `entrega_ibfk_1` FOREIGN KEY (`id_envio`) REFERENCES `envio` (`id_envio`),
  ADD CONSTRAINT `entrega_ibfk_2` FOREIGN KEY (`id_mensajero`) REFERENCES `mensajero` (`id_mensajero`);

--
-- Filtros para la tabla `envio`
--
ALTER TABLE `envio`
  ADD CONSTRAINT `envio_ibfk_1` FOREIGN KEY (`id_cliente`) REFERENCES `cliente` (`id_cliente`);

--
-- Filtros para la tabla `factura`
--
ALTER TABLE `factura`
  ADD CONSTRAINT `factura_ibfk_1` FOREIGN KEY (`id_cliente`) REFERENCES `cliente` (`id_cliente`);

--
-- Filtros para la tabla `pago`
--
ALTER TABLE `pago`
  ADD CONSTRAINT `pago_ibfk_1` FOREIGN KEY (`id_envio`) REFERENCES `envio` (`id_envio`);

--
-- Filtros para la tabla `puntoentrega`
--
ALTER TABLE `puntoentrega`
  ADD CONSTRAINT `puntoentrega_ibfk_1` FOREIGN KEY (`id_envio`) REFERENCES `envio` (`id_envio`);

--
-- Filtros para la tabla `ruta`
--
ALTER TABLE `ruta`
  ADD CONSTRAINT `ruta_ibfk_1` FOREIGN KEY (`id_mensajero`) REFERENCES `mensajero` (`id_mensajero`);
COMMIT;

/*!40101 SET CHARACTER_SET_CLIENT=@OLD_CHARACTER_SET_CLIENT */;
/*!40101 SET CHARACTER_SET_RESULTS=@OLD_CHARACTER_SET_RESULTS */;
/*!40101 SET COLLATION_CONNECTION=@OLD_COLLATION_CONNECTION */;
