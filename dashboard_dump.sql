SET FOREIGN_KEY_CHECKS=0;

DROP TABLE IF EXISTS `actividad_evaluable`;
CREATE TABLE `actividad_evaluable` (
  `id_actividad` int(11) NOT NULL AUTO_INCREMENT,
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
  `updated_at` timestamp NULL DEFAULT current_timestamp() ON UPDATE current_timestamp(),
  PRIMARY KEY (`id_actividad`),
  KEY `fk_ae_tipo` (`id_tipo`),
  KEY `fk_ae_estado` (`id_estado`),
  KEY `fk_ae_asignacion` (`id_asignacion`),
  KEY `fk_ae_creador` (`creado_por`),
  KEY `fk_ae_periodo` (`id_periodo`),
  CONSTRAINT `fk_ae_asignacion` FOREIGN KEY (`id_asignacion`) REFERENCES `asignacion_docente` (`id_asignacion`) ON DELETE CASCADE,
  CONSTRAINT `fk_ae_creador` FOREIGN KEY (`creado_por`) REFERENCES `usuario` (`id_usuario`) ON DELETE CASCADE,
  CONSTRAINT `fk_ae_estado` FOREIGN KEY (`id_estado`) REFERENCES `estado_actividad` (`id_estado`),
  CONSTRAINT `fk_ae_periodo` FOREIGN KEY (`id_periodo`) REFERENCES `periodo_evaluacion` (`id_periodo`) ON DELETE SET NULL,
  CONSTRAINT `fk_ae_tipo` FOREIGN KEY (`id_tipo`) REFERENCES `tipo_actividad` (`id_tipo`)
) ENGINE=InnoDB AUTO_INCREMENT=29 DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_general_ci;

INSERT INTO `actividad_evaluable` VALUES (15, 'pruebamencion2', '', '22', '2026-02-09 08:00:00', '2026-02-09 18:02:00', 1, 1, 1, 1, '0.00', NULL, '2026-02-09 17:02:43', '2026-02-09 17:02:43'),
(19, 'prueba', '', '1', '2026-02-10 08:00:00', '2026-02-10 17:26:00', 1, 1, 1, 1, '0.00', NULL, '2026-02-09 17:26:55', '2026-02-09 17:26:55'),
(20, 'prueba', '', '23', '2026-02-13 08:00:00', '2026-02-13 17:44:00', 2, 1, 1, 1, '0.00', NULL, '2026-02-09 17:44:58', '2026-02-09 17:44:58'),
(22, 'prueba', '', '14', '2026-02-09 20:00:00', '2026-02-09 21:47:00', 2, 1, 1, 1, '0.00', NULL, '2026-02-09 17:47:45', '2026-02-09 17:47:45'),
(24, 'prueva', '', '13', '2026-02-11 08:00:00', '2026-02-11 09:00:00', 1, 1, 1, 4, '0.00', NULL, '2026-02-09 17:52:50', '2026-02-09 17:52:50'),
(27, 'Tarea Test Carlos', 'Descripcion test', '11', '2026-02-10 08:00:00', '2026-02-10 09:00:00', 1, 1, 1, 5, '0.00', NULL, '2026-02-09 17:58:02', '2026-02-09 17:58:02'),
(28, 'prueba', '', '16', '2026-02-12 08:00:00', '2026-02-12 18:01:00', 1, 1, 1, 6, '0.00', NULL, '2026-02-09 18:02:06', '2026-02-09 18:02:06');

DROP TABLE IF EXISTS `actividad_mencion`;
CREATE TABLE `actividad_mencion` (
  `id_mencion` int(11) NOT NULL AUTO_INCREMENT,
  `id_actividad` int(11) NOT NULL,
  `id_docente` int(11) NOT NULL,
  `created_at` timestamp NULL DEFAULT current_timestamp(),
  PRIMARY KEY (`id_mencion`),
  KEY `fk_am_actividad` (`id_actividad`),
  KEY `fk_am_docente` (`id_docente`),
  CONSTRAINT `fk_am_actividad` FOREIGN KEY (`id_actividad`) REFERENCES `actividad_evaluable` (`id_actividad`) ON DELETE CASCADE,
  CONSTRAINT `fk_am_docente` FOREIGN KEY (`id_docente`) REFERENCES `usuario` (`id_usuario`) ON DELETE CASCADE
) ENGINE=InnoDB AUTO_INCREMENT=5 DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_general_ci;

