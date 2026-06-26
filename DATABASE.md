# Guide Base de Données - Taller Mecánico

## 🗄️ Aperçu de la Base de Données

Le projet utilise une approche **polyglot** où chaque microservice a sa propre base de données MySQL indépendante.

### Bases de Données par Service

| Service | Base de Données | Tables Principales |
|---------|-----------------|-------------------|
| ClienteMS | clientems_db | cliente, contacto |
| VehiculoMS | vehiculoms_db | vehiculo |
| EmpleadoMS | empleadoms_db | empleado, especialidad |
| OrdenTrabajoMS | ordentrabajos_db | orden_trabajo |
| DiagnosticoMS | diagnosticoms_db | diagnostico |
| RepuestoMS | repuestoms_db | repuesto |
| ReparacionMS | reparacionms_db | reparacion |
| PagosMS | pagoms_db | pago, metodo_pago |

---

## 📊 Schémas de Données

### 1. ClienteMS

```sql
CREATE TABLE cliente (
    id INT PRIMARY KEY AUTO_INCREMENT,
    nombre VARCHAR(100) NOT NULL,
    apellido VARCHAR(100) NOT NULL,
    rut VARCHAR(20) UNIQUE NOT NULL,
    email VARCHAR(100),
    telefono VARCHAR(20),
    direccion VARCHAR(255),
    created_at TIMESTAMP DEFAULT CURRENT_TIMESTAMP,
    updated_at TIMESTAMP DEFAULT CURRENT_TIMESTAMP ON UPDATE CURRENT_TIMESTAMP
);

CREATE TABLE contacto (
    id INT PRIMARY KEY AUTO_INCREMENT,
    cliente_id INT NOT NULL,
    tipo_contacto VARCHAR(50),
    valor VARCHAR(100),
    FOREIGN KEY (cliente_id) REFERENCES cliente(id)
);
```

### 2. VehiculoMS

```sql
CREATE TABLE vehiculo (
    id INT PRIMARY KEY AUTO_INCREMENT,
    marca VARCHAR(100) NOT NULL,
    modelo VARCHAR(100) NOT NULL,
    anio INT,
    patente VARCHAR(20) UNIQUE NOT NULL,
    color VARCHAR(50),
    cliente_id INT NOT NULL,
    vin VARCHAR(50),
    motor VARCHAR(50),
    created_at TIMESTAMP DEFAULT CURRENT_TIMESTAMP,
    updated_at TIMESTAMP DEFAULT CURRENT_TIMESTAMP ON UPDATE CURRENT_TIMESTAMP
);

CREATE INDEX idx_cliente_id ON vehiculo(cliente_id);
```

### 3. EmpleadoMS

```sql
CREATE TABLE empleado (
    id INT PRIMARY KEY AUTO_INCREMENT,
    nombre VARCHAR(100) NOT NULL,
    apellido VARCHAR(100) NOT NULL,
    rut VARCHAR(20) UNIQUE NOT NULL,
    email VARCHAR(100) UNIQUE,
    telefono VARCHAR(20),
    especialidad_id INT,
    salario DECIMAL(10, 2),
    estado VARCHAR(20) DEFAULT 'ACTIVO',
    created_at TIMESTAMP DEFAULT CURRENT_TIMESTAMP,
    updated_at TIMESTAMP DEFAULT CURRENT_TIMESTAMP ON UPDATE CURRENT_TIMESTAMP,
    FOREIGN KEY (especialidad_id) REFERENCES especialidad(id)
);

CREATE TABLE especialidad (
    id INT PRIMARY KEY AUTO_INCREMENT,
    nombre VARCHAR(100) UNIQUE NOT NULL,
    descripcion TEXT,
    created_at TIMESTAMP DEFAULT CURRENT_TIMESTAMP
);
```

### 4. OrdenTrabajoMS

```sql
CREATE TABLE orden_trabajo (
    id INT PRIMARY KEY AUTO_INCREMENT,
    descripcion TEXT NOT NULL,
    fecha_creacion DATE NOT NULL,
    fecha_finalizacion DATE,
    estado VARCHAR(50) DEFAULT 'PENDIENTE',
    cliente_id INT NOT NULL,
    empleado_id INT NOT NULL,
    vehiculo_id INT NOT NULL,
    costo_total DECIMAL(10, 2),
    created_at TIMESTAMP DEFAULT CURRENT_TIMESTAMP,
    updated_at TIMESTAMP DEFAULT CURRENT_TIMESTAMP ON UPDATE CURRENT_TIMESTAMP
);

CREATE INDEX idx_cliente_id ON orden_trabajo(cliente_id);
CREATE INDEX idx_empleado_id ON orden_trabajo(empleado_id);
CREATE INDEX idx_vehiculo_id ON orden_trabajo(vehiculo_id);
CREATE INDEX idx_estado ON orden_trabajo(estado);
```

