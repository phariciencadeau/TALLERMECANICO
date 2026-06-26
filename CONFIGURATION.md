# Guide de Configuration - Taller Mecánico

## 📝 Configuration Générale

### Fichier de Configuration Principal

Chaque microservice dispose d'un fichier de configuration :

```
ServiceMS/src/main/resources/application.properties
```

## ⚙️ Configuration de Base

### ClienteMS (Port 8080)

**Fichier :** `ClienteMS/src/main/resources/application.properties`

```properties
# =========================
# Server Configuration
# =========================
spring.application.name=ClienteMS
server.port=8080
server.servlet.context-path=/

# =========================
# Database Configuration
# =========================
spring.datasource.url=jdbc:mysql://localhost:3306/clientems_db?serverTimezone=America/Santiago&useSSL=false&allowPublicKeyRetrieval=true
spring.datasource.username=root
spring.datasource.password=
spring.datasource.driver-class-name=com.mysql.cj.jdbc.Driver

# =========================
# JPA/Hibernate Configuration
# =========================
spring.jpa.hibernate.ddl-auto=update
spring.jpa.show-sql=false
spring.jpa.properties.hibernate.dialect=org.hibernate.dialect.MySQL8Dialect
spring.jpa.properties.hibernate.format_sql=true
spring.jpa.properties.hibernate.use_sql_comments=true

# =========================
# Logging Configuration
# =========================
logging.level.root=INFO
logging.level.cl.duoc=DEBUG
logging.level.org.hibernate=WARN
logging.pattern.console=%d{yyyy-MM-dd HH:mm:ss} - %msg%n
```

### VehiculoMS (Port 8081)

```properties
spring.application.name=VehiculoMS
server.port=8081
spring.datasource.url=jdbc:mysql://localhost:3306/vehiculoms_db?serverTimezone=America/Santiago&useSSL=false&allowPublicKeyRetrieval=true
spring.datasource.username=root
spring.datasource.password=
```

### EmpleadoMS (Port 8082)

```properties
spring.application.name=EmpleadoMS
server.port=8082
spring.datasource.url=jdbc:mysql://localhost:3306/empleadoms_db?serverTimezone=America/Santiago&useSSL=false&allowPublicKeyRetrieval=true
spring.datasource.username=root
spring.datasource.password=
```

### OrdenTrabajoMS (Port 8083)

```properties
spring.application.name=OrdenTrabajoMS
server.port=8083
spring.datasource.url=jdbc:mysql://localhost:3306/ordentrabajos_db?serverTimezone=America/Santiago&useSSL=false&allowPublicKeyRetrieval=true
spring.datasource.username=root
spring.datasource.password=
```

### DiagnosticoMS (Port 8084)

```properties
spring.application.name=DiagnosticoMS
server.port=8084
spring.datasource.url=jdbc:mysql://localhost:3306/diagnosticoms_db?serverTimezone=America/Santiago&useSSL=false&allowPublicKeyRetrieval=true
spring.datasource.username=root
spring.datasource.password=
```

### RepuestoMS (Port 8085)

```properties
spring.application.name=RepuestoMS
server.port=8085
spring.datasource.url=jdbc:mysql://localhost:3306/repuestoms_db?serverTimezone=America/Santiago&useSSL=false&allowPublicKeyRetrieval=true
spring.datasource.username=root
spring.datasource.password=
```

### ReparacionMS (Port 8086)

```properties
spring.application.name=ReparacionMS
server.port=8086
spring.datasource.url=jdbc:mysql://localhost:3306/reparacionms_db?serverTimezone=America/Santiago&useSSL=false&allowPublicKeyRetrieval=true
spring.datasource.username=root
spring.datasource.password=
```

### PagosMS (Port 8087)

