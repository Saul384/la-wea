-- Datos de demostración cargados una sola vez por la imagen de MySQL.
SET NAMES utf8mb4;

USE `msa`;

CREATE TABLE divisiones (
    id BIGINT NOT NULL AUTO_INCREMENT PRIMARY KEY,
    nombre VARCHAR(100) NOT NULL,
    estado BIT NOT NULL,
    publica BIT NOT NULL,
    descripcion VARCHAR(200)
) ENGINE=InnoDB;

START TRANSACTION;
INSERT INTO divisiones (id, nombre, estado, publica, descripcion) VALUES (1, 'Tecnologías de la Información', TRUE, TRUE, 'Desarrollo de software, redes y ciberseguridad.');
INSERT INTO divisiones (id, nombre, estado, publica, descripcion) VALUES (2, 'Industrial', TRUE, TRUE, 'Procesos productivos y mecatrónica.');
INSERT INTO divisiones (id, nombre, estado, publica, descripcion) VALUES (3, 'Negocios', TRUE, TRUE, 'Mercadotecnia y administración.');
COMMIT;

USE `microb`;

CREATE TABLE programas_educativos (
    id BIGINT NOT NULL AUTO_INCREMENT PRIMARY KEY,
    nombre VARCHAR(100) NOT NULL,
    estado BIT NOT NULL,
    publica BIT NOT NULL,
    intensiva BIT NOT NULL,
    descripcion VARCHAR(200)
) ENGINE=InnoDB;

CREATE TABLE programa_division (
    id BIGINT NOT NULL AUTO_INCREMENT PRIMARY KEY,
    carrera_division_id BIGINT,
    programa_id BIGINT,
    CONSTRAINT fk_programa_division_programa
        FOREIGN KEY (programa_id) REFERENCES programas_educativos (id)
) ENGINE=InnoDB;

START TRANSACTION;
INSERT INTO programas_educativos (id, nombre, estado, publica, intensiva, descripcion) VALUES (1, 'Ingeniería en Desarrollo y Gestión de Software', TRUE, TRUE, FALSE, 'Desarrollo web, cloud y microservicios.');
INSERT INTO programas_educativos (id, nombre, estado, publica, intensiva, descripcion) VALUES (2, 'Ingeniería Mecatrónica', TRUE, TRUE, TRUE, 'Automatización y robótica industrial.');
INSERT INTO programas_educativos (id, nombre, estado, publica, intensiva, descripcion) VALUES (3, 'Licenciatura en Negocios y Mercadotecnia', TRUE, TRUE, FALSE, 'Comercialización, branding y ventas digitales.');
INSERT INTO programa_division (carrera_division_id, programa_id) VALUES (1, 1);
INSERT INTO programa_division (carrera_division_id, programa_id) VALUES (2, 2);
INSERT INTO programa_division (carrera_division_id, programa_id) VALUES (3, 3);
COMMIT;