### 5. DiagnosticoMS

```sql
CREATE TABLE diagnostico (
    id INT PRIMARY KEY AUTO_INCREMENT,
    descripcion TEXT NOT NULL,
    fecha DATE NOT NULL,
    observaciones TEXT,
    orden_id INT NOT NULL,
    created_at TIMESTAMP DEFAULT CURRENT_TIMESTAMP,
    updated_at TIMESTAMP DEFAULT CURRENT_TIMESTAMP ON UPDATE CURRENT_TIMESTAMP
);

CREATE INDEX idx_orden_id ON diagnostico(orden_id);
```

### 6. RepuestoMS

```sql
CREATE TABLE repuesto (
    id INT PRIMARY KEY AUTO_INCREMENT,
    nombre VARCHAR(100) NOT NULL,
    codigo VARCHAR(50) UNIQUE NOT NULL,
    descripcion TEXT,
    precio DECIMAL(10, 2) NOT NULL,
    stock INT DEFAULT 0,
    proveedor VARCHAR(100),
    marca VARCHAR(100),
    categoria VARCHAR(50),
    created_at TIMESTAMP DEFAULT CURRENT_TIMESTAMP,
    updated_at TIMESTAMP DEFAULT CURRENT_TIMESTAMP ON UPDATE CURRENT_TIMESTAMP
);

CREATE INDEX idx_codigo ON repuesto(codigo);
CREATE INDEX idx_categoria ON repuesto(categoria);
```

### 7. ReparacionMS

```sql
CREATE TABLE reparacion (
    id INT PRIMARY KEY AUTO_INCREMENT,
    descripcion TEXT NOT NULL,
    costo_mano_de_obra DECIMAL(10, 2) NOT NULL,
    orden_id INT NOT NULL,
    estado VARCHAR(50) DEFAULT 'PENDIENTE',
    created_at TIMESTAMP DEFAULT CURRENT_TIMESTAMP,
    updated_at TIMESTAMP DEFAULT CURRENT_TIMESTAMP ON UPDATE CURRENT_TIMESTAMP
);

CREATE INDEX idx_orden_id ON reparacion(orden_id);
CREATE INDEX idx_estado ON reparacion(estado);
```

### 8. PagosMS

```sql
CREATE TABLE pago (
    id INT PRIMARY KEY AUTO_INCREMENT,
    monto DECIMAL(10, 2) NOT NULL,
    fecha DATE NOT NULL,
    metodo_pago_id INT NOT NULL,
    orden_id INT NOT NULL,
    estado VARCHAR(50) DEFAULT 'PENDIENTE',
    referencia VARCHAR(100),
    created_at TIMESTAMP DEFAULT CURRENT_TIMESTAMP,
    updated_at TIMESTAMP DEFAULT CURRENT_TIMESTAMP ON UPDATE CURRENT_TIMESTAMP,
    FOREIGN KEY (metodo_pago_id) REFERENCES metodo_pago(id)
);

CREATE TABLE metodo_pago (
    id INT PRIMARY KEY AUTO_INCREMENT,
    nombre VARCHAR(50) NOT NULL UNIQUE,
    descripcion TEXT,
    activo BOOLEAN DEFAULT TRUE,
    created_at TIMESTAMP DEFAULT CURRENT_TIMESTAMP
);

CREATE INDEX idx_orden_id ON pago(orden_id);
CREATE INDEX idx_fecha ON pago(fecha);
```

---

## 🛠️ Scripts de Création de Bases de Données

### Script Complet

**create-all-databases.sql**

