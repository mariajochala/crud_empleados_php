-- phpMyAdmin SQL Dump
-- version 5.2.0
-- https://www.phpmyadmin.net/
--
-- Servidor: 127.0.0.1
-- Tiempo de generación: 23-04-2024 a las 07:02:27
-- Versión del servidor: 10.4.27-MariaDB
-- Versión de PHP: 8.1.1

SET SQL_MODE = "NO_AUTO_VALUE_ON_ZERO";
START TRANSACTION;
SET time_zone = "+00:00";


/*!40101 SET @OLD_CHARACTER_SET_CLIENT=@@CHARACTER_SET_CLIENT */;
/*!40101 SET @OLD_CHARACTER_SET_RESULTS=@@CHARACTER_SET_RESULTS */;
/*!40101 SET @OLD_COLLATION_CONNECTION=@@COLLATION_CONNECTION */;
/*!40101 SET NAMES utf8mb4 */;

--
-- Base de datos: `provedatos`
--

-- --------------------------------------------------------

--
-- Estructura de tabla para la tabla `empleados`
--

CREATE TABLE `empleados` (
  `id_empleado` int(11) NOT NULL,
  `nombres` varchar(50) NOT NULL,
  `apellidos` varchar(50) NOT NULL,
  `cedula` varchar(10) NOT NULL,
  `provincia_domicilio` varchar(20) NOT NULL,
  `fecha_nacimiento` date NOT NULL,
  `correo` varchar(100) NOT NULL,
  `observacion_personal` varchar(100) DEFAULT NULL,
  `foto` varchar(255) DEFAULT NULL,
  `fecha_ingreso` date NOT NULL,
  `cargo` varchar(50) NOT NULL,
  `departamento` varchar(50) NOT NULL,
  `provincia_trabajo` varchar(20) NOT NULL,
  `sueldo` float NOT NULL,
  `jornada_parcial` varchar(10) NOT NULL,
  `estado` varchar(30) NOT NULL,
  `observacion_laboral` varchar(100) DEFAULT NULL
) ENGINE=InnoDB DEFAULT CHARSET=utf8 COLLATE=utf8_general_ci;

--
-- Volcado de datos para la tabla `empleados`
--

INSERT INTO `empleados` (`id_empleado`, `nombres`, `apellidos`, `cedula`, `provincia_domicilio`, `fecha_nacimiento`, `correo`, `observacion_personal`, `foto`, `fecha_ingreso`, `cargo`, `departamento`, `provincia_trabajo`, `sueldo`, `jornada_parcial`, `estado`, `observacion_laboral`) VALUES
(6, 'María José', 'Chalá', '1727681775', 'Pichincha', '2001-10-10', 'mariajochala@gmail.com', '', '0b0c5a9be9.png', '2024-04-10', 'Programadora', 'Sistemas', 'Pichincha', 600, 'No', 'Vigente', ''),
(7, 'Lucas', 'Almeida', '1727681788', 'Santa Elena', '1999-04-02', 'lucas.almeida@gmail.com', '', '46137a0edd.png', '2024-04-01', 'Programador Senior', 'Sistemas', 'Santa Elena', 800, 'Si', 'Vigente', '');

-- --------------------------------------------------------

--
-- Estructura de tabla para la tabla `provincias`
--

CREATE TABLE `provincias` (
  `id_provincia` int(11) NOT NULL,
  `nombre_provincia` varchar(20) NOT NULL,
  `capital_provincia` varchar(20) NOT NULL,
  `descripcion_provincia` varchar(150) NOT NULL,
  `poblacion_provincia` int(11) NOT NULL,
  `superficie_provincia` float NOT NULL,
  `latitud_provincia` float NOT NULL,
  `longitud_provincia` float NOT NULL,
  `id_region` int(11) NOT NULL
) ENGINE=InnoDB DEFAULT CHARSET=utf8 COLLATE=utf8_general_ci;

--
-- Volcado de datos para la tabla `provincias`
--

