-- ===================================================
-- TALLER MECÁNICO - Script de Creación de Bases de Datos
-- ===================================================
-- Crea todas las bases de datos, tablas y datos iniciales
-- (mismos datos que los DataLoader de cada microservicio)
--
-- Uso: mysql -u root -p < create-databases.sql
-- ===================================================

SET NAMES utf8mb4;
SET FOREIGN_KEY_CHECKS = 0;

-- ===================================================
-- LIMPIAR BASE DE DATOS DUPLICADA (nombre incorrecto)
-- ===================================================
DROP DATABASE IF EXISTS ordentrabajos_db;

-- ===================================================
-- CREAR BASES DE DATOS
-- ===================================================

CREATE DATABASE IF NOT EXISTS clientems_db
    CHARACTER SET utf8mb4
    COLLATE utf8mb4_unicode_ci;

CREATE DATABASE IF NOT EXISTS vehiculoms_db
    CHARACTER SET utf8mb4
    COLLATE utf8mb4_unicode_ci;

CREATE DATABASE IF NOT EXISTS empleadoms_db
    CHARACTER SET utf8mb4
    COLLATE utf8mb4_unicode_ci;

CREATE DATABASE IF NOT EXISTS ordentrabajoms_db
    CHARACTER SET utf8mb4
    COLLATE utf8mb4_unicode_ci;

CREATE DATABASE IF NOT EXISTS diagnosticoms_db
    CHARACTER SET utf8mb4
    COLLATE utf8mb4_unicode_ci;

CREATE DATABASE IF NOT EXISTS repuestoms_db
    CHARACTER SET utf8mb4
    COLLATE utf8mb4_unicode_ci;

CREATE DATABASE IF NOT EXISTS reparacionms_db
    CHARACTER SET utf8mb4
    COLLATE utf8mb4_unicode_ci;

CREATE DATABASE IF NOT EXISTS pagoms_db
    CHARACTER SET utf8mb4
    COLLATE utf8mb4_unicode_ci;

-- ===================================================
-- clientems_db  (ClienteMS - puerto 8080)
-- ===================================================
USE clientems_db;