```properties
spring.application.name=PagosMS
server.port=8087
spring.datasource.url=jdbc:mysql://localhost:3306/pagoms_db?serverTimezone=America/Santiago&useSSL=false&allowPublicKeyRetrieval=true
spring.datasource.username=root
spring.datasource.password=
```

---

## 🔐 Configuration Avancée

### 1. Profils Spring Boot

Créer des fichiers de configuration par environnement :

**application-dev.properties** (Développement)
```properties
spring.jpa.show-sql=true
logging.level.root=DEBUG
logging.level.org.hibernate.SQL=DEBUG
logging.level.org.hibernate.type.descriptor.sql.BasicBinder=TRACE
```

**application-prod.properties** (Production)
```properties
spring.jpa.show-sql=false
logging.level.root=WARN
spring.jpa.hibernate.ddl-auto=validate
```

**Démarrer avec un profil :**
```bash
java -jar target/ClienteMS-0.0.1-SNAPSHOT.jar --spring.profiles.active=dev
```

### 2. Configuration avec Variables d'Environnement

Créer un fichier `.env` (non committé) :

```env
DB_HOST=localhost
DB_PORT=3306
DB_USERNAME=root
DB_PASSWORD=password
CLIENTE_MS_PORT=8080
VEHICULO_MS_PORT=8081
```

Utiliser dans `application.properties` :
```properties
spring.datasource.url=jdbc:mysql://${DB_HOST}:${DB_PORT}/clientems_db
spring.datasource.username=${DB_USERNAME}
spring.datasource.password=${DB_PASSWORD}
server.port=${CLIENTE_MS_PORT}
```

### 3. Pool de Connexions HikariCP

Ajouter à `application.properties` :

```properties
# HikariCP Configuration
spring.datasource.hikari.maximum-pool-size=20
spring.datasource.hikari.minimum-idle=5
spring.datasource.hikari.connection-timeout=20000
spring.datasource.hikari.idle-timeout=300000
spring.datasource.hikari.max-lifetime=1200000
```

### 4. Configuration JPA Avancée

```properties
# Gestion des transactions
spring.jpa.properties.hibernate.enable_lazy_load_no_trans=true

# Batch processing
spring.jpa.properties.hibernate.jdbc.batch_size=20
spring.jpa.properties.hibernate.order_inserts=true
spring.jpa.properties.hibernate.order_updates=true

# Cache
spring.jpa.properties.hibernate.cache.use_second_level_cache=false
```

### 5. Configuration des Clients HTTP (Feign/RestTemplate)

Pour OrdenTrabajoMS qui appelle d'autres services :

```properties
# Timeout des appels inter-services
feign.client.config.default.connectTimeout=5000
feign.client.config.default.readTimeout=10000

# Retry logic
feign.client.config.default.retryer=feign.Retryer$Default
```

---

## 🔗 Endpoints de Santé

Chaque service Spring Boot expose automatiquement :

```
GET /actuator/health
```

Pour activer les endpoints Actuator, ajouter à `pom.xml` :

```xml
<dependency>
    <groupId>org.springframework.boot</groupId>
    <artifactId>spring-boot-starter-actuator</artifactId>
</dependency>
```

Puis configurer dans `application.properties` :

```properties
management.endpoints.web.exposure.include=health,metrics,info
management.endpoint.health.show-details=when-authorized
```

---

## 📊 Configuration du Logging

### Format de Log Personnalisé

```properties
logging.pattern.console=%d{yyyy-MM-dd HH:mm:ss} [%thread] %-5level %logger{36} - %msg%n
logging.pattern.file=%d{yyyy-MM-dd HH:mm:ss} [%thread] %-5level %logger{36} - %msg%n

# Fichier de log
logging.file.name=logs/application.log
logging.file.max-size=10MB
logging.file.max-history=30
```

### Niveaux de Log

```properties
# Root logger
logging.level.root=INFO

# Loggers spécifiques
logging.level.cl.duoc=DEBUG
logging.level.org.springframework.web=DEBUG
logging.level.org.hibernate.SQL=DEBUG
logging.level.org.hibernate.type=TRACE
```