INSERT INTO `actividad_mencion` VALUES (2, 15, 4, '2026-02-09 17:02:43'),
(3, 20, 4, '2026-02-09 17:44:58'),
(4, 20, 6, '2026-02-09 17:44:58');

DROP TABLE IF EXISTS `asignacion_docente`;
CREATE TABLE `asignacion_docente` (
  `id_asignacion` int(11) NOT NULL AUTO_INCREMENT,
  `id_docente` int(11) NOT NULL,
  `id_modulo` int(11) DEFAULT NULL,
  `id_asignatura` int(11) DEFAULT NULL,
  `id_grupo` int(11) NOT NULL,
  `id_curso` int(11) NOT NULL,
  `horas_asignadas` int(11) DEFAULT 0,
  `fecha_inicio` date DEFAULT NULL,
  `fecha_fin` date DEFAULT NULL,
  `created_at` timestamp NULL DEFAULT current_timestamp(),
  `updated_at` timestamp NULL DEFAULT current_timestamp() ON UPDATE current_timestamp(),
  PRIMARY KEY (`id_asignacion`),
  KEY `fk_ad_docente` (`id_docente`),
  KEY `fk_ad_modulo` (`id_modulo`),
  KEY `fk_ad_asignatura` (`id_asignatura`),
  KEY `fk_ad_grupo` (`id_grupo`),
  KEY `fk_ad_curso` (`id_curso`),
  CONSTRAINT `fk_ad_asignatura` FOREIGN KEY (`id_asignatura`) REFERENCES `asignatura` (`id_asignatura`) ON DELETE SET NULL,
  CONSTRAINT `fk_ad_curso` FOREIGN KEY (`id_curso`) REFERENCES `curso_academico` (`id_curso`) ON DELETE CASCADE,
  CONSTRAINT `fk_ad_docente` FOREIGN KEY (`id_docente`) REFERENCES `usuario` (`id_usuario`) ON DELETE CASCADE,
  CONSTRAINT `fk_ad_grupo` FOREIGN KEY (`id_grupo`) REFERENCES `grupo` (`id_grupo`) ON DELETE CASCADE,
  CONSTRAINT `fk_ad_modulo` FOREIGN KEY (`id_modulo`) REFERENCES `modulo` (`id_modulo`) ON DELETE SET NULL
) ENGINE=InnoDB AUTO_INCREMENT=2 DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_general_ci;

INSERT INTO `asignacion_docente` VALUES (1, 2, 1, 1, 1, 1, 200, NULL, NULL, '2026-02-03 15:41:25', '2026-02-03 15:41:25');

DROP TABLE IF EXISTS `asignatura`;
CREATE TABLE `asignatura` (
  `id_asignatura` int(11) NOT NULL AUTO_INCREMENT,
  `nombre` varchar(150) NOT NULL,
  `color` varchar(20) DEFAULT '#3498db',
  PRIMARY KEY (`id_asignatura`)
) ENGINE=InnoDB AUTO_INCREMENT=4 DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_general_ci;

INSERT INTO `asignatura` VALUES (1, 'Programación', '#e74c3c'),
(2, 'Entornos de Desarrollo', '#8e44ad'),
(3, 'Desarrollo Web Cliente', '#2ecc71');

DROP TABLE IF EXISTS `aulas`;
CREATE TABLE `aulas` (
  `id_aula` int(11) NOT NULL AUTO_INCREMENT,
  `nombre` varchar(50) NOT NULL,
  PRIMARY KEY (`id_aula`)
) ENGINE=InnoDB AUTO_INCREMENT=43 DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_general_ci;

INSERT INTO `aulas` VALUES (1, 'Aula 1'),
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