```sql
-- Crear bases de datos
CREATE DATABASE IF NOT EXISTS clientems_db CHARACTER SET utf8mb4 COLLATE utf8mb4_unicode_ci;
CREATE DATABASE IF NOT EXISTS vehiculoms_db CHARACTER SET utf8mb4 COLLATE utf8mb4_unicode_ci;
CREATE DATABASE IF NOT EXISTS empleadoms_db CHARACTER SET utf8mb4 COLLATE utf8mb4_unicode_ci;
CREATE DATABASE IF NOT EXISTS ordentrabajos_db CHARACTER SET utf8mb4 COLLATE utf8mb4_unicode_ci;
CREATE DATABASE IF NOT EXISTS diagnosticoms_db CHARACTER SET utf8mb4 COLLATE utf8mb4_unicode_ci;
CREATE DATABASE IF NOT EXISTS repuestoms_db CHARACTER SET utf8mb4 COLLATE utf8mb4_unicode_ci;
CREATE DATABASE IF NOT EXISTS reparacionms_db CHARACTER SET utf8mb4 COLLATE utf8mb4_unicode_ci;
CREATE DATABASE IF NOT EXISTS pagoms_db CHARACTER SET utf8mb4 COLLATE utf8mb4_unicode_ci;

-- Crear usuario (optionnel)
CREATE USER IF NOT EXISTS 'taller_user'@'localhost' IDENTIFIED BY 'taller_password';

-- Grants
GRANT ALL PRIVILEGES ON clientems_db.* TO 'taller_user'@'localhost';
GRANT ALL PRIVILEGES ON vehiculoms_db.* TO 'taller_user'@'localhost';
GRANT ALL PRIVILEGES ON empleadoms_db.* TO 'taller_user'@'localhost';
GRANT ALL PRIVILEGES ON ordentrabajos_db.* TO 'taller_user'@'localhost';
GRANT ALL PRIVILEGES ON diagnosticoms_db.* TO 'taller_user'@'localhost';
GRANT ALL PRIVILEGES ON repuestoms_db.* TO 'taller_user'@'localhost';
GRANT ALL PRIVILEGES ON reparacionms_db.* TO 'taller_user'@'localhost';
GRANT ALL PRIVILEGES ON pagoms_db.* TO 'taller_user'@'localhost';

FLUSH PRIVILEGES;
```

---

## 📥 Données Initiales

### Initialiser des Données de Test

**insert-sample-data.sql**

```sql
-- Ajouter des spécialités
INSERT INTO empleadoms_db.especialidad (nombre, descripcion) VALUES
('Mecanica General', 'Reparación y mantenimiento general'),
('Mecanica Electrica', 'Reparación de sistemas eléctricos'),
('Latoneria', 'Reparación de carrocería'),
('Pintura', 'Pintura y acabados');

-- Ajouter des clients
INSERT INTO clientems_db.cliente (nombre, apellido, rut, email, telefono) VALUES
('Juan', 'García', '12.345.678-9', 'juan@example.com', '+56912345678'),
('Maria', 'López', '98.765.432-1', 'maria@example.com', '+56987654321'),
('Carlos', 'Rodríguez', '11.111.111-1', 'carlos@example.com', '+56911111111');

-- Ajouter des employés
INSERT INTO empleadoms_db.empleado (nombre, apellido, rut, email, especialidad_id) VALUES
('Luis', 'Martínez', '10.123.456-7', 'luis@taller.com', 1),
('Pedro', 'Sánchez', '10.234.567-8', 'pedro@taller.com', 2),
('Sofia', 'Flores', '10.345.678-9', 'sofia@taller.com', 3);

-- Ajouter des véhicules
INSERT INTO vehiculoms_db.vehiculo (marca, modelo, anio, patente, color, cliente_id) VALUES
('Toyota', 'Corolla', 2020, 'ABCD-1234', 'Blanco', 1),
('Honda', 'Civic', 2021, 'EFGH-5678', 'Negro', 2),
('Ford', 'Focus', 2019, 'IJKL-9012', 'Rojo', 3);

-- Ajouter les méthodes de paiement
INSERT INTO pagoms_db.metodo_pago (nombre, descripcion) VALUES
('Contado', 'Pago en efectivo'),
('Tarjeta Crédito', 'Pago con tarjeta de crédito'),
('Tarjeta Débito', 'Pago con tarjeta de débito'),
('Transferencia', 'Pago por transferencia bancaria'),
('Cheque', 'Pago con cheque');

-- Ajouter des repuestos
INSERT INTO repuestoms_db.repuesto (nombre, codigo, precio, stock, proveedor, categoria) VALUES
('Filtro de Aire', 'FA-001', 15000, 50, 'ProveedorX', 'Filtros'),
('Filtro de Aceite', 'FO-001', 8000, 75, 'ProveedorX', 'Filtros'),
('Pastillas de Freno', 'PB-001', 45000, 30, 'ProveedorY', 'Frenos'),
('Aceite Sintético', 'AC-001', 25000, 100, 'ProveedorZ', 'Lubricantes');
```