INSERT INTO `provincias` (`id_provincia`, `nombre_provincia`, `capital_provincia`, `descripcion_provincia`, `poblacion_provincia`, `superficie_provincia`, `latitud_provincia`, `longitud_provincia`, `id_region`) VALUES
(1, 'Azuay', 'Cuenca', 'Es\r\nllamada la Atenas del Ecuador por su arquitectura, su diversidad cultural, su aporte a\r\nlas artes, ciencias y letras ecuatorianas y por ser el lug', 569, 122, -2.90222, 0, 1),
(2, 'Bolivar', 'Guaranda', 'Bolívar es una provincias del centro de Ecuador, en la cordillera\r\noccidental de los Andes. Su capital es la ciudad de Guaranda. La provincias de Bolí', 183, 3254, -1.6, 0, 1),
(3, 'Cañar', 'Azoguez', 'La\r\nprovincias destaca como uno de los sitios turísticos más importantes del país,\r\ndestacándose entre otros la Fortaleza de Ingapirca, la Laguna de C', 33848, 3908, -2.73333, -78.8333, 1),
(4, 'Carchi', 'Tulcán', 'Carchi es una provincias ecuatoriana situada al norte del Ecuador en\r\nla frontera con Colombia. Su capital es la ciudad de Tulcán. Forma parte de la r', 82734, 3783, 0.811667, -77.7186, 1),
(5, 'Chimborazo', 'Riobamba', 'En esta provincias se encuentran varias de las cumbres más\r\nelevadas del país, como el Carihuairazo, el Altar, Igualata, Sangay, entre otros, que en\r\n', 223586, 6487, -1.66667, 0, 1),
(6, 'Cotopaxi', 'Latacunga', 'La provincias toma el nombre del volcán más grande e importante\r\nde su territorio, el volcán Cotopaxi. Cotopaxi se encuentra dividida políticamente en', 409, 6569, -0.933333, -78.6167, 1),
(7, 'El\r\nOro', 'Machala', 'La capital de la provincias de El Oro es la ciudad de Machala, quinta\r\nciudad del país, considerada como la capital bananera del mundo\r\n.', 260528, 6188, -3.26667, -79.9667, 2),
(8, 'Esmeraldas', 'Esmeraldas', 'provincias del Ecuador situada en su costa noroccidental,\r\nconocida popularmente como la provincias verde. Sucapital homónima es uno de los puertos\r\np', 189504, 15, -0.966667, 0, 2),
(9, 'Galápagos', 'P.\r\nBaquerizo Moreno', 'Es el mayor centro turístico del Ecuador, así como también una de las\r\nreservas ecológicas más grandes e importantes del planeta. Con sus 26.640 habit', 5600, 8010, -0.666667, 0, 3),
(10, 'Guayas', 'Guayaquil', 'Es el mayor centro comercial e industrial del Ecuador. Con sus\r\n3,8 millones de habitantes, Guayas es la provincias más poblada del país, constituyénd', 2526927, 17139, -2.2, 0, 2),
(11, 'Imbabura', 'Ibarra', 'La provincias también es conocida por sus contrastes poblacionales\r\nes así que la población está marcada por diferentes factores demográficos, además ', 181722, 4599, 0.35, 0, 1),
(12, 'Loja', 'Loja', 'Loja\r\nes una ciudad del Ecuador, capital de la provincias y cantón Loja, tiene una rica\r\ntradición en las artes, y por esta razón es conocida como la ', 207, 57, -3.833, -80.067, 1),
(13, 'Los\r\nRios', 'Babahoyo', 'Los Ríos, oficialmente provincias de Los Ríos, es una de las 24\r\nprovinciass de la República del Ecuador, localizada en la Región Costa del país. Su\r\n', 778115, 6254, -1.76667, 0, 2),
(14, 'Manabí', 'Portoviejo', 'Manabí es una provincias ecuatoriana localizada en el\r\nemplazamiento centro-noroeste del Ecuador continental, cuya unidad jurídica se ubica en\r\nla reg', 1369780, 18400, -1.05222, -80.4506, 2),
(15, 'Morona\r\nSantiago', 'Macas', 'Morona Santiago (nombre oficial provincias de Morona Santiago) es una\r\nde las 24 provinciass que conforman la República del Ecuador. Es una provincias', 147940, 25690, -2.36667, 0, 4),
(16, 'Napo', 'Tena', 'La\r\nprovincias de Napo es una de las provinciass de la Región Centro Norte (Ecuador), de la\r\nRepública del Ecuador, situada en la región amazónica ecu', 103697, 13271, 0.989, -77.8159, 4),
(17, 'Orellana', 'Francisco\r\nde Orella', 'Orellana, provincias de la Región Centro Norte (Ecuador), Ecuador, La\r\ncapital de la provincias es El Coca más conocida como «Coca». Al norte limita c', 136396, 20773, -0.933333, 0, 4),
(18, 'Pastaza', 'Puyo', 'Pastaza, oficialmente provincias de Pastaza, es una de las 24\r\nprovinciass que conforman la República del Ecuador, situada en laRegión Amazónica del\r\n', 83933, 29520, -1.06667, 0, 4),
(19, 'Pichincha', 'Quito', 'La provincias de Pichincha es una de las 24 provinciass que\r\nconforman la República del Ecuador. Se encuentra ubicada al norte del país, en la zona\r\ng', 2576287, 9612, -0.25, -78.5833, 1),
(20, 'Santa Elena', 'Santa\r\nElena', 'Santa Elena es una provincias de la costa de Ecuador creada el 7 de noviembre de\r\n2007, la más reciente de las 24 actuales, con territorios que anteri', 308693, 3763, 0, -80.8583, 2),
(21, 'Santo Domingo de los', 'Santo Domingo', 'La provincias de Santo Domingo de los Tsáchilas es una de las\r\nprovinciass de la República del Ecuador y forma parte de laRegión Costa, históricamente', 410937, 4180, -0.333333, -79.25, 2),
(22, 'Sucumbios', 'Nueva\r\nLoja', 'Sucumbíos es una provincias del nor-oriente del Ecuador. Su capital es Nueva Loja.\r\nEs una de las principales provinciass que proveen al Estado ecuato', 176472, 18612, -0.083333, 0, 4),
(23, 'Tungurahua', 'Ambato', 'Tungurahua, oficialmente provincias de Tungurahua, es una de las\r\n24 provinciass que conforman la República del Ecuador. Se encuentra al centro del pa', 504583, 3334, 0, -78.6167, 1),
(24, 'Zamora\r\nChimchipe', 'Zamora', 'Zamora Chinchipe es una provincias de Ecuador ubicada en el suroriente de la Amazonía ecuatoriana, que limita con la provincias de Morona Santiago al\r', 91376, 10556, -2.88333, -79, 4);

