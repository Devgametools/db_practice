-- MySQL Workbench Forward Engineering

SET @OLD_UNIQUE_CHECKS=@@UNIQUE_CHECKS, UNIQUE_CHECKS=0;
SET @OLD_FOREIGN_KEY_CHECKS=@@FOREIGN_KEY_CHECKS, FOREIGN_KEY_CHECKS=0;
SET @OLD_SQL_MODE=@@SQL_MODE, SQL_MODE='ONLY_FULL_GROUP_BY,STRICT_TRANS_TABLES,NO_ZERO_IN_DATE,NO_ZERO_DATE,ERROR_FOR_DIVISION_BY_ZERO,NO_ENGINE_SUBSTITUTION';

-- -----------------------------------------------------
-- Schema biblioteca
-- -----------------------------------------------------
DROP SCHEMA IF EXISTS `biblioteca` ;

-- -----------------------------------------------------
-- Schema biblioteca
-- -----------------------------------------------------
CREATE SCHEMA IF NOT EXISTS `biblioteca` DEFAULT CHARACTER SET utf8mb4 COLLATE utf8mb4_0900_ai_ci ;
USE `biblioteca` ;

-- -----------------------------------------------------
-- Table `biblioteca`.`autor`
-- -----------------------------------------------------
DROP TABLE IF EXISTS `biblioteca`.`autor`;

CREATE TABLE IF NOT EXISTS `biblioteca`.`autor` (
  `id_autor` INT NOT NULL AUTO_INCREMENT,
  `nombre` VARCHAR(100) NOT NULL,
  `apellido` VARCHAR(100) NOT NULL,
  `nacionalidad` VARCHAR(100) NOT NULL,
  PRIMARY KEY (`id_autor`))
ENGINE = InnoDB
DEFAULT CHARACTER SET = utf8mb4
COLLATE = utf8mb4_0900_ai_ci;


-- -----------------------------------------------------
-- Table `biblioteca`.`categorias`
-- -----------------------------------------------------
DROP TABLE IF EXISTS `biblioteca`.`categorias` ;

CREATE TABLE IF NOT EXISTS `biblioteca`.`categorias` (
  `id_categoria` INT NOT NULL AUTO_INCREMENT,
  `nombre_categoria` VARCHAR(45) NOT NULL,
  `descripcion` VARCHAR(45) NULL,
  PRIMARY KEY (`id_categoria`))
ENGINE = InnoDB;


-- -----------------------------------------------------
-- Table `biblioteca`.`editorial`
-- -----------------------------------------------------
DROP TABLE IF EXISTS `biblioteca`.`editorial` ;

CREATE TABLE IF NOT EXISTS `biblioteca`.`editorial` (
  `id_editorial` INT NOT NULL AUTO_INCREMENT,
  `nombre` VARCHAR(45) NOT NULL,
  `pais` VARCHAR(45) NOT NULL,
  `ciudad` VARCHAR(45) NOT NULL,
  `sitio_web` VARCHAR(45) NULL,
  PRIMARY KEY (`id_editorial`))
ENGINE = InnoDB;


-- -----------------------------------------------------
-- Table `biblioteca`.`libros`
-- -----------------------------------------------------
DROP TABLE IF EXISTS `biblioteca`.`libros` ;

CREATE TABLE IF NOT EXISTS `biblioteca`.`libros` (
  `id_libro` INT NOT NULL AUTO_INCREMENT,
  `título` VARCHAR(45) NOT NULL,
  `isbn` VARCHAR(45) NOT NULL,
  `año_publicación` VARCHAR(45) NOT NULL,
  `paginas` INT NULL,
  `número_ejemplares` INT NOT NULL,
  `ejemplares_disponibles` INT NOT NULL,
  `ubicación_física` VARCHAR(45) NOT NULL,
  `estado_libro` VARCHAR(45) NOT NULL,
  `categorias_id_categoria` INT NOT NULL,
  `editorial_id_editorial` INT NOT NULL,
  PRIMARY KEY (`id_libro`),
  UNIQUE INDEX `isbn_UNIQUE` (`isbn` ASC) VISIBLE,
  INDEX `fk_libros_categorias1_idx` (`categorias_id_categoria` ASC) VISIBLE,
  INDEX `fk_libros_editorial1_idx` (`editorial_id_editorial` ASC) VISIBLE,
  CONSTRAINT `fk_libros_categorias1`
    FOREIGN KEY (`categorias_id_categoria`)
    REFERENCES `biblioteca`.`categorias` (`id_categoria`)
    ON DELETE NO ACTION
    ON UPDATE NO ACTION,
  CONSTRAINT `fk_libros_editorial1`
    FOREIGN KEY (`editorial_id_editorial`)
    REFERENCES `biblioteca`.`editorial` (`id_editorial`)
    ON DELETE NO ACTION
    ON UPDATE NO ACTION)
