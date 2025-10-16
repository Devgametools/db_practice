USE `biblioteca`;

-- Insertar datos en la tabla `autor`
INSERT INTO `autor` (`nombre`, `apellido`, `nacionalidad`) VALUES
('Gabriel', 'García Márquez', 'Colombiana'),
('Isabel', 'Allende', 'Chilena'),
('Mario', 'Vargas Llosa', 'Peruana'),
('Jorge Luis', 'Borges', 'Argentina');

-- Insertar datos en la tabla `categorias`
INSERT INTO `categorias` (`nombre_categoria`, `descripcion`) VALUES
('Novela', 'Obras narrativas de ficción'),
('Poesía', 'Obras líricas y poéticas'),
('Ensayo', 'Textos reflexivos y analíticos'),
('Teatro', 'Obras dramáticas');

-- Insertar datos en la tabla `editorial`
INSERT INTO `editorial` (`nombre`, `pais`, `ciudad`, `sitio_web`) VALUES
('Planeta', 'España', 'Barcelona', 'www.planeta.es'),
('Alfaguara', 'España', 'Madrid', 'www.alfaguara.com'),
('Anagrama', 'España', 'Barcelona', 'www.anagrama-ed.es'),
('Seix Barral', 'España', 'Barcelona', 'www.seixbarral.es');

-- Insertar datos en la tabla `libros`
INSERT INTO `libros` (`título`, `isbn`, `año_publicación`, `paginas`, `número_ejemplares`, `ejemplares_disponibles`, `ubicación_física`, `estado_libro`, `categorias_id_categoria`, `editorial_id_editorial`) VALUES
('Cien años de soledad', '978-84-376-0494-7', '1967', 471, 5, 3, 'Estante A1', 'Disponible', 1, 1),
('El amor en los tiempos del cólera', '978-84-376-0495-4', '1985', 348, 3, 2, 'Estante A2', 'Disponible', 1, 2),
('La casa de los espíritus', '978-84-204-8276-8', '1982', 433, 4, 4, 'Estante B1', 'Disponible', 1, 3),
('El Aleph', '978-84-376-0496-1', '1949', 156, 6, 5, 'Estante C1', 'Disponible', 1, 4);

-- Insertar datos en la tabla `sucursal`
INSERT INTO `sucursal` (`direccion`, `nombre`, `telefono`, `capacidad`) VALUES
('Av. Libertador 1234', 'Biblioteca Central', '555-0101', 500),
('Calle 25 #45-67', 'Sucursal Norte', '555-0102', 200),
('Carrera 15 #89-12', 'Sucursal Sur', '555-0103', 150),
('Av. Universidad 567', 'Sucursal Universitaria', '555-0104', 300);

-- Insertar datos en la tabla `persona`
INSERT INTO `persona` (`documento`, `nombres`, `apellidos`, `email`, `telefono`, `direccion`, `estado`, `fecha_registro`, `fecha_modificacion`) VALUES
('12345678', 'Ana María', 'González López', 'ana.gonzalez@email.com', '555-1001', 'Calle 10 #20-30', 'Activo', '2023-01-15', NULL),
('23456789', 'Carlos Eduardo', 'Martínez Silva', 'carlos.martinez@email.com', '555-1002', 'Carrera 5 #15-25', 'Activo', '2023-02-20', NULL),
('34567890', 'María José', 'Rodríguez Peña', 'maria.rodriguez@email.com', '555-1003', 'Av. Central 456', 'Activo', '2023-03-10', NULL),
('45678901', 'Juan Carlos', 'López García', 'juan.lopez@email.com', '555-1004', 'Calle 8 #12-18', 'Activo', '2023-04-05', NULL);

-- Insertar datos en la tabla `usuario`
INSERT INTO `usuario` (`tipo_usuario`, `persona_id_persona`) VALUES
('Estudiante', 1),
('Docente', 2),
('Investigador', 3),
('Estudiante', 4);

-- Insertar datos en la tabla `empleado`
INSERT INTO `empleado` (`cargo`, `fecha_contrato`, `estado_contrato`, `salario`, `persona_id_persona`, `sucursal_id_sucursal`) VALUES
('Bibliotecario Jefe', '2023-01-01', 'Activo', 2500000.00, 1, 1),
('Asistente de Biblioteca', '2023-01-01', 'Activo', 1800000.00, 2, 2),
('Bibliotecario', '2023-02-01', 'Activo', 2000000.00, 3, 3),
('Catalogador', '2023-02-15', 'Activo', 1900000.00, 4, 4);

-- Insertar datos en la tabla `prestamo`
INSERT INTO `prestamo` (`fecha_prestamo`, `fecha_devolucion`, `fecha_entrega_real`, `libros_id_libro`, `usuario_id_usuario`) VALUES
('2024-01-15', '2024-01-29', '2024-01-28', 1, 1),
('2024-01-20', '2024-02-03', '2024-02-03', 2, 2),
('2024-02-01', '2024-02-15', '2024-02-14', 3, 3),
('2024-03-10', '2024-03-24', '2024-03-25', 2, 4),
('2024-03-10', '2024-03-24', '2024-03-25', 3, 2),
('2024-04-10', '2024-03-24', '2024-03-25', 1, 3);

-- Insertar datos en la tabla `libros_has_autor`
INSERT INTO `libros_has_autor` (`libros_id_libro`, `autor_id_autor`) VALUES
(1, 1), -- Cien años de soledad - García Márquez
(2, 1), -- El amor en los tiempos del cólera - García Márquez
(3, 2), -- La casa de los espíritus - Isabel Allende
(4, 4); -- El Aleph - Jorge Luis Borges