---

## 🌐 Configuration CORS

Ajouter une classe de configuration :

**CorsConfig.java**
```java
@Configuration
public class CorsConfig {
    @Bean
    public WebMvcConfigurer corsConfigurer() {
        return new WebMvcConfigurer() {
            @Override
            public void addCorsMappings(CorsRegistry registry) {
                registry.addMapping("/api/**")
                    .allowedOrigins("http://localhost:3000", "http://localhost:4200")
                    .allowedMethods("GET", "POST", "PUT", "DELETE")
                    .allowedHeaders("*")
                    .allowCredentials(true)
                    .maxAge(3600);
            }
        };
    }
}
```

Ou via `application.properties` :
```properties
cors.allowed-origins=http://localhost:3000,http://localhost:4200
cors.allowed-methods=GET,POST,PUT,DELETE
cors.max-age=3600
```

---

## 🔐 Configuration de Sécurité

### Ajouter Spring Security

```xml
<dependency>
    <groupId>org.springframework.boot</groupId>
    <artifactId>spring-boot-starter-security</artifactId>
</dependency>
```

Configuration :
```properties
# Désactiver la sécurité par défaut pour le développement
spring.security.user.name=user
spring.security.user.password=password

# JWT (optionnel)
jwt.secret=your-secret-key
jwt.expiration=86400000
```

---

## 📦 Configuration de Stockage

### Fichiers Statiques

```properties
spring.resources.static-locations=classpath:/static/,classpath:/public/
```

### Upload de Fichiers

```properties
spring.servlet.multipart.max-file-size=10MB
spring.servlet.multipart.max-request-size=50MB
spring.servlet.multipart.enabled=true
```

---

## 🔄 Configuration des Services Inter-Microservices

### OrdenTrabajoMS - Clients de Services

Créer des configurations pour chaque client :

**WebClientConfig.java**
```java
@Configuration
public class WebClientConfig {
    @Bean
    public RestTemplate restTemplate() {
        return new RestTemplate();
    }
}
```

Configuration des URLs :
```properties
# URLs des microservices
service.cliente.url=http://localhost:8080
service.vehiculo.url=http://localhost:8081
service.empleado.url=http://localhost:8082
service.diagnostico.url=http://localhost:8084
```

---

## 🧪 Configuration pour Tests

**application-test.properties**
```properties
spring.datasource.url=jdbc:h2:mem:testdb
spring.datasource.driver-class-name=org.h2.Driver
spring.jpa.database-platform=org.hibernate.dialect.H2Dialect
spring.jpa.hibernate.ddl-auto=create-drop
```

---

## ✅ Checklist de Configuration

- [ ] Créer toutes les bases de données MySQL
- [ ] Configurer `application.properties` pour chaque service
- [ ] Vérifier les ports (pas de conflits)
- [ ] Configurer les connexions inter-services
- [ ] Vérifier les identifiants de base de données
- [ ] Configurer le timezone (America/Santiago)
- [ ] Configurer le logging
- [ ] Activer/Désactiver la génération DDL selon l'environnement
- [ ] Configurer CORS si nécessaire
- [ ] Configurer la sécurité si nécessaire

---

## 🚀 Démarrage avec Configuration Personnalisée

```bash
# Démarrer avec profil dev
java -Dspring.profiles.active=dev -jar ClienteMS-0.0.1-SNAPSHOT.jar

# Démarrer avec overrides de propriétés
java -Dspring.datasource.password=mypassword -jar ClienteMS-0.0.1-SNAPSHOT.jar

# Avec fichier de configuration externe
java -jar ClienteMS-0.0.1-SNAPSHOT.jar --spring.config.location=file:/etc/config/application.properties
```

---

**Version Configuration :** 1.0  
**Dernière mise à jour :** 2026-06-16