ENGINE = InnoDB;


-- -----------------------------------------------------
-- Table `biblioteca`.`sucursal`
-- -----------------------------------------------------
DROP TABLE IF EXISTS `biblioteca`.`sucursal` ;

CREATE TABLE IF NOT EXISTS `biblioteca`.`sucursal` (
  `id_sucursal` INT NOT NULL AUTO_INCREMENT,
  `direccion` VARCHAR(45) NOT NULL,
  `nombre` VARCHAR(45) NOT NULL,
  `telefono` VARCHAR(45) NOT NULL,
  `capacidad` INT NOT NULL,
  PRIMARY KEY (`id_sucursal`))
ENGINE = InnoDB;


-- -----------------------------------------------------
-- Table `biblioteca`.`persona`
-- -----------------------------------------------------
DROP TABLE IF EXISTS `biblioteca`.`persona` ;

CREATE TABLE IF NOT EXISTS `biblioteca`.`persona` (
  `id_persona` INT NOT NULL AUTO_INCREMENT,
  `documento` VARCHAR(45) NOT NULL,
  `nombres` VARCHAR(45) NOT NULL,
  `apellidos` VARCHAR(45) NOT NULL,
  `email` VARCHAR(45) NOT NULL,
  `telefono` VARCHAR(45) NOT NULL,
  `direccion` VARCHAR(45) NOT NULL,
  `estado` VARCHAR(45) NOT NULL,
  `fecha_registro` DATE NOT NULL,
  `fecha_modificacion` DATE NULL,
  PRIMARY KEY (`id_persona`),
  UNIQUE INDEX `id_persona_UNIQUE` (`id_persona` ASC) VISIBLE)
ENGINE = InnoDB;


-- -----------------------------------------------------
-- Table `biblioteca`.`usuario`
-- -----------------------------------------------------
DROP TABLE IF EXISTS `biblioteca`.`usuario` ;

CREATE TABLE IF NOT EXISTS `biblioteca`.`usuario` (
  `id_usuario` INT NOT NULL AUTO_INCREMENT,
  `tipo_usuario` VARCHAR(45) NOT NULL,
  `persona_id_persona` INT NOT NULL,
  PRIMARY KEY (`id_usuario`),
  UNIQUE INDEX `id_usuario_UNIQUE` (`id_usuario` ASC) VISIBLE,
  UNIQUE INDEX `id_persona_UNIQUE` (`persona_id_persona` ASC) VISIBLE,
  INDEX `fk_usuario_persona1_idx` (`persona_id_persona` ASC) VISIBLE,
  CONSTRAINT `fk_usuario_persona1`
    FOREIGN KEY (`persona_id_persona`)
    REFERENCES `biblioteca`.`persona` (`id_persona`)
    ON DELETE NO ACTION
    ON UPDATE NO ACTION)
ENGINE = InnoDB;


-- -----------------------------------------------------
-- Table `biblioteca`.`empleado`
-- -----------------------------------------------------
DROP TABLE IF EXISTS `biblioteca`.`empleado` ;

