-- Inicialización del volumen de MySQL. La imagen oficial crea el usuario microservicios.
-- Cada servicio administra sus propias tablas mediante Hibernate.

CREATE DATABASE IF NOT EXISTS `msa` CHARACTER SET utf8mb4 COLLATE utf8mb4_0900_ai_ci;
GRANT ALL PRIVILEGES ON `msa`.* TO 'microservicios'@'%';
CREATE DATABASE IF NOT EXISTS `microb` CHARACTER SET utf8mb4 COLLATE utf8mb4_0900_ai_ci;
GRANT ALL PRIVILEGES ON `microb`.* TO 'microservicios'@'%';
CREATE DATABASE IF NOT EXISTS `alumnos` CHARACTER SET utf8mb4 COLLATE utf8mb4_0900_ai_ci;
GRANT ALL PRIVILEGES ON `alumnos`.* TO 'microservicios'@'%';
CREATE DATABASE IF NOT EXISTS `asignaturas` CHARACTER SET utf8mb4 COLLATE utf8mb4_0900_ai_ci;
GRANT ALL PRIVILEGES ON `asignaturas`.* TO 'microservicios'@'%';
CREATE DATABASE IF NOT EXISTS `serviciosocial` CHARACTER SET utf8mb4 COLLATE utf8mb4_0900_ai_ci;
GRANT ALL PRIVILEGES ON `serviciosocial`.* TO 'microservicios'@'%';
CREATE DATABASE IF NOT EXISTS `grupos` CHARACTER SET utf8mb4 COLLATE utf8mb4_0900_ai_ci;
GRANT ALL PRIVILEGES ON `grupos`.* TO 'microservicios'@'%';
CREATE DATABASE IF NOT EXISTS `maestros` CHARACTER SET utf8mb4 COLLATE utf8mb4_0900_ai_ci;
GRANT ALL PRIVILEGES ON `maestros`.* TO 'microservicios'@'%';