---

## 🔍 Vérification et Maintenance

### Vérifier l'Intégrité des Données

```sql
-- Vérifier les doublons
SELECT * FROM cliente WHERE rut IS NOT NULL 
GROUP BY rut HAVING COUNT(*) > 1;

-- Vérifier les ordres orphelines
SELECT * FROM orden_trabajo 
WHERE cliente_id NOT IN (SELECT id FROM cliente);

-- Vérifier les stocks bas
SELECT * FROM repuesto WHERE stock < 10;
```

### Nettoyer les Données

```sql
-- Supprimer les enregistrements orphelines
DELETE FROM diagnostico 
WHERE orden_id NOT IN (SELECT id FROM orden_trabajo);

-- Archiver les anciennes commandes
UPDATE orden_trabajo 
SET estado = 'ARCHIVADO' 
WHERE fecha_finalizacion < DATE_SUB(NOW(), INTERVAL 1 YEAR);
```

---

## 📈 Optimisation des Performances

### Créer des Indexes

```sql
-- Indexes pour las recherches fréquentes
CREATE INDEX idx_cliente_rut ON cliente(rut);
CREATE INDEX idx_empleado_rut ON empleado(rut);
CREATE INDEX idx_vehiculo_patente ON vehiculo(patente);
CREATE INDEX idx_orden_fecha ON orden_trabajo(fecha_creacion);
CREATE INDEX idx_pago_fecha ON pago(fecha);

-- Indexes pour les jointures
CREATE INDEX idx_reparacion_orden ON reparacion(orden_id);
CREATE INDEX idx_diagnostico_orden ON diagnostico(orden_id);
```

### Analyser et Optimiser

```sql
-- Analyser les tables
ANALYZE TABLE cliente;
ANALYZE TABLE vehiculo;
ANALYZE TABLE empleado;

-- Voir les statistiques des requêtes
EXPLAIN SELECT * FROM orden_trabajo WHERE estado = 'PENDIENTE';
```

---

## 🔒 Sécurité de la Base de Données

### Sauvegardes

```bash
# Sauvegarder une base de données
mysqldump -u root -p clientems_db > backup_cliente_2026-06-16.sql

# Sauvegarder toutes les bases
mysqldump -u root -p --all-databases > backup_all_2026-06-16.sql

# Restaurer une sauvegarde
mysql -u root -p clientems_db < backup_cliente_2026-06-16.sql
```

### Autorisations

```sql
-- Créer un utilisateur avec permissions limitées
CREATE USER 'app_user'@'localhost' IDENTIFIED BY 'secure_password';
GRANT SELECT, INSERT, UPDATE ON clientems_db.* TO 'app_user'@'localhost';
GRANT SELECT, INSERT, UPDATE ON vehiculoms_db.* TO 'app_user'@'localhost';
-- Pas de DELETE pour la sécurité

FLUSH PRIVILEGES;
```

---

## 📊 Monitoring et Logs

### Activer l'Audit

```sql
-- Voir les tables modifiées récemment
SELECT * FROM information_schema.TABLES 
WHERE TABLE_SCHEMA = 'clientems_db' 
ORDER BY UPDATE_TIME DESC;

-- Voir les connexions actives
SHOW PROCESSLIST;
```

---

## 🔄 Migration de Données

### Migrer entre Bases de Données

```bash
# Exporter une table
mysqldump -u root -p clientems_db cliente > cliente_backup.sql

# Importer dans une autre base
mysql -u root -p new_database < cliente_backup.sql
```

---

## ⚠️ Problèmes Courants et Solutions

| Problème | Solution |
|----------|----------|
| Connexion refusée | Vérifier les credentials et l'accès réseau |
| Table n'existe pas | Vérifier que Hibernate génère les tables (ddl-auto=update) |
| Données corrompues | Exécuter REPAIR TABLE ou restaurer depuis backup |
| Performances lentes | Créer des indexes, analyser les requêtes SLOW |

---

**Version Base de Données :** 1.0  
**Dernière mise à jour :** 2026-06-16