CREATE TABLE IF NOT EXISTS `biblioteca`.`empleado` (
  `id_empleado` INT NOT NULL AUTO_INCREMENT,
  `cargo` VARCHAR(45) NOT NULL,
  `fecha_contrato` DATE NOT NULL,
  `estado_contrato` VARCHAR(45) NOT NULL,
  `salario` DOUBLE NOT NULL,
  `persona_id_persona` INT NOT NULL,
  `sucursal_id_sucursal` INT NOT NULL,
  PRIMARY KEY (`id_empleado`),
  UNIQUE INDEX `id_empleado_UNIQUE` (`id_empleado` ASC) VISIBLE,
  INDEX `fk_empleado_persona_idx` (`persona_id_persona` ASC) VISIBLE,
  INDEX `fk_empleado_sucursal1_idx` (`sucursal_id_sucursal` ASC) VISIBLE,
  CONSTRAINT `fk_empleado_persona`
    FOREIGN KEY (`persona_id_persona`)
    REFERENCES `biblioteca`.`persona` (`id_persona`)
    ON DELETE NO ACTION
    ON UPDATE NO ACTION,
  CONSTRAINT `fk_empleado_sucursal1`
    FOREIGN KEY (`sucursal_id_sucursal`)
    REFERENCES `biblioteca`.`sucursal` (`id_sucursal`)
    ON DELETE NO ACTION
    ON UPDATE NO ACTION)
ENGINE = InnoDB;


-- -----------------------------------------------------
-- Table `biblioteca`.`prestamo`
-- -----------------------------------------------------
DROP TABLE IF EXISTS `biblioteca`.`prestamo` ;

CREATE TABLE IF NOT EXISTS `biblioteca`.`prestamo` (
  `id_prestamo` INT NOT NULL AUTO_INCREMENT,
  `fecha_prestamo` DATE NOT NULL,
  `fecha_devolucion` DATE NOT NULL,
  `fecha_entrega_real` DATE NOT NULL,
  `libros_id_libro` INT NOT NULL,
  `usuario_id_usuario` INT NOT NULL,
  PRIMARY KEY (`id_prestamo`),
  UNIQUE INDEX `id_prestamo_UNIQUE` (`id_prestamo` ASC) VISIBLE,
  INDEX `fk_prestamo_libros1_idx` (`libros_id_libro` ASC) VISIBLE,
  INDEX `fk_prestamo_usuario1_idx` (`usuario_id_usuario` ASC) VISIBLE,
  CONSTRAINT `fk_prestamo_libros1`
    FOREIGN KEY (`libros_id_libro`)
    REFERENCES `biblioteca`.`libros` (`id_libro`)
    ON DELETE NO ACTION
    ON UPDATE NO ACTION,
  CONSTRAINT `fk_prestamo_usuario1`
    FOREIGN KEY (`usuario_id_usuario`)
    REFERENCES `biblioteca`.`usuario` (`id_usuario`)
    ON DELETE NO ACTION
    ON UPDATE NO ACTION)
ENGINE = InnoDB;


-- -----------------------------------------------------
-- Table `biblioteca`.`libros_has_autor`
-- -----------------------------------------------------
DROP TABLE IF EXISTS `biblioteca`.`libros_has_autor` ;

CREATE TABLE IF NOT EXISTS `biblioteca`.`libros_has_autor` (
  `libros_id_libro` INT NOT NULL,
  `autor_id_autor` INT NOT NULL,
  PRIMARY KEY (`libros_id_libro`, `autor_id_autor`),
  INDEX `fk_libros_has_autor_autor1_idx` (`autor_id_autor` ASC) VISIBLE,
  INDEX `fk_libros_has_autor_libros1_idx` (`libros_id_libro` ASC) VISIBLE,
  CONSTRAINT `fk_libros_has_autor_libros1`
    FOREIGN KEY (`libros_id_libro`)
    REFERENCES `biblioteca`.`libros` (`id_libro`)
    ON DELETE NO ACTION
    ON UPDATE NO ACTION,
  CONSTRAINT `fk_libros_has_autor_autor1`
    FOREIGN KEY (`autor_id_autor`)
    REFERENCES `biblioteca`.`autor` (`id_autor`)
    ON DELETE NO ACTION
    ON UPDATE NO ACTION)
ENGINE = InnoDB;


SET SQL_MODE=@OLD_SQL_MODE;
SET FOREIGN_KEY_CHECKS=@OLD_FOREIGN_KEY_CHECKS;
SET UNIQUE_CHECKS=@OLD_UNIQUE_CHECKS;