-- --------------------------------------------------------

--
-- Estructura de tabla para la tabla `region`
--

CREATE TABLE `region` (
  `id_region` int(11) NOT NULL,
  `nombre_region` varchar(20) NOT NULL
) ENGINE=InnoDB DEFAULT CHARSET=utf8 COLLATE=utf8_general_ci;

--
-- Volcado de datos para la tabla `region`
--

INSERT INTO `region` (`id_region`, `nombre_region`) VALUES
(1, 'Región Sierra'),
(2, 'Región Costa'),
(3, 'Galápagos'),
(4, 'Región Amazónica');

--
-- Índices para tablas volcadas
--

--
-- Indices de la tabla `empleados`
--
ALTER TABLE `empleados`
  ADD PRIMARY KEY (`id_empleado`);

--
-- Indices de la tabla `provincias`
--
ALTER TABLE `provincias`
  ADD PRIMARY KEY (`id_provincia`),
  ADD KEY `id_region` (`id_region`);

--
-- Indices de la tabla `region`
--
ALTER TABLE `region`
  ADD PRIMARY KEY (`id_region`);

--
-- AUTO_INCREMENT de las tablas volcadas
--

--
-- AUTO_INCREMENT de la tabla `empleados`
--
ALTER TABLE `empleados`
  MODIFY `id_empleado` int(11) NOT NULL AUTO_INCREMENT, AUTO_INCREMENT=9;

--
-- AUTO_INCREMENT de la tabla `provincias`
--
ALTER TABLE `provincias`
  MODIFY `id_provincia` int(11) NOT NULL AUTO_INCREMENT, AUTO_INCREMENT=25;

--
-- AUTO_INCREMENT de la tabla `region`
--
ALTER TABLE `region`
  MODIFY `id_region` int(11) NOT NULL AUTO_INCREMENT, AUTO_INCREMENT=5;

--
-- Restricciones para tablas volcadas
--

--
-- Filtros para la tabla `provincias`
--
ALTER TABLE `provincias`
  ADD CONSTRAINT `id_region_fk` FOREIGN KEY (`id_region`) REFERENCES `region` (`id_region`);
COMMIT;

/*!40101 SET CHARACTER_SET_CLIENT=@OLD_CHARACTER_SET_CLIENT */;
/*!40101 SET CHARACTER_SET_RESULTS=@OLD_CHARACTER_SET_RESULTS */;
/*!40101 SET COLLATION_CONNECTION=@OLD_COLLATION_CONNECTION */;
