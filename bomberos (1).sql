-- phpMyAdmin SQL Dump
-- version 5.2.1
-- https://www.phpmyadmin.net/
--
-- Servidor: 127.0.0.1
-- Tiempo de generación: 12-03-2026 a las 16:05:32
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
-- Base de datos: `bomberos`
--

-- --------------------------------------------------------

--
-- Estructura de tabla para la tabla `asistencias`
--

CREATE TABLE `asistencias` (
  `id` int(11) NOT NULL,
  `bombero_id` int(11) NOT NULL,
  `fecha` date NOT NULL,
  `hora_entrada` time DEFAULT NULL,
  `hora_salida` time DEFAULT NULL,
  `horas_turno` decimal(5,2) DEFAULT NULL,
  `llego_tarde` tinyint(1) NOT NULL DEFAULT 0,
  `hora_registro` time DEFAULT NULL,
  `turno_inicio` time DEFAULT NULL,
  `turno_fin` time DEFAULT NULL,
  `horas_turno_minimo` int(11) NOT NULL DEFAULT 8
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_unicode_ci;

--
-- Volcado de datos para la tabla `asistencias`
--

INSERT INTO `asistencias` (`id`, `bombero_id`, `fecha`, `hora_entrada`, `hora_salida`, `horas_turno`, `llego_tarde`, `hora_registro`, `turno_inicio`, `turno_fin`, `horas_turno_minimo`) VALUES
(11, 1, '2026-03-01', '17:01:02', '17:01:03', 0.00, 0, '17:01:02', NULL, NULL, 8);

-- --------------------------------------------------------

--
-- Estructura de tabla para la tabla `bomberos`
--

CREATE TABLE `bomberos` (
  `id` int(11) NOT NULL,
  `nombre` varchar(150) NOT NULL,
  `numero_empleado` varchar(20) DEFAULT NULL,
  `puesto` varchar(100) DEFAULT NULL,
  `clave` varchar(50) DEFAULT NULL,
  `telefono` varchar(20) DEFAULT NULL,
  `edad` int(11) DEFAULT NULL,
  `domicilio` varchar(255) DEFAULT NULL,
  `tipo_sangre` varchar(10) DEFAULT NULL,
  `contacto_emergencia1` varchar(150) DEFAULT NULL,
  `contacto_emergencia2` varchar(150) DEFAULT NULL,
  `alergias` text DEFAULT NULL,
  `enfermedades` text DEFAULT NULL,
  `correo_institucional` varchar(150) DEFAULT NULL,
  `correo_personal` varchar(150) DEFAULT NULL,
  `rfid_codigo` varchar(50) DEFAULT NULL,
  `estado` tinyint(4) NOT NULL DEFAULT 1,
  `horas_turno_minimo` int(11) NOT NULL DEFAULT 8
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_unicode_ci;

--
-- Volcado de datos para la tabla `bomberos`
--

INSERT INTO `bomberos` (`id`, `nombre`, `numero_empleado`, `puesto`, `clave`, `telefono`, `edad`, `domicilio`, `tipo_sangre`, `contacto_emergencia1`, `contacto_emergencia2`, `alergias`, `enfermedades`, `correo_institucional`, `correo_personal`, `rfid_codigo`, `estado`, `horas_turno_minimo`) VALUES
(1, 'Luis Antonio Ambríz Perales', '05364', '', '', '8211458690', 21, 'Ricardo Flores Magón 109 sur colonia Villegas', 'O+', '8211211676', '9981507018', 'No', 'No', '', 'luisap180604@gmail.com', '0003608575', 1, 8),
(2, 'Anel Guadalupe Chavez Rodriguez', '5110', 'Radio Operador', 'Romeo 1', '8211599273', 22, 'José Mariano Jimenez 2235 Hda San Gerardo La Petaca', '', '8211182991', '8211210011', 'No', 'No', 'coebomberoslinares@gmail.com', 'rodriiguezanell@gmail.com', '0003597677', 1, 8),
(3, 'Brallan Adolfo Escalona González', '5113', 'Radio Operador', 'Romeo 2', '8211428395', 22, 'Cedro S/N, Ex Hda Guadalupe', '', '8211410185', '8211190495', 'No', 'No', 'coebomberoslinares@gmail.com', 'brayangonsalez413@gmail.com', '0003585946', 1, 8),
(4, 'Nestor Gabriel Rubio Medellín', '05287', 'Aux. De Bombero', '', '8211594678', 19, 'Misiones de Río Verde 1k Sector Calle San Jorge 115', '', '8211416143', '8211178097', 'No', 'No', '', 'nestorrubio50@gmail.com', NULL, 1, 8),
(5, 'Matías García López', '4766', 'Oficial', 'Orión 2', '8211268316', 29, 'Calle Palanqueta #102 Col. Las Glorias', '', '8211608222 Esposa', '8211268316 Papá', 'No', 'No', '', 'matias4121996@gmail.com', NULL, 1, 8),
(6, 'Nemesio Jaime Torres Arratia', '4544', 'Oficial', 'Orión 3', '8211064484', 41, 'Calle Argentina S/N Col. San Felipe', '', '8180547362 Esposa', '8211026434 Hermano', 'No', 'No', '', 'nemesiotorres33@gmail.com', NULL, 1, 8),
(7, 'Brandon Omar Paez Leal', '4725', 'Maquinista I', 'Romeo 3', '8211247419', 22, 'Fraccionamiento Hcda San Felipe', 'O+', '8211075515 Madre', '8146010150 Esposa', 'No', 'No', '', 'brandonpaezleal22@gmail.com', NULL, 1, 8),
(8, 'Héctor Omar Páez Bazaldua', '2242', 'Oficial', 'Orión 1', '8211210489', 43, 'Estados Unidos 226 Inf. San Felipe', 'O+', '8211070555', '', 'No', 'Diabetes', '', 'comandanteomarpaez@gmail.com', NULL, 1, 8),
(9, 'Luis Enrique González Hernández', '4869', 'Maquinista', '', '8211468510', 37, 'Ahuehuete 530 Col. Provileon', 'O+', '8211605030', '8211360170', 'No', 'No', '', 'enriquegzz_@hotmail.com', NULL, 1, 8),
(10, 'Cristian Jahir Rubio Molina', '4096', 'Aux. De Bombero', '', '8211116016', 32, 'Francisco Garza Sosa 181 Col. Solidaridad', 'O+', '8211597059', '8211463694', 'No', 'No', '', 'rubiomolina12@gmail.com', NULL, 1, 8),
(11, 'Rodolfo Rodriguez Grifaldo', '05259', 'Aux. De Bombero', '', '8211410553', 43, 'Rubén Fuentes #228 Col. Riveras de San Antonio', 'O+', '8140577420', '8211218658', 'No', 'No', '', 'aslanneon333@gmail.com', NULL, 1, 8),
(12, 'Luis Orlando Delgado Medrano', '', 'Voluntario', '', '8211603610', 20, 'Calle Guerrero S/N Guadalupe Linares', 'A+', '8211112323', '8211021931', 'No', 'No', '', 'delgadomedranoluisorlando@gmail.com', NULL, 1, 8),
(13, 'Manuel Eduardo Gómez Gutierrez', '4874', 'Bombero', '', '', 31, 'Calle Linares #304 Rodrigo Gómez', 'O+', '9212621308', '9211816641', 'No', 'No', '', 'manugogu3412@gmail.com', NULL, 1, 8);

-- --------------------------------------------------------

--
-- Estructura de tabla para la tabla `combustible`
--

CREATE TABLE `combustible` (
  `id` int(11) NOT NULL,
  `servicio_id` int(11) NOT NULL,
  `hora_salida` time NOT NULL,
  `hora_regreso` time DEFAULT NULL,
  `descripcion` text DEFAULT NULL,
  `kilometraje` int(11) DEFAULT NULL,
  `nivel_combustible` varchar(50) DEFAULT NULL
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_unicode_ci;

--
-- Volcado de datos para la tabla `combustible`
--

INSERT INTO `combustible` (`id`, `servicio_id`, `hora_salida`, `hora_regreso`, `descripcion`, `kilometraje`, `nivel_combustible`) VALUES
(1, 1, '07:26:00', '09:20:00', 'Registro inicial desde servicio', 151890, '1/2');

-- --------------------------------------------------------

--
-- Estructura de tabla para la tabla `novedades`
--

CREATE TABLE `novedades` (
  `id` int(11) NOT NULL,
  `servicio_id` int(11) DEFAULT NULL,
  `hora` time NOT NULL,
  `descripcion` text NOT NULL,
  `unidad_id` int(11) DEFAULT NULL,
  `mando` varchar(100) DEFAULT NULL,
  `bomberos` int(11) DEFAULT NULL,
  `calle` varchar(150) DEFAULT NULL,
  `cruce` varchar(150) DEFAULT NULL,
  `colonia` varchar(150) DEFAULT NULL,
  `municipio` varchar(150) DEFAULT NULL
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_unicode_ci;

-- --------------------------------------------------------

--
-- Estructura de tabla para la tabla `servicios`
--

CREATE TABLE `servicios` (
  `id` int(11) NOT NULL,
  `fecha_servicio` date NOT NULL,
  `hora_reporte` time NOT NULL,
  `hora_salida` time NOT NULL,
  `hora_llegada` time DEFAULT NULL,
  `hora_regreso` time DEFAULT NULL,
  `nombre_reporta` varchar(100) NOT NULL,
  `telefono_reporta` varchar(20) NOT NULL,
  `unidad_id` int(11) NOT NULL,
  `mando` varchar(100) NOT NULL,
  `bomberos` int(11) NOT NULL,
  `lesionados` int(11) NOT NULL DEFAULT 0,
  `fallecidos` int(11) NOT NULL DEFAULT 0,
  `danios` varchar(255) DEFAULT NULL,
  `acciones` text DEFAULT NULL,
  `descripcion` text DEFAULT NULL,
  `tipo_incidente` varchar(50) DEFAULT NULL,
  `prioridad` varchar(20) DEFAULT NULL,
  `condiciones` varchar(255) DEFAULT NULL,
  `turno_numero` tinyint(4) NOT NULL,
  `calle` varchar(150) DEFAULT NULL,
  `cruce` varchar(150) DEFAULT NULL,
  `colonia` varchar(150) DEFAULT NULL,
  `municipio` varchar(150) DEFAULT NULL,
  `despachador` varchar(100) DEFAULT NULL,
  `responsable_reporte` varchar(100) DEFAULT NULL,
  `observaciones` varchar(255) DEFAULT NULL,
  `tiempo_motobomba` int(11) DEFAULT 0,
  `litros_agua` int(11) DEFAULT 0,
  `kilometraje` int(11) DEFAULT 0,
  `nivel_combustible` varchar(50) DEFAULT NULL
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_unicode_ci;

--
-- Volcado de datos para la tabla `servicios`
--

INSERT INTO `servicios` (`id`, `fecha_servicio`, `hora_reporte`, `hora_salida`, `hora_llegada`, `hora_regreso`, `nombre_reporta`, `telefono_reporta`, `unidad_id`, `mando`, `bomberos`, `lesionados`, `fallecidos`, `danios`, `acciones`, `descripcion`, `tipo_incidente`, `prioridad`, `condiciones`, `turno_numero`, `calle`, `cruce`, `colonia`, `municipio`, `despachador`, `responsable_reporte`, `observaciones`, `tiempo_motobomba`, `litros_agua`, `kilometraje`, `nivel_combustible`) VALUES
(1, '2026-03-06', '07:26:00', '07:26:00', '07:40:00', '09:20:00', 'Martha Perales', '8211211676', 1, 'Cristian Rubio', 1, 0, 0, NULL, NULL, 'Incendio de domicilio', NULL, NULL, NULL, 2, 'Ricardo Flores Magón', 'Morelos', 'Villegas', 'Linares, N.L.', 'Luis Ambríz', NULL, NULL, 20, 500, 151890, '1/2');

-- --------------------------------------------------------

--
-- Estructura de tabla para la tabla `unidades`
--

CREATE TABLE `unidades` (
  `id` int(11) NOT NULL,
  `nombre` varchar(50) NOT NULL
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_unicode_ci;

--
-- Volcado de datos para la tabla `unidades`
--

INSERT INTO `unidades` (`id`, `nombre`) VALUES
(1, 'Bravo 1'),
(2, 'Bravo 2'),
(3, 'Maquina 1'),
(4, 'Maquina 2'),
(5, 'Maquina 3');

-- --------------------------------------------------------

--
-- Estructura de tabla para la tabla `usuarios`
--

CREATE TABLE `usuarios` (
  `id` int(11) NOT NULL,
  `usuario` varchar(50) NOT NULL,
  `password_hash` varchar(255) NOT NULL,
  `nombre` varchar(100) DEFAULT NULL,
  `rol` varchar(20) DEFAULT 'operador'
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_unicode_ci;

--
-- Volcado de datos para la tabla `usuarios`
--

INSERT INTO `usuarios` (`id`, `usuario`, `password_hash`, `nombre`, `rol`) VALUES
(1, 'admin', '$2y$10$w/QmVzEwr.GOEIAsBcqQze4K8p0Cl3duv/FLkm9BAgZwrcJXrtTrW', 'Administrador', 'admin');

--
-- Índices para tablas volcadas
--

--
-- Indices de la tabla `asistencias`
--
ALTER TABLE `asistencias`
  ADD PRIMARY KEY (`id`),
  ADD KEY `bombero_id` (`bombero_id`);

--
-- Indices de la tabla `bomberos`
--
ALTER TABLE `bomberos`
  ADD PRIMARY KEY (`id`),
  ADD UNIQUE KEY `rfid_codigo` (`rfid_codigo`);

--
-- Indices de la tabla `combustible`
--
ALTER TABLE `combustible`
  ADD PRIMARY KEY (`id`),
  ADD KEY `servicio_id` (`servicio_id`);

--
-- Indices de la tabla `novedades`
--
ALTER TABLE `novedades`
  ADD PRIMARY KEY (`id`),
  ADD KEY `servicio_id` (`servicio_id`),
  ADD KEY `unidad_id` (`unidad_id`);

--
-- Indices de la tabla `servicios`
--
ALTER TABLE `servicios`
  ADD PRIMARY KEY (`id`),
  ADD KEY `unidad_id` (`unidad_id`);

--
-- Indices de la tabla `unidades`
--
ALTER TABLE `unidades`
  ADD PRIMARY KEY (`id`),
  ADD UNIQUE KEY `nombre` (`nombre`);

--
-- Indices de la tabla `usuarios`
--
ALTER TABLE `usuarios`
  ADD PRIMARY KEY (`id`),
  ADD UNIQUE KEY `usuario` (`usuario`);

--
-- AUTO_INCREMENT de las tablas volcadas
--

--
-- AUTO_INCREMENT de la tabla `asistencias`
--
ALTER TABLE `asistencias`
  MODIFY `id` int(11) NOT NULL AUTO_INCREMENT, AUTO_INCREMENT=12;

--
-- AUTO_INCREMENT de la tabla `bomberos`
--
ALTER TABLE `bomberos`
  MODIFY `id` int(11) NOT NULL AUTO_INCREMENT, AUTO_INCREMENT=14;

--
-- AUTO_INCREMENT de la tabla `combustible`
--
ALTER TABLE `combustible`
  MODIFY `id` int(11) NOT NULL AUTO_INCREMENT, AUTO_INCREMENT=2;

--
-- AUTO_INCREMENT de la tabla `novedades`
--
ALTER TABLE `novedades`
  MODIFY `id` int(11) NOT NULL AUTO_INCREMENT;

--
-- AUTO_INCREMENT de la tabla `servicios`
--
ALTER TABLE `servicios`
  MODIFY `id` int(11) NOT NULL AUTO_INCREMENT, AUTO_INCREMENT=2;

--
-- AUTO_INCREMENT de la tabla `unidades`
--
ALTER TABLE `unidades`
  MODIFY `id` int(11) NOT NULL AUTO_INCREMENT, AUTO_INCREMENT=6;

--
-- AUTO_INCREMENT de la tabla `usuarios`
--
ALTER TABLE `usuarios`
  MODIFY `id` int(11) NOT NULL AUTO_INCREMENT, AUTO_INCREMENT=2;

--
-- Restricciones para tablas volcadas
--

--
-- Filtros para la tabla `asistencias`
--
ALTER TABLE `asistencias`
  ADD CONSTRAINT `asistencias_ibfk_1` FOREIGN KEY (`bombero_id`) REFERENCES `bomberos` (`id`);

--
-- Filtros para la tabla `combustible`
--
ALTER TABLE `combustible`
  ADD CONSTRAINT `combustible_ibfk_1` FOREIGN KEY (`servicio_id`) REFERENCES `servicios` (`id`) ON DELETE CASCADE;

--
-- Filtros para la tabla `novedades`
--
ALTER TABLE `novedades`
  ADD CONSTRAINT `novedades_ibfk_1` FOREIGN KEY (`servicio_id`) REFERENCES `servicios` (`id`) ON DELETE SET NULL,
  ADD CONSTRAINT `novedades_ibfk_2` FOREIGN KEY (`unidad_id`) REFERENCES `unidades` (`id`);

--
-- Filtros para la tabla `servicios`
--
ALTER TABLE `servicios`
  ADD CONSTRAINT `servicios_ibfk_1` FOREIGN KEY (`unidad_id`) REFERENCES `unidades` (`id`);
COMMIT;

/*!40101 SET CHARACTER_SET_CLIENT=@OLD_CHARACTER_SET_CLIENT */;
/*!40101 SET CHARACTER_SET_RESULTS=@OLD_CHARACTER_SET_RESULTS */;
/*!40101 SET COLLATION_CONNECTION=@OLD_COLLATION_CONNECTION */;
