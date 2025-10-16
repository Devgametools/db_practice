-- SENTENCIAS DE ELIMINACION DE BASE DE DATOS Y TABLAS SI EXISTEN
DROP SCHEMA IF EXISTS `biblioteca` ;
DROP TABLE IF EXISTS AUTOR_LIBRO;
DROP TABLE IF EXISTS SUCURSAL_USUARIO;
DROP TABLE IF EXISTS PRÉSTAMO;
DROP TABLE IF EXISTS EMPLEADO;
DROP TABLE IF EXISTS USUARIO;
DROP TABLE IF EXISTS LIBRO;
DROP TABLE IF EXISTS EDITORIAL;
DROP TABLE IF EXISTS CATEGORÍA;
DROP TABLE IF EXISTS AUTOR;
DROP TABLE IF EXISTS SUCURSAL;

CREATE SCHEMA IF NOT EXISTS `biblioteca` DEFAULT CHARACTER SET utf8mb4 COLLATE utf8mb4_0900_ai_ci ;
USE `biblioteca` ;

CREATE TABLE SUCURSAL (
    Id_sucursal INT PRIMARY KEY,
    nombre_sucursal VARCHAR(100),
    dirección VARCHAR(200),
    ciudad VARCHAR(100),
    código_postal VARCHAR(20),
    teléfono VARCHAR(20),
    email VARCHAR(100),
    horario_apertura TIME,
    horario_cierre TIME,
    estado VARCHAR(20) -- (activa, inactiva, en_mantenimiento)
);

CREATE TABLE AUTOR (
    Id_autor INT PRIMARY KEY,
    nombre VARCHAR(50),
    apellido VARCHAR(50),
    fecha_nacimiento DATE,
    fecha_muerte DATE,
    nacionalidad VARCHAR(50),
    biografía TEXT
);

CREATE TABLE CATEGORÍA (
    Id_categoría INT PRIMARY KEY,
    nombre_categoría VARCHAR(100),
    descripción TEXT,
    código_clasificación VARCHAR(50)
);

CREATE TABLE EDITORIAL (
    Id_editorial INT PRIMARY KEY,
    nombre VARCHAR(100),
    país VARCHAR(50),
    ciudad VARCHAR(50),
    año_fundación INT,
    sitio_web VARCHAR(100)
);

CREATE TABLE LIBRO (
    Id_libro INT PRIMARY KEY,
    título VARCHAR(200),
    ISBN VARCHAR(20),
    año_publicación INT,
    número_páginas INT,
    número_ejemplares INT,
    ejemplares_disponibles INT,
    ubicación_física VARCHAR(100),
    estado_libro VARCHAR(20), -- (disponible, prestado, en_reparación, perdido)
    Id_sucursal INT,
    Id_categoría INT,
    Id_editorial INT,
    FOREIGN KEY (Id_sucursal) REFERENCES SUCURSAL(Id_sucursal),
    FOREIGN KEY (Id_categoría) REFERENCES CATEGORÍA(Id_categoría),
    FOREIGN KEY (Id_editorial) REFERENCES EDITORIAL(Id_editorial)
);

CREATE TABLE USUARIO (
    Id_usuario INT PRIMARY KEY,
    nombre VARCHAR(50),
    apellido VARCHAR(50),
    email VARCHAR(100),
    teléfono VARCHAR(20),
    dirección VARCHAR(200),
    fecha_registro DATE,
    tipo_usuario VARCHAR(20), -- (estudiante, profesor, público_general)
    estado_usuario VARCHAR(20) -- (activo, suspendido, inactivo)
);

CREATE TABLE EMPLEADO (
    Id_empleado INT PRIMARY KEY,
    nombre VARCHAR(50),
    apellido VARCHAR(50),
    cargo VARCHAR(50),
    email VARCHAR(100),
    teléfono VARCHAR(20),
    fecha_contratación DATE,
    salario DECIMAL(10,2),
    estado_empleado VARCHAR(20), -- (activo, licencia, terminado)
    Id_sucursal INT,
    FOREIGN KEY (Id_sucursal) REFERENCES SUCURSAL(Id_sucursal)
);

CREATE TABLE PRÉSTAMO (
    Id_préstamo INT PRIMARY KEY,
    fecha_préstamo DATE,
    fecha_devolución_esperada DATE,
    fecha_devolución_real DATE,
    estado VARCHAR(20), -- (activo, devuelto, vencido, renovado)
    multa DECIMAL(7,2),
    observaciones TEXT,
    Id_usuario INT,
    Id_libro INT,
    Id_empleado INT,
    Id_sucursal INT,
    FOREIGN KEY (Id_usuario) REFERENCES USUARIO(Id_usuario),
    FOREIGN KEY (Id_libro) REFERENCES LIBRO(Id_libro),
    FOREIGN KEY (Id_empleado) REFERENCES EMPLEADO(Id_empleado),
    FOREIGN KEY (Id_sucursal) REFERENCES SUCURSAL(Id_sucursal)
);

CREATE TABLE SUCURSAL_USUARIO (
    Id_sucursal INT,
    Id_usuario INT,
    PRIMARY KEY (Id_sucursal, Id_usuario),
    FOREIGN KEY (Id_sucursal) REFERENCES SUCURSAL(Id_sucursal),
    FOREIGN KEY (Id_usuario) REFERENCES USUARIO(Id_usuario)
);

CREATE TABLE AUTOR_LIBRO (
    Id_autor INT,
    Id_libro INT,
    PRIMARY KEY (Id_autor, Id_libro),
    FOREIGN KEY (Id_autor) REFERENCES AUTOR(Id_autor),
    FOREIGN KEY (Id_libro) REFERENCES LIBRO(Id_libro)
);