CREATE TABLE IF NOT EXISTS clientes (
    id       INT AUTO_INCREMENT PRIMARY KEY,
    nombre   VARCHAR(50)  NOT NULL,
    apellido VARCHAR(50)  NOT NULL,
    rut      VARCHAR(20)  NOT NULL
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4;

CREATE TABLE IF NOT EXISTS direcciones (
    id            INT AUTO_INCREMENT PRIMARY KEY,
    calle         VARCHAR(100) NOT NULL,
    ciudad        VARCHAR(100) NOT NULL,
    codigo_postal VARCHAR(20)  NOT NULL,
    cliente_id    INT,
    FOREIGN KEY (cliente_id) REFERENCES clientes(id) ON DELETE CASCADE
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4;

CREATE TABLE IF NOT EXISTS contactos (
    id         INT AUTO_INCREMENT PRIMARY KEY,
    telefono   VARCHAR(20)  NOT NULL,
    email      VARCHAR(100) NOT NULL,
    cliente_id INT,
    FOREIGN KEY (cliente_id) REFERENCES clientes(id) ON DELETE CASCADE
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4;

-- Datos iniciales (DataLoader ClienteMS)
INSERT IGNORE INTO clientes (id, nombre, apellido, rut) VALUES
    (1, 'Juan',  'Perez', '25312444-6'),
    (2, 'Jose',  'Gomez', '25312444-7'),
    (3, 'Pedro', 'Rojas', '25312444-8');

INSERT IGNORE INTO direcciones (id, calle, ciudad, codigo_postal, cliente_id) VALUES
    (1, 'miraflores', 'Conchalli', '900238', 1),
    (2, 'miraflores', 'Conchalli', '900238', 2),
    (3, 'miraflores', 'Conchalli', '900238', 3);

INSERT IGNORE INTO contactos (id, telefono, email, cliente_id) VALUES
    (1, '922223522', 'juan@gmail.com',  1),
    (2, '978223510', 'jose@gmail.com',  2),
    (3, '923223513', 'pedro@gmail.com', 3);

-- ===================================================
-- vehiculoms_db  (VehiculoMS - puerto 8081)
-- ===================================================
USE vehiculoms_db;

CREATE TABLE IF NOT EXISTS vehiculos (
    id         INT AUTO_INCREMENT PRIMARY KEY,
    marca      VARCHAR(50) NOT NULL,
    modelo     VARCHAR(50) NOT NULL,
    color      VARCHAR(50) NOT NULL,
    anio       INT         NOT NULL,
    cliente_id INT         NOT NULL
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4;

-- Datos iniciales (DataLoader VehiculoMS)
INSERT IGNORE INTO vehiculos VALUES (1, 'Toyota', 'Corolla', 'Blanco', 2020, 1);
INSERT IGNORE INTO vehiculos VALUES (2, 'Honda',  'Civic',   'Negro',  2021, 2);
INSERT IGNORE INTO vehiculos VALUES (3, 'Toyota', 'Corolla', 'Blanco', 2020, 3);

-- ===================================================
-- empleadoms_db  (EmpleadoMS - puerto 8082)
-- ===================================================
USE empleadoms_db;

CREATE TABLE IF NOT EXISTS cargos (
    id     INT AUTO_INCREMENT PRIMARY KEY,
    nombre VARCHAR(50) NOT NULL
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4;

CREATE TABLE IF NOT EXISTS empleados (
    id       INT AUTO_INCREMENT PRIMARY KEY,
    nombre   VARCHAR(50) NOT NULL,
    apellido VARCHAR(50) NOT NULL,
    rut      VARCHAR(20) NOT NULL,
    telefono VARCHAR(20) NOT NULL,
    cargo_id INT,
    FOREIGN KEY (cargo_id) REFERENCES cargos(id)
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4;

-- Datos iniciales (DataLoader EmpleadoMS)
INSERT IGNORE INTO cargos (id, nombre) VALUES
    (1, 'Gerente'),
    (2, 'Mecanico'),
    (3, 'Soldador');

INSERT IGNORE INTO empleados (id, nombre, apellido, rut, telefono, cargo_id) VALUES
    (1, 'Juan',   'Pérez', '24330111-2', '987654321', 1),
    (2, 'María',  'Gómez', '24330112-3', '987654322', 2),
    (3, 'Carlos', 'López', '24330113-4', '987654323', 3);

-- ===================================================
-- ordentrabajoms_db  (OrdenTrabajoMS - puerto 8083)
-- ===================================================
USE ordentrabajoms_db;

CREATE TABLE IF NOT EXISTS orden_trabajo (
    id             INT AUTO_INCREMENT PRIMARY KEY,
    descripcion    VARCHAR(500) NOT NULL,
    fecha_creacion DATE         NOT NULL,
    cliente_id     INT          NOT NULL,
    empleado_id    INT          NOT NULL,
    vehiculo_id    INT          NOT NULL
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4;

-- (Sin DataLoader en OrdenTrabajoMS - tablas gestionadas por Spring Boot)

-- ===================================================
-- diagnosticoms_db  (DiagnosticoMS - puerto 8084)
-- ===================================================
USE diagnosticoms_db;

CREATE TABLE IF NOT EXISTS diagnosticos (
    id          INT AUTO_INCREMENT PRIMARY KEY,
    descripcion VARCHAR(1000) NOT NULL,
    cliente_id  INT          NOT NULL,
    empleado_id INT          NOT NULL
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4;

-- (Sin DataLoader en DiagnosticoMS - tablas gestionadas por Spring Boot)

-- ===================================================
-- repuestoms_db  (RepuestoMS - puerto 8085)
-- ===================================================
USE repuestoms_db;

CREATE TABLE IF NOT EXISTS repuestos (
    id     INT AUTO_INCREMENT PRIMARY KEY,
    nombre VARCHAR(100)   NOT NULL,
    stock  INT            NOT NULL,
    precio DOUBLE         NOT NULL
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4;

-- Datos iniciales (DataLoader RepuestoMS)
INSERT IGNORE INTO repuestos (id, nombre, stock, precio) VALUES
    (1, 'Pastillas de freno',    500, 20000.0),
    (2, 'Agua de enfriamiento',  150,  5000.0),
    (3, 'Luces traseras',        200, 15000.0);

-- ===================================================
-- reparacionms_db  (ReparacionMS - puerto 8086)
-- ===================================================
USE reparacionms_db;

CREATE TABLE IF NOT EXISTS reparaciones (
    id               INT AUTO_INCREMENT PRIMARY KEY,
    descripcion      VARCHAR(255),
    costomanodeobra  INT,
    orden_id         INT
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4;

-- Datos iniciales (DataLoader ReparacionMS)
INSERT IGNORE INTO reparaciones (id, descripcion, costomanodeobra, orden_id) VALUES
    (1, 'Freno',         10000, NULL),
    (2, 'Refrigeración', 15000, NULL),
    (3, 'Eléctrica',     20000, NULL);

-- ===================================================
-- pagoms_db  (PagosMS - puerto 8087)
-- ===================================================
USE pagoms_db;

CREATE TABLE IF NOT EXISTS tipos_pago (
    id   INT AUTO_INCREMENT PRIMARY KEY,
    tipo VARCHAR(50) NOT NULL
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4;

CREATE TABLE IF NOT EXISTS pagos (
    id               INT AUTO_INCREMENT PRIMARY KEY,
    fecha_pago       DATE,
    monto_repuestos  DOUBLE,
    repuesto_id      INT          NOT NULL,
    reparacion_id    INT          NOT NULL,
    descuento        DOUBLE       DEFAULT 0.0,
    abono            DOUBLE       DEFAULT 0.0,
    total            DOUBLE       DEFAULT 0.0,
    tipo_pago_id     INT,
    FOREIGN KEY (tipo_pago_id) REFERENCES tipos_pago(id)
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4;

-- (Sin DataLoader en PagosMS - tablas gestionadas por Spring Boot)

SET FOREIGN_KEY_CHECKS = 1;

-- Opcional: Para usuario dedicado (descomenta si creaste el usuario)
-- GRANT ALL PRIVILEGES ON clientems_db.* TO 'taller_user'@'localhost';
-- GRANT ALL PRIVILEGES ON vehiculoms_db.* TO 'taller_user'@'localhost';
-- GRANT ALL PRIVILEGES ON empleadoms_db.* TO 'taller_user'@'localhost';
-- GRANT ALL PRIVILEGES ON ordentrabajos_db.* TO 'taller_user'@'localhost';
-- GRANT ALL PRIVILEGES ON diagnosticoms_db.* TO 'taller_user'@'localhost';
-- GRANT ALL PRIVILEGES ON repuestoms_db.* TO 'taller_user'@'localhost';
-- GRANT ALL PRIVILEGES ON reparacionms_db.* TO 'taller_user'@'localhost';
-- GRANT ALL PRIVILEGES ON pagoms_db.* TO 'taller_user'@'localhost';

-- GRANT ALL PRIVILEGES ON clientems_db.* TO 'taller_user'@'%';
-- GRANT ALL PRIVILEGES ON vehiculoms_db.* TO 'taller_user'@'%';
-- GRANT ALL PRIVILEGES ON empleadoms_db.* TO 'taller_user'@'%';
-- GRANT ALL PRIVILEGES ON ordentrabajos_db.* TO 'taller_user'@'%';
-- GRANT ALL PRIVILEGES ON diagnosticoms_db.* TO 'taller_user'@'%';
-- GRANT ALL PRIVILEGES ON repuestoms_db.* TO 'taller_user'@'%';
-- GRANT ALL PRIVILEGES ON reparacionms_db.* TO 'taller_user'@'%';
-- GRANT ALL PRIVILEGES ON pagoms_db.* TO 'taller_user'@'%';

FLUSH PRIVILEGES;

-- ===================================================
-- VERIFICACIÓN
-- ===================================================

SELECT 'BASES DE DATOS CREADAS EXITOSAMENTE' as Mensaje;

SHOW DATABASES LIKE '%ms_db';

-- ===================================================
-- FIN DEL SCRIPT
-- ===================================================
