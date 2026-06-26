-- phpMyAdmin SQL Dump
-- version 5.2.1
-- https://www.phpmyadmin.net/
--
-- Servidor: 127.0.0.1
-- Tiempo de generación: 26-06-2026 a las 15:25:45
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
-- Base de datos: `registro de biblioteca`
--

-- --------------------------------------------------------

--
-- Estructura de tabla para la tabla `genero`
--

CREATE TABLE `genero` (
  `id_Generos` varchar(70) NOT NULL,
  `Genero` varchar(50) NOT NULL,
  `Descripcion` varchar(70) NOT NULL
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_general_ci;

-- --------------------------------------------------------

--
-- Estructura de tabla para la tabla `libros`
--

CREATE TABLE `libros` (
  `id_Libros` int(11) NOT NULL,
  `nombre del libro` varchar(70) NOT NULL,
  `autor` varchar(10) NOT NULL,
  `año de publicacion` date NOT NULL,
  `cantidad disponible` int(11) NOT NULL
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_general_ci;

--
-- Volcado de datos para la tabla `libros`
--

INSERT INTO `libros` (`id_Libros`, `nombre del libro`, `autor`, `año de publicacion`, `cantidad disponible`) VALUES
(4, 'cien años de soledad', 'Gabriel Ga', '2026-06-01', 5),
(5, 'culpa mia', 'Maria Corr', '2017-06-14', 3),
(7, 'Don Quijote de la mancha', 'miguel de ', '2017-06-07', 7),
(8, 'El principito', 'antonio sa', '2017-06-14', 0),
(9, 'Pedro paramo', 'Juan Rulfo', '2026-06-28', 2),
(10, 'cronica de una muerte anunciada', 'Gabriel Ma', '2018-06-13', 8),
(11, 'Rayuela', 'Julio cort', '2017-06-14', 4),
(12, 'ficciones', 'jorge luis', '2025-09-07', 0),
(13, 'La ciudad y los perros', 'mario varg', '2020-06-23', 0),
(14, 'La casa de los espiritus', 'isabel ', '2026-04-08', 15),
(15, ' orgullo y perjuicio', 'jane Auste', '2023-03-15', 5),
(16, 'Dracula', 'Bram Stoke', '2020-09-17', 1),
(17, 'El gran Gastsby', 'Scott ', '2019-08-07', 8),
(18, 'La sombra del viento ', 'Carlos Rui', '2017-12-20', 6),
(19, 'bajo la misma estrella', 'Suzanne co', '2026-10-22', 5);

-- --------------------------------------------------------

--
-- Estructura de tabla para la tabla `prestamos`
--

CREATE TABLE `prestamos` (
  `id_usuarios` varchar(70) NOT NULL,
  `id_libros` varchar(50) NOT NULL,
  `Fecha de salida` date NOT NULL,
  `Fecha de entrega` varchar(70) NOT NULL
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_general_ci;

-- --------------------------------------------------------

--
-- Estructura de tabla para la tabla `usuarios`
--

CREATE TABLE `usuarios` (
  `id_usuarios` varchar(50) NOT NULL,
  `Nombre` varchar(70) NOT NULL,
  `correo` varchar(10) NOT NULL,
  `Telefono` int(70) NOT NULL,
  `fecha de registro` date NOT NULL
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_general_ci;

--
-- Índices para tablas volcadas
--

--
-- Indices de la tabla `genero`
--
ALTER TABLE `genero`
  ADD PRIMARY KEY (`id_Generos`);

--
-- Indices de la tabla `libros`
--
ALTER TABLE `libros`
  ADD PRIMARY KEY (`id_Libros`);

--
-- Indices de la tabla `prestamos`
--
ALTER TABLE `prestamos`
  ADD PRIMARY KEY (`id_usuarios`);

--
-- Indices de la tabla `usuarios`
--
ALTER TABLE `usuarios`
  ADD PRIMARY KEY (`id_usuarios`);

--
-- AUTO_INCREMENT de las tablas volcadas
--

--
-- AUTO_INCREMENT de la tabla `libros`
--
ALTER TABLE `libros`
  MODIFY `id_Libros` int(11) NOT NULL AUTO_INCREMENT, AUTO_INCREMENT=20;
COMMIT;

/*!40101 SET CHARACTER_SET_CLIENT=@OLD_CHARACTER_SET_CLIENT */;
/*!40101 SET CHARACTER_SET_RESULTS=@OLD_CHARACTER_SET_RESULTS */;
/*!40101 SET COLLATION_CONNECTION=@OLD_COLLATION_CONNECTION */;
