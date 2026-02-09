-- phpMyAdmin SQL Dump
-- version 5.2.1
-- https://www.phpmyadmin.net/
--
-- Servidor: 127.0.0.1
-- Tiempo de generación: 09-02-2026 a las 19:13:56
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
-- Base de datos: `dashboard_docente`
--

-- --------------------------------------------------------

--
-- Estructura de tabla para la tabla `actividad_evaluable`
--

CREATE TABLE `actividad_evaluable` (
  `id_actividad` int(11) NOT NULL,
  `titulo` varchar(200) NOT NULL,
  `descripcion` text DEFAULT NULL,
  `aula` varchar(50) DEFAULT NULL,
  `fecha_inicio` datetime DEFAULT NULL,
  `fecha_fin` datetime DEFAULT NULL,
  `id_tipo` int(11) NOT NULL,
  `id_estado` int(11) NOT NULL DEFAULT 1,
  `id_asignacion` int(11) NOT NULL,
  `creado_por` int(11) NOT NULL,
  `peso` decimal(5,2) DEFAULT 0.00,
  `id_periodo` int(11) DEFAULT NULL,
  `created_at` timestamp NULL DEFAULT current_timestamp(),
  `updated_at` timestamp NULL DEFAULT current_timestamp() ON UPDATE current_timestamp()
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_general_ci;

--
-- Volcado de datos para la tabla `actividad_evaluable`
--

INSERT INTO `actividad_evaluable` (`id_actividad`, `titulo`, `descripcion`, `aula`, `fecha_inicio`, `fecha_fin`, `id_tipo`, `id_estado`, `id_asignacion`, `creado_por`, `peso`, `id_periodo`, `created_at`, `updated_at`) VALUES
(15, 'pruebamencion2', '', '22', '2026-02-09 09:00:00', '2026-02-09 19:02:00', 1, 1, 1, 1, 0.00, NULL, '2026-02-09 17:02:43', '2026-02-09 17:02:43'),
(19, 'prueba', '', '1', '2026-02-10 09:00:00', '2026-02-10 18:26:00', 1, 1, 1, 1, 0.00, NULL, '2026-02-09 17:26:55', '2026-02-09 17:26:55'),
(20, 'prueba', '', '23', '2026-02-13 09:00:00', '2026-02-13 18:44:00', 2, 1, 1, 1, 0.00, NULL, '2026-02-09 17:44:58', '2026-02-09 17:44:58'),
(22, 'prueba', '', '14', '2026-02-09 21:00:00', '2026-02-09 22:47:00', 2, 1, 1, 1, 0.00, NULL, '2026-02-09 17:47:45', '2026-02-09 17:47:45'),
(24, 'prueva', '', '13', '2026-02-11 09:00:00', '2026-02-11 10:00:00', 1, 1, 1, 4, 0.00, NULL, '2026-02-09 17:52:50', '2026-02-09 17:52:50'),
(27, 'Tarea Test Carlos', 'Descripcion test', '11', '2026-02-10 09:00:00', '2026-02-10 10:00:00', 1, 1, 1, 5, 0.00, NULL, '2026-02-09 17:58:02', '2026-02-09 17:58:02'),
(28, 'prueba', '', '16', '2026-02-12 09:00:00', '2026-02-12 19:01:00', 1, 1, 1, 6, 0.00, NULL, '2026-02-09 18:02:06', '2026-02-09 18:02:06');

-- --------------------------------------------------------

--
-- Estructura de tabla para la tabla `actividad_mencion`
--

CREATE TABLE `actividad_mencion` (
  `id_mencion` int(11) NOT NULL,
  `id_actividad` int(11) NOT NULL,
  `id_docente` int(11) NOT NULL,
  `created_at` timestamp NULL DEFAULT current_timestamp()
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_general_ci;

--
-- Volcado de datos para la tabla `actividad_mencion`
--

INSERT INTO `actividad_mencion` (`id_mencion`, `id_actividad`, `id_docente`, `created_at`) VALUES
(2, 15, 4, '2026-02-09 17:02:43'),
(3, 20, 4, '2026-02-09 17:44:58'),
(4, 20, 6, '2026-02-09 17:44:58');

-- --------------------------------------------------------

--
-- Estructura de tabla para la tabla `asignacion_docente`
--

CREATE TABLE `asignacion_docente` (
  `id_asignacion` int(11) NOT NULL,
  `id_docente` int(11) NOT NULL,
  `id_modulo` int(11) DEFAULT NULL,
  `id_asignatura` int(11) DEFAULT NULL,
  `id_grupo` int(11) NOT NULL,
  `id_curso` int(11) NOT NULL,
  `horas_asignadas` int(11) DEFAULT 0,
  `fecha_inicio` date DEFAULT NULL,
  `fecha_fin` date DEFAULT NULL,
  `created_at` timestamp NULL DEFAULT current_timestamp(),
  `updated_at` timestamp NULL DEFAULT current_timestamp() ON UPDATE current_timestamp()
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_general_ci;

--
-- Volcado de datos para la tabla `asignacion_docente`
--

INSERT INTO `asignacion_docente` (`id_asignacion`, `id_docente`, `id_modulo`, `id_asignatura`, `id_grupo`, `id_curso`, `horas_asignadas`, `fecha_inicio`, `fecha_fin`, `created_at`, `updated_at`) VALUES
(1, 2, 1, 1, 1, 1, 200, NULL, NULL, '2026-02-03 15:41:25', '2026-02-03 15:41:25');

-- --------------------------------------------------------

--
-- Estructura de tabla para la tabla `asignatura`
--

CREATE TABLE `asignatura` (
  `id_asignatura` int(11) NOT NULL,
  `nombre` varchar(150) NOT NULL,
  `color` varchar(20) DEFAULT '#3498db'
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_general_ci;

--
-- Volcado de datos para la tabla `asignatura`
--

INSERT INTO `asignatura` (`id_asignatura`, `nombre`, `color`) VALUES
(1, 'Programación', '#e74c3c'),
(2, 'Entornos de Desarrollo', '#8e44ad'),
(3, 'Desarrollo Web Cliente', '#2ecc71');

-- --------------------------------------------------------

--
-- Estructura de tabla para la tabla `aulas`
--

CREATE TABLE `aulas` (
  `id_aula` int(11) NOT NULL,
  `nombre` varchar(50) NOT NULL
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_general_ci;

--
-- Volcado de datos para la tabla `aulas`
--

INSERT INTO `aulas` (`id_aula`, `nombre`) VALUES
(1, 'Aula 1'),
(2, 'Aula 2'),
(3, 'Aula 3'),
(4, 'Aula 4'),
(5, 'Aula 5'),
(6, 'Aula 6'),
(7, 'Aula 7'),
(8, 'Aula 8'),
(9, 'Aula 9'),
(10, 'Aula 10'),
(11, 'Aula 11'),
(12, 'Aula 12'),
(13, 'Aula 13'),
(14, 'Aula 14'),
(15, 'Aula 15'),
(16, 'Aula 16'),
(17, 'Aula 17'),
(18, 'Aula 18'),
(19, 'Aula 19'),
(20, 'Aula 20'),
(21, 'Aula 21'),
(22, 'Aula 22'),
(23, 'Aula 23'),
(24, 'Aula 24'),
(25, 'Aula 25'),
(26, 'Aula 26'),
(27, 'Aula 27'),
(28, 'Aula 28'),
(29, 'Aula 29'),
(30, 'Aula 30'),
(31, 'Aula 31'),
(32, 'Aula 32'),
(33, 'Aula 33'),
(34, 'Aula 34'),
(35, 'Aula 35'),
(36, 'Aula 36'),
(37, 'Aula 37'),
(38, 'Aula 38'),
(39, 'Aula 39'),
(40, 'Aula 40'),
(41, 'Aula 41'),
(42, 'Aula 42');

-- --------------------------------------------------------

--
-- Estructura de tabla para la tabla `calificacion`
--

CREATE TABLE `calificacion` (
  `id_calificacion` int(11) NOT NULL,
  `id_actividad` int(11) NOT NULL,
  `id_alumno` int(11) NOT NULL,
  `nota` decimal(4,2) NOT NULL,
  `comentario` text DEFAULT NULL,
  `fecha_calificacion` datetime DEFAULT current_timestamp(),
  `revisado` tinyint(1) DEFAULT 0,
  `created_at` timestamp NULL DEFAULT current_timestamp(),
  `updated_at` timestamp NULL DEFAULT current_timestamp() ON UPDATE current_timestamp()
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_general_ci;

-- --------------------------------------------------------

--
-- Estructura de tabla para la tabla `curso_academico`
--

CREATE TABLE `curso_academico` (
  `id_curso` int(11) NOT NULL,
  `nombre_curso` varchar(100) NOT NULL,
  `fecha_inicio` date NOT NULL,
  `fecha_fin` date NOT NULL,
  `descripcion` text DEFAULT NULL,
  `estado` tinyint(1) DEFAULT 1
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_general_ci;

--
-- Volcado de datos para la tabla `curso_academico`
--

INSERT INTO `curso_academico` (`id_curso`, `nombre_curso`, `fecha_inicio`, `fecha_fin`, `descripcion`, `estado`) VALUES
(1, '2025-2026', '2025-09-01', '2026-06-30', NULL, 1);

-- --------------------------------------------------------

--
-- Estructura de tabla para la tabla `estado_actividad`
--

CREATE TABLE `estado_actividad` (
  `id_estado` int(11) NOT NULL,
  `nombre_estado` varchar(50) NOT NULL
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_general_ci;

--
-- Volcado de datos para la tabla `estado_actividad`
--

INSERT INTO `estado_actividad` (`id_estado`, `nombre_estado`) VALUES
(1, 'Pendiente'),
(2, 'Publicada'),
(3, 'Finalizada');

-- --------------------------------------------------------

--
-- Estructura de tabla para la tabla `grupo`
--

CREATE TABLE `grupo` (
  `id_grupo` int(11) NOT NULL,
  `nombre_grupo` varchar(100) NOT NULL
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_general_ci;

--
-- Volcado de datos para la tabla `grupo`
--

INSERT INTO `grupo` (`id_grupo`, `nombre_grupo`) VALUES
(1, '1º DAM'),
(2, '2º DAM'),
(3, '1º DAW');

-- --------------------------------------------------------

--
-- Estructura de tabla para la tabla `matricula`
--

CREATE TABLE `matricula` (
  `id_matricula` int(11) NOT NULL,
  `id_alumno` int(11) NOT NULL,
  `id_grupo` int(11) NOT NULL,
  `id_curso` int(11) NOT NULL,
  `fecha_matricula` date DEFAULT curdate(),
  `created_at` timestamp NULL DEFAULT current_timestamp(),
  `updated_at` timestamp NULL DEFAULT current_timestamp() ON UPDATE current_timestamp()
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_general_ci;

-- --------------------------------------------------------

--
-- Estructura de tabla para la tabla `modulo`
--

CREATE TABLE `modulo` (
  `id_modulo` int(11) NOT NULL,
  `nombre_modulo` varchar(150) NOT NULL,
  `codigo_modulo` varchar(20) DEFAULT NULL
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_general_ci;

--
-- Volcado de datos para la tabla `modulo`
--

INSERT INTO `modulo` (`id_modulo`, `nombre_modulo`, `codigo_modulo`) VALUES
(1, 'Programación', 'PROG'),
(2, 'Entornos de Desarrollo', 'ED'),
(3, 'Desarrollo Web en Entorno Cliente', 'DWEC');

-- --------------------------------------------------------

--
-- Estructura de tabla para la tabla `periodo_evaluacion`
--

CREATE TABLE `periodo_evaluacion` (
  `id_periodo` int(11) NOT NULL,
  `nombre_periodo` varchar(50) NOT NULL,
  `fecha_inicio` date DEFAULT NULL,
  `fecha_fin` date DEFAULT NULL
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_general_ci;

--
-- Volcado de datos para la tabla `periodo_evaluacion`
--

INSERT INTO `periodo_evaluacion` (`id_periodo`, `nombre_periodo`, `fecha_inicio`, `fecha_fin`) VALUES
(1, '1ª Evaluación', '2025-09-01', '2025-12-22'),
(2, '2ª Evaluación', '2026-01-08', '2026-03-22');

-- --------------------------------------------------------

--
-- Estructura de tabla para la tabla `tipo_actividad`
--

CREATE TABLE `tipo_actividad` (
  `id_tipo` int(11) NOT NULL,
  `nombre_tipo` varchar(50) NOT NULL
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_general_ci;

--
-- Volcado de datos para la tabla `tipo_actividad`
--

INSERT INTO `tipo_actividad` (`id_tipo`, `nombre_tipo`) VALUES
(1, 'Examen'),
(2, 'Práctica'),
(3, 'Proyecto'),
(4, 'Tarea');

-- --------------------------------------------------------

--
-- Estructura de tabla para la tabla `usuario`
--

CREATE TABLE `usuario` (
  `id_usuario` int(11) NOT NULL,
  `nombre` varchar(100) NOT NULL,
  `apellidos` varchar(150) NOT NULL,
  `email` varchar(150) NOT NULL,
  `password` varchar(255) DEFAULT NULL,
  `rol` enum('admin','docente','alumno') NOT NULL DEFAULT 'alumno',
  `estado` enum('activo','inactivo') NOT NULL DEFAULT 'activo',
  `created_at` timestamp NULL DEFAULT current_timestamp(),
  `updated_at` timestamp NULL DEFAULT current_timestamp() ON UPDATE current_timestamp(),
  `token_recuperacion` varchar(255) DEFAULT NULL,
  `token_expiracion` datetime DEFAULT NULL
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_general_ci;

--
-- Volcado de datos para la tabla `usuario`
--

INSERT INTO `usuario` (`id_usuario`, `nombre`, `apellidos`, `email`, `password`, `rol`, `estado`, `created_at`, `updated_at`, `token_recuperacion`, `token_expiracion`) VALUES
(1, 'Admin', 'Sistema', 'admin@dashboard.com', NULL, 'admin', 'activo', '2026-02-03 15:41:25', '2026-02-03 15:41:25', NULL, NULL),
(2, 'Juan', 'Pérez Docente', 'juan.perez@colegio.com', NULL, 'docente', 'activo', '2026-02-03 15:41:25', '2026-02-03 15:41:25', NULL, NULL),
(3, 'María', 'García Alumna', 'maria.garcia@colegio.com', NULL, 'alumno', 'activo', '2026-02-03 15:41:25', '2026-02-03 15:41:25', NULL, NULL),
(4, 'Juan Francisco', 'Santibañez', 'jfherrero@gmail.com', '$2b$10$F09E5rWFMv4IEaFr46a6zuSOUYOfT1a.TUMTOUxi3sOB6oNBPB7U2', 'docente', 'activo', '2026-02-03 16:27:25', '2026-02-03 16:27:25', NULL, NULL),
(5, 'Tester', 'Conflict', 'test_1770136910429@school.com', '$2b$10$bHAe952Nz7q9qAnIat8JT.EOGIHeNDqRfWsvrkn8uZHSmH6BWJu8O', 'docente', 'activo', '2026-02-03 16:41:50', '2026-02-03 16:41:50', NULL, NULL),
(6, 'Carlos', 'Basulto', 'carlos@ejemplo.com', '$2b$10$D7vErGJ2xvyiV5Z/xYSBq.mIzY5aX8cK50qAx2M4NHlf4.ukR.LJy', 'docente', 'activo', '2026-02-09 17:33:36', '2026-02-09 17:33:36', NULL, NULL);

--
-- Índices para tablas volcadas
--

--
-- Indices de la tabla `actividad_evaluable`
--
ALTER TABLE `actividad_evaluable`
  ADD PRIMARY KEY (`id_actividad`),
  ADD KEY `fk_ae_tipo` (`id_tipo`),
  ADD KEY `fk_ae_estado` (`id_estado`),
  ADD KEY `fk_ae_asignacion` (`id_asignacion`),
  ADD KEY `fk_ae_creador` (`creado_por`),
  ADD KEY `fk_ae_periodo` (`id_periodo`);

--
-- Indices de la tabla `actividad_mencion`
--
ALTER TABLE `actividad_mencion`
  ADD PRIMARY KEY (`id_mencion`),
  ADD KEY `fk_am_actividad` (`id_actividad`),
  ADD KEY `fk_am_docente` (`id_docente`);

--
-- Indices de la tabla `asignacion_docente`
--
ALTER TABLE `asignacion_docente`
  ADD PRIMARY KEY (`id_asignacion`),
  ADD KEY `fk_ad_docente` (`id_docente`),
  ADD KEY `fk_ad_modulo` (`id_modulo`),
  ADD KEY `fk_ad_asignatura` (`id_asignatura`),
  ADD KEY `fk_ad_grupo` (`id_grupo`),
  ADD KEY `fk_ad_curso` (`id_curso`);

--
-- Indices de la tabla `asignatura`
--
ALTER TABLE `asignatura`
  ADD PRIMARY KEY (`id_asignatura`);

--
-- Indices de la tabla `aulas`
--
ALTER TABLE `aulas`
  ADD PRIMARY KEY (`id_aula`);

--
-- Indices de la tabla `calificacion`
--
ALTER TABLE `calificacion`
  ADD PRIMARY KEY (`id_calificacion`),
  ADD KEY `fk_cal_actividad` (`id_actividad`),
  ADD KEY `fk_cal_alumno` (`id_alumno`);

--
-- Indices de la tabla `curso_academico`
--
ALTER TABLE `curso_academico`
  ADD PRIMARY KEY (`id_curso`);

--
-- Indices de la tabla `estado_actividad`
--
ALTER TABLE `estado_actividad`
  ADD PRIMARY KEY (`id_estado`);

--
-- Indices de la tabla `grupo`
--
ALTER TABLE `grupo`
  ADD PRIMARY KEY (`id_grupo`);

--
-- Indices de la tabla `matricula`
--
ALTER TABLE `matricula`
  ADD PRIMARY KEY (`id_matricula`),
  ADD KEY `fk_mat_alumno` (`id_alumno`),
  ADD KEY `fk_mat_grupo` (`id_grupo`),
  ADD KEY `fk_mat_curso` (`id_curso`);

--
-- Indices de la tabla `modulo`
--
ALTER TABLE `modulo`
  ADD PRIMARY KEY (`id_modulo`);

--
-- Indices de la tabla `periodo_evaluacion`
--
ALTER TABLE `periodo_evaluacion`
  ADD PRIMARY KEY (`id_periodo`);

--
-- Indices de la tabla `tipo_actividad`
--
ALTER TABLE `tipo_actividad`
  ADD PRIMARY KEY (`id_tipo`);

--
-- Indices de la tabla `usuario`
--
ALTER TABLE `usuario`
  ADD PRIMARY KEY (`id_usuario`),
  ADD UNIQUE KEY `uk_email` (`email`);

--
-- AUTO_INCREMENT de las tablas volcadas
--

--
-- AUTO_INCREMENT de la tabla `actividad_evaluable`
--
ALTER TABLE `actividad_evaluable`
  MODIFY `id_actividad` int(11) NOT NULL AUTO_INCREMENT, AUTO_INCREMENT=29;

--
-- AUTO_INCREMENT de la tabla `actividad_mencion`
--
ALTER TABLE `actividad_mencion`
  MODIFY `id_mencion` int(11) NOT NULL AUTO_INCREMENT, AUTO_INCREMENT=5;

--
-- AUTO_INCREMENT de la tabla `asignacion_docente`
--
ALTER TABLE `asignacion_docente`
  MODIFY `id_asignacion` int(11) NOT NULL AUTO_INCREMENT, AUTO_INCREMENT=2;

--
-- AUTO_INCREMENT de la tabla `asignatura`
--
ALTER TABLE `asignatura`
  MODIFY `id_asignatura` int(11) NOT NULL AUTO_INCREMENT, AUTO_INCREMENT=4;

--
-- AUTO_INCREMENT de la tabla `aulas`
--
ALTER TABLE `aulas`
  MODIFY `id_aula` int(11) NOT NULL AUTO_INCREMENT, AUTO_INCREMENT=43;

--
-- AUTO_INCREMENT de la tabla `calificacion`
--
ALTER TABLE `calificacion`
  MODIFY `id_calificacion` int(11) NOT NULL AUTO_INCREMENT;

--
-- AUTO_INCREMENT de la tabla `curso_academico`
--
ALTER TABLE `curso_academico`
  MODIFY `id_curso` int(11) NOT NULL AUTO_INCREMENT, AUTO_INCREMENT=2;

--
-- AUTO_INCREMENT de la tabla `estado_actividad`
--
ALTER TABLE `estado_actividad`
  MODIFY `id_estado` int(11) NOT NULL AUTO_INCREMENT, AUTO_INCREMENT=4;

--
-- AUTO_INCREMENT de la tabla `grupo`
--
ALTER TABLE `grupo`
  MODIFY `id_grupo` int(11) NOT NULL AUTO_INCREMENT, AUTO_INCREMENT=4;

--
-- AUTO_INCREMENT de la tabla `matricula`
--
ALTER TABLE `matricula`
  MODIFY `id_matricula` int(11) NOT NULL AUTO_INCREMENT;

--
-- AUTO_INCREMENT de la tabla `modulo`
--
ALTER TABLE `modulo`
  MODIFY `id_modulo` int(11) NOT NULL AUTO_INCREMENT, AUTO_INCREMENT=4;

--
-- AUTO_INCREMENT de la tabla `periodo_evaluacion`
--
ALTER TABLE `periodo_evaluacion`
  MODIFY `id_periodo` int(11) NOT NULL AUTO_INCREMENT, AUTO_INCREMENT=3;

--
-- AUTO_INCREMENT de la tabla `tipo_actividad`
--
ALTER TABLE `tipo_actividad`
  MODIFY `id_tipo` int(11) NOT NULL AUTO_INCREMENT, AUTO_INCREMENT=5;

--
-- AUTO_INCREMENT de la tabla `usuario`
--
ALTER TABLE `usuario`
  MODIFY `id_usuario` int(11) NOT NULL AUTO_INCREMENT, AUTO_INCREMENT=7;

--
-- Restricciones para tablas volcadas
--

--
-- Filtros para la tabla `actividad_evaluable`
--
ALTER TABLE `actividad_evaluable`
  ADD CONSTRAINT `fk_ae_asignacion` FOREIGN KEY (`id_asignacion`) REFERENCES `asignacion_docente` (`id_asignacion`) ON DELETE CASCADE,
  ADD CONSTRAINT `fk_ae_creador` FOREIGN KEY (`creado_por`) REFERENCES `usuario` (`id_usuario`) ON DELETE CASCADE,
  ADD CONSTRAINT `fk_ae_estado` FOREIGN KEY (`id_estado`) REFERENCES `estado_actividad` (`id_estado`),
  ADD CONSTRAINT `fk_ae_periodo` FOREIGN KEY (`id_periodo`) REFERENCES `periodo_evaluacion` (`id_periodo`) ON DELETE SET NULL,
  ADD CONSTRAINT `fk_ae_tipo` FOREIGN KEY (`id_tipo`) REFERENCES `tipo_actividad` (`id_tipo`);

--
-- Filtros para la tabla `actividad_mencion`
--
ALTER TABLE `actividad_mencion`
  ADD CONSTRAINT `fk_am_actividad` FOREIGN KEY (`id_actividad`) REFERENCES `actividad_evaluable` (`id_actividad`) ON DELETE CASCADE,
  ADD CONSTRAINT `fk_am_docente` FOREIGN KEY (`id_docente`) REFERENCES `usuario` (`id_usuario`) ON DELETE CASCADE;

--
-- Filtros para la tabla `asignacion_docente`
--
ALTER TABLE `asignacion_docente`
  ADD CONSTRAINT `fk_ad_asignatura` FOREIGN KEY (`id_asignatura`) REFERENCES `asignatura` (`id_asignatura`) ON DELETE SET NULL,
  ADD CONSTRAINT `fk_ad_curso` FOREIGN KEY (`id_curso`) REFERENCES `curso_academico` (`id_curso`) ON DELETE CASCADE,
  ADD CONSTRAINT `fk_ad_docente` FOREIGN KEY (`id_docente`) REFERENCES `usuario` (`id_usuario`) ON DELETE CASCADE,
  ADD CONSTRAINT `fk_ad_grupo` FOREIGN KEY (`id_grupo`) REFERENCES `grupo` (`id_grupo`) ON DELETE CASCADE,
  ADD CONSTRAINT `fk_ad_modulo` FOREIGN KEY (`id_modulo`) REFERENCES `modulo` (`id_modulo`) ON DELETE SET NULL;

--
-- Filtros para la tabla `calificacion`
--
ALTER TABLE `calificacion`
  ADD CONSTRAINT `fk_cal_actividad` FOREIGN KEY (`id_actividad`) REFERENCES `actividad_evaluable` (`id_actividad`) ON DELETE CASCADE,
  ADD CONSTRAINT `fk_cal_alumno` FOREIGN KEY (`id_alumno`) REFERENCES `usuario` (`id_usuario`) ON DELETE CASCADE;

--
-- Filtros para la tabla `matricula`
--
ALTER TABLE `matricula`
  ADD CONSTRAINT `fk_mat_alumno` FOREIGN KEY (`id_alumno`) REFERENCES `usuario` (`id_usuario`) ON DELETE CASCADE,
  ADD CONSTRAINT `fk_mat_curso` FOREIGN KEY (`id_curso`) REFERENCES `curso_academico` (`id_curso`) ON DELETE CASCADE,
  ADD CONSTRAINT `fk_mat_grupo` FOREIGN KEY (`id_grupo`) REFERENCES `grupo` (`id_grupo`) ON DELETE CASCADE;
COMMIT;

/*!40101 SET CHARACTER_SET_CLIENT=@OLD_CHARACTER_SET_CLIENT */;
/*!40101 SET CHARACTER_SET_RESULTS=@OLD_CHARACTER_SET_RESULTS */;
/*!40101 SET COLLATION_CONNECTION=@OLD_COLLATION_CONNECTION */;