DROP TABLE IF EXISTS `calificacion`;
CREATE TABLE `calificacion` (
  `id_calificacion` int(11) NOT NULL AUTO_INCREMENT,
  `id_actividad` int(11) NOT NULL,
  `id_alumno` int(11) NOT NULL,
  `nota` decimal(4,2) NOT NULL,
  `comentario` text DEFAULT NULL,
  `fecha_calificacion` datetime DEFAULT current_timestamp(),
  `revisado` tinyint(1) DEFAULT 0,
  `created_at` timestamp NULL DEFAULT current_timestamp(),
  `updated_at` timestamp NULL DEFAULT current_timestamp() ON UPDATE current_timestamp(),
  PRIMARY KEY (`id_calificacion`),
  KEY `fk_cal_actividad` (`id_actividad`),
  KEY `fk_cal_alumno` (`id_alumno`),
  CONSTRAINT `fk_cal_actividad` FOREIGN KEY (`id_actividad`) REFERENCES `actividad_evaluable` (`id_actividad`) ON DELETE CASCADE,
  CONSTRAINT `fk_cal_alumno` FOREIGN KEY (`id_alumno`) REFERENCES `usuario` (`id_usuario`) ON DELETE CASCADE
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_general_ci;

DROP TABLE IF EXISTS `curso_academico`;
CREATE TABLE `curso_academico` (
  `id_curso` int(11) NOT NULL AUTO_INCREMENT,
  `nombre_curso` varchar(100) NOT NULL,
  `fecha_inicio` date NOT NULL,
  `fecha_fin` date NOT NULL,
  `descripcion` text DEFAULT NULL,
  `estado` tinyint(1) DEFAULT 1,
  PRIMARY KEY (`id_curso`)
) ENGINE=InnoDB AUTO_INCREMENT=2 DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_general_ci;

INSERT INTO `curso_academico` VALUES (1, '2025-2026', '2025-08-31 22:00:00', '2026-06-29 22:00:00', NULL, 1);

DROP TABLE IF EXISTS `estado_actividad`;
CREATE TABLE `estado_actividad` (
  `id_estado` int(11) NOT NULL AUTO_INCREMENT,
  `nombre_estado` varchar(50) NOT NULL,
  PRIMARY KEY (`id_estado`)
) ENGINE=InnoDB AUTO_INCREMENT=4 DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_general_ci;

INSERT INTO `estado_actividad` VALUES (1, 'Pendiente'),
(2, 'Publicada'),
(3, 'Finalizada');

DROP TABLE IF EXISTS `grupo`;
CREATE TABLE `grupo` (
  `id_grupo` int(11) NOT NULL AUTO_INCREMENT,
  `nombre_grupo` varchar(100) NOT NULL,
  PRIMARY KEY (`id_grupo`)
) ENGINE=InnoDB AUTO_INCREMENT=4 DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_general_ci;

INSERT INTO `grupo` VALUES (1, '1º DAM'),
(2, '2º DAM'),
(3, '1º DAW');

DROP TABLE IF EXISTS `matricula`;
CREATE TABLE `matricula` (
  `id_matricula` int(11) NOT NULL AUTO_INCREMENT,
  `id_alumno` int(11) NOT NULL,
  `id_grupo` int(11) NOT NULL,
  `id_curso` int(11) NOT NULL,
  `fecha_matricula` date DEFAULT curdate(),
  `created_at` timestamp NULL DEFAULT current_timestamp(),
  `updated_at` timestamp NULL DEFAULT current_timestamp() ON UPDATE current_timestamp(),
  PRIMARY KEY (`id_matricula`),
  KEY `fk_mat_alumno` (`id_alumno`),
  KEY `fk_mat_grupo` (`id_grupo`),
  KEY `fk_mat_curso` (`id_curso`),
  CONSTRAINT `fk_mat_alumno` FOREIGN KEY (`id_alumno`) REFERENCES `usuario` (`id_usuario`) ON DELETE CASCADE,
  CONSTRAINT `fk_mat_curso` FOREIGN KEY (`id_curso`) REFERENCES `curso_academico` (`id_curso`) ON DELETE CASCADE,
  CONSTRAINT `fk_mat_grupo` FOREIGN KEY (`id_grupo`) REFERENCES `grupo` (`id_grupo`) ON DELETE CASCADE
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_general_ci;

DROP TABLE IF EXISTS `modulo`;
CREATE TABLE `modulo` (
  `id_modulo` int(11) NOT NULL AUTO_INCREMENT,
  `nombre_modulo` varchar(150) NOT NULL,
  `codigo_modulo` varchar(20) DEFAULT NULL,
  PRIMARY KEY (`id_modulo`)
) ENGINE=InnoDB AUTO_INCREMENT=4 DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_general_ci;

INSERT INTO `modulo` VALUES (1, 'Programación', 'PROG'),
(2, 'Entornos de Desarrollo', 'ED'),
(3, 'Desarrollo Web en Entorno Cliente', 'DWEC');

DROP TABLE IF EXISTS `periodo_evaluacion`;
CREATE TABLE `periodo_evaluacion` (
  `id_periodo` int(11) NOT NULL AUTO_INCREMENT,
  `nombre_periodo` varchar(50) NOT NULL,
  `fecha_inicio` date DEFAULT NULL,
  `fecha_fin` date DEFAULT NULL,
  PRIMARY KEY (`id_periodo`)
) ENGINE=InnoDB AUTO_INCREMENT=3 DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_general_ci;

INSERT INTO `periodo_evaluacion` VALUES (1, '1ª Evaluación', '2025-08-31 22:00:00', '2025-12-21 23:00:00'),
(2, '2ª Evaluación', '2026-01-07 23:00:00', '2026-03-21 23:00:00');

DROP TABLE IF EXISTS `tipo_actividad`;
CREATE TABLE `tipo_actividad` (
  `id_tipo` int(11) NOT NULL AUTO_INCREMENT,
  `nombre_tipo` varchar(50) NOT NULL,
  PRIMARY KEY (`id_tipo`)
) ENGINE=InnoDB AUTO_INCREMENT=5 DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_general_ci;

INSERT INTO `tipo_actividad` VALUES (1, 'Examen'),
(2, 'Práctica'),
(3, 'Proyecto'),
(4, 'Tarea');

DROP TABLE IF EXISTS `usuario`;
CREATE TABLE `usuario` (
  `id_usuario` int(11) NOT NULL AUTO_INCREMENT,
  `nombre` varchar(100) NOT NULL,
  `apellidos` varchar(150) NOT NULL,
  `email` varchar(150) NOT NULL,
  `password` varchar(255) DEFAULT NULL,
  `rol` enum('admin','docente','alumno') NOT NULL DEFAULT 'alumno',
  `estado` enum('activo','inactivo') NOT NULL DEFAULT 'activo',
  `created_at` timestamp NULL DEFAULT current_timestamp(),
  `updated_at` timestamp NULL DEFAULT current_timestamp() ON UPDATE current_timestamp(),
  `token_recuperacion` varchar(255) DEFAULT NULL,
  `token_expiracion` datetime DEFAULT NULL,
  PRIMARY KEY (`id_usuario`),
  UNIQUE KEY `uk_email` (`email`)
) ENGINE=InnoDB AUTO_INCREMENT=7 DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_general_ci;

INSERT INTO `usuario` VALUES (1, 'Admin', 'Sistema', 'admin@dashboard.com', NULL, 'admin', 'activo', '2026-02-03 15:41:25', '2026-02-03 15:41:25', NULL, NULL),
(2, 'Juan', 'Pérez Docente', 'juan.perez@colegio.com', NULL, 'docente', 'activo', '2026-02-03 15:41:25', '2026-02-03 15:41:25', NULL, NULL),
(3, 'María', 'García Alumna', 'maria.garcia@colegio.com', NULL, 'alumno', 'activo', '2026-02-03 15:41:25', '2026-02-03 15:41:25', NULL, NULL),
(4, 'Juan Francisco', 'Santibañez', 'jfherrero@gmail.com', '$2b$10$F09E5rWFMv4IEaFr46a6zuSOUYOfT1a.TUMTOUxi3sOB6oNBPB7U2', 'docente', 'activo', '2026-02-03 16:27:25', '2026-02-03 16:27:25', NULL, NULL),
(5, 'Tester', 'Conflict', 'test_1770136910429@school.com', '$2b$10$bHAe952Nz7q9qAnIat8JT.EOGIHeNDqRfWsvrkn8uZHSmH6BWJu8O', 'docente', 'activo', '2026-02-03 16:41:50', '2026-02-03 16:41:50', NULL, NULL),
(6, 'Carlos', 'Basulto', 'carlos@ejemplo.com', '$2b$10$D7vErGJ2xvyiV5Z/xYSBq.mIzY5aX8cK50qAx2M4NHlf4.ukR.LJy', 'docente', 'activo', '2026-02-09 17:33:36', '2026-02-09 17:33:36', NULL, NULL);

SET FOREIGN_KEY_CHECKS=1;
