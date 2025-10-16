-- CREAMOS A LOS USUARUOS DE LA BASE DE DATOS
CREATE USER 'empleado1'@'localhost' IDENTIFIED BY '1234';
CREATE USER 'administrador1'@'localhost' IDENTIFIED BY '4321';

-- CREAR ROLES DE LOS USUARIOS DE LA BASE DE DATOS
CREATE ROLE 'bibliotecario';
CREATE ROLE 'administrador';

-- ASIGNAR PERMISOS O PRIVILEGIOS A LOS USUARIOS DE LA BASE DE DATOS
GRANT SELECT, INSERT, UPDATE ON biblioteca.* TO 'bibliotecario';
GRANT ALL PRIVILEGES ON biblioteca.* TO 'administrador';

-- ASIGNAMOS ROLES A LOS USUARIOS
GRANT 'bibliotecario' TO 'empleado1'@'localhost';
GRANT 'administrador' TO 'administrador1'@'localhost';

-- ESTABLECEMOS COMO ROLES PREDETERMINADOS A LOS USUARIOS
SET DEFAULT ROLE 'bibliotecario' TO 'empleado1'@'localhost';
SET DEFAULT ROLE 'administrador' TO 'administrador1'@'localhost';

-- CONSULTAMOS USUARIOS
SELECT User, Host FROM mysql.user;

-- CONSULTAMOS LOS ROLES Y PERMISOS
SHOW GRANTS FOR 'bibliotecario';
SHOW GRANTS FOR 'administrador';


