# Guide d'Installation - Taller Mecánico

## 🔧 Configuration Système Requise

### Logiciels Obligatoires
- **Java** : JDK 25.0.3 ou supérieur
- **MySQL** : 8.0 ou supérieur
- **Maven** : 3.6 ou supérieur
- **Git** : Pour cloner le repository
- **Postman** : Pour tester les APIs (optionnel)

### Configuration Matérielle Recommandée
- **RAM** : Minimum 8GB
- **Espace disque** : Minimum 2GB
- **CPU** : Multi-cœurs

## 📥 Installation de Java

### Windows
1. Télécharger Java 25 depuis [oracle.com](https://www.oracle.com/java/technologies/downloads/)
2. Exécuter l'installateur
3. Vérifier l'installation :
   ```bash
   java -version
   ```

### Linux/Mac
```bash
sudo apt-get install openjdk-25-jdk
# ou
brew install openjdk@25
```

## 📥 Installation de MySQL

### Windows
1. Télécharger MySQL depuis [mysql.com](https://dev.mysql.com/downloads/mysql/)
2. Exécuter l'installateur
3. Configurer le service Windows

### Linux
```bash
sudo apt-get install mysql-server
sudo mysql_secure_installation
```

### Mac
```bash
brew install mysql
mysql.server start
```

## 📥 Installation de Maven

### Windows
1. Télécharger Maven depuis [maven.apache.org](https://maven.apache.org/download.cgi)
2. Extraire dans `C:\Program Files\Apache\maven`
3. Ajouter `MAVEN_HOME` aux variables d'environnement
4. Vérifier :
   ```bash
   mvn -version
   ```

### Linux/Mac
```bash
brew install maven
# ou
sudo apt-get install maven
```

## 🗄️ Configuration de la Base de Données

### 1. Créer les Bases de Données

Ouvrir MySQL et exécuter :

```sql
-- Créer les bases de données pour chaque service
CREATE DATABASE IF NOT EXISTS clientems_db CHARACTER SET utf8mb4 COLLATE utf8mb4_unicode_ci;
CREATE DATABASE IF NOT EXISTS vehiculoms_db CHARACTER SET utf8mb4 COLLATE utf8mb4_unicode_ci;
CREATE DATABASE IF NOT EXISTS empleadoms_db CHARACTER SET utf8mb4 COLLATE utf8mb4_unicode_ci;
CREATE DATABASE IF NOT EXISTS ordentrabajos_db CHARACTER SET utf8mb4 COLLATE utf8mb4_unicode_ci;
CREATE DATABASE IF NOT EXISTS diagnosticoms_db CHARACTER SET utf8mb4 COLLATE utf8mb4_unicode_ci;
CREATE DATABASE IF NOT EXISTS repuestoms_db CHARACTER SET utf8mb4 COLLATE utf8mb4_unicode_ci;
CREATE DATABASE IF NOT EXISTS reparacionms_db CHARACTER SET utf8mb4 COLLATE utf8mb4_unicode_ci;
CREATE DATABASE IF NOT EXISTS pagoms_db CHARACTER SET utf8mb4 COLLATE utf8mb4_unicode_ci;

-- Créer l'utilisateur pour les services (optionnel, par défaut: root)
CREATE USER 'taller_user'@'localhost' IDENTIFIED BY 'taller_password';

-- Donner les permissions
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

### 2. Insérer les Données Initiales (Optionnel)

Voir les scripts SQL spécifiques à chaque service dans leur dossier.

## 📂 Cloner et Préparer le Projet

### 1. Cloner le Repository
```bash
git clone https://github.com/your-org/TALLERMECANICO3.git
cd TALLERMECANICO3
```

### 2. Compiler Tous les Services

```bash
# Compiler tous les services avec Maven
mvn clean install

# Ou compiler individuellement
cd ClienteMS && mvn clean package
cd ../VehiculoMS && mvn clean package
# ... et ainsi de suite
```

Cela créera les fichiers JAR dans les dossiers `target/` de chaque service.

## ⚙️ Configuration des Services

### Configuration Commune

Chaque service a un fichier `src/main/resources/application.properties` :

```properties
# Configuration du serveur
server.port=8080

# Configuration MySQL
spring.datasource.url=jdbc:mysql://localhost:3306/clientems_db?serverTimezone=America/Santiago&useSSL=false&allowPublicKeyRetrieval=true
spring.datasource.username=root
spring.datasource.password=

# Configuration JPA/Hibernate
spring.jpa.hibernate.ddl-auto=update
spring.jpa.show-sql=false
spring.jpa.properties.hibernate.dialect=org.hibernate.dialect.MySQL8Dialect
spring.jpa.properties.hibernate.format_sql=true

# Logging
logging.level.root=INFO
logging.level.cl.duoc=DEBUG
```

### Configuration Spécifique par Service

| Service | Port | Database |
|---------|------|----------|
| ClienteMS | 8080 | clientems_db |
| VehiculoMS | 8081 | vehiculoms_db |
| EmpleadoMS | 8082 | empleadoms_db |
| OrdenTrabajoMS | 8083 | ordentrabajos_db |
| DiagnosticoMS | 8084 | diagnosticoms_db |
| RepuestoMS | 8085 | repuestoms_db |
| ReparacionMS | 8086 | reparacionms_db |
| PagosMS | 8087 | pagoms_db |

## 🚀 Démarrage des Services

### Option 1 : Démarrage Manuel (Terminal par service)

```bash
# Terminal 1 - ClienteMS
cd ClienteMS
java -jar target/ClienteMS-0.0.1-SNAPSHOT.jar

# Terminal 2 - VehiculoMS
cd VehiculoMS
java -jar target/VehiculoMS-0.0.1-SNAPSHOT.jar

# ... et ainsi de suite pour les autres services
```

### Option 2 : Script de Démarrage

#### Windows (`start-services.bat`)
```batch
@echo off
start "ClienteMS" cmd /k "cd ClienteMS && java -jar target/ClienteMS-0.0.1-SNAPSHOT.jar"
start "VehiculoMS" cmd /k "cd VehiculoMS && java -jar target/VehiculoMS-0.0.1-SNAPSHOT.jar"
start "EmpleadoMS" cmd /k "cd EmpleadoMS && java -jar target/EmpleadoMS-0.0.1-SNAPSHOT.jar"
start "OrdenTrabajoMS" cmd /k "cd OrdenTrabajoMS && java -jar target/OrdenTrabajoMS-0.0.1-SNAPSHOT.jar"
start "DiagnosticoMS" cmd /k "cd DiagnosticoMS && java -jar target/DiagnosticoMS-0.0.1-SNAPSHOT.jar"
start "RepuestoMS" cmd /k "cd RepuestoMS && java -jar target/RepuestoMS-0.0.1-SNAPSHOT.jar"
start "ReparacionMS" cmd /k "cd ReparacionMS && java -jar target/ReparacionMS-0.0.1-SNAPSHOT.jar"
start "PagosMS" cmd /k "cd PagosMS && java -jar target/PagosMS-0.0.1-SNAPSHOT.jar"
```

#### Linux/Mac (`start-services.sh`)
```bash
#!/bin/bash

cd ClienteMS && java -jar target/ClienteMS-0.0.1-SNAPSHOT.jar &
cd ../VehiculoMS && java -jar target/VehiculoMS-0.0.1-SNAPSHOT.jar &
cd ../EmpleadoMS && java -jar target/EmpleadoMS-0.0.1-SNAPSHOT.jar &
cd ../OrdenTrabajoMS && java -jar target/OrdenTrabajoMS-0.0.1-SNAPSHOT.jar &
cd ../DiagnosticoMS && java -jar target/DiagnosticoMS-0.0.1-SNAPSHOT.jar &
cd ../RepuestoMS && java -jar target/RepuestoMS-0.0.1-SNAPSHOT.jar &
cd ../ReparacionMS && java -jar target/ReparacionMS-0.0.1-SNAPSHOT.jar &
cd ../PagosMS && java -jar target/PagosMS-0.0.1-SNAPSHOT.jar &

wait
```

Rendre exécutable : `chmod +x start-services.sh`

### Option 3 : Utiliser VS Code

1. Configurer les tâches dans `.vscode/tasks.json`
2. Utiliser le terminal intégré
3. Ou utiliser l'extension Maven

## ✅ Vérification de l'Installation

### 1. Vérifier que les Services Sont en Ligne

```bash
# Tester chaque endpoint
curl http://localhost:8080/api/v1/clientes
curl http://localhost:8081/api/v1/vehiculos
curl http://localhost:8082/api/v1/empleados
curl http://localhost:8083/api/v1/ordenes-trabajo
curl http://localhost:8084/api/v1/diagnosticos
curl http://localhost:8085/api/v1/repuestos
curl http://localhost:8086/api/v1/reparaciones
curl http://localhost:8087/api/v1/pagos
```

Ou avec Postman :
- Importer la collection Postman
- Exécuter les tests de vérification

### 2. Vérifier les Logs

Chaque service affiche les logs au démarrage. Vérifier que :
- ✅ Application started
- ✅ Tomcat started on port XXXX
- ✅ Base de données connectée avec succès

## 🐛 Dépannage Courant

### Erreur : "Port already in use"
```bash
# Windows - Trouver le processus utilisant le port
netstat -ano | findstr :8080

# Linux - Tuer le processus
lsof -i :8080
kill -9 <PID>
```

### Erreur : "Connection refused" (MySQL)
```bash
# Vérifier que MySQL est en cours d'exécution
# Windows
net start MySQL80

# Linux
sudo systemctl start mysql

# Vérifier les identifiants dans application.properties
```

### Erreur : "Unknown database"
```bash
# Vérifier que la base de données existe
mysql -u root -p -e "SHOW DATABASES;"

# Recréer si nécessaire
mysql -u root -p < create-databases.sql
```

### Erreur de Compilation Maven
```bash
# Nettoyer et récompiler
mvn clean install -DskipTests

# Vérifier la version de Java
java -version
javac -version
```

## 📦 Structure des Dossiers Après Installation

```
TALLERMECANICO3/
├── ClienteMS/
│   ├── src/
│   ├── target/
│   │   └── ClienteMS-0.0.1-SNAPSHOT.jar  ← Fichier à exécuter
│   └── pom.xml
├── VehiculoMS/
│   ├── src/
│   ├── target/
│   │   └── VehiculoMS-0.0.1-SNAPSHOT.jar
│   └── pom.xml
├── ... (autres services)
├── README.md
├── INSTALLATION.md
├── start-services.bat (ou .sh)
└── create-databases.sql
```

## 🔄 Mise à Jour Ultérieure

```bash
# Récupérer les derniers changements
git pull origin main

# Recompiler
mvn clean install

# Redémarrer les services
# (tuer les processus actuels et relancer)
```

## 📞 Besoin d'Aide?

- Consulter les logs des services
- Vérifier la configuration MySQL
- Vérifier les ports disponibles
- Vérifier la version de Java
- Consulter [CONFIGURATION.md](./CONFIGURATION.md) pour plus de détails

---

**Version du Guide :** 1.0  
**Dernière mise à jour :** 2026-06-16
