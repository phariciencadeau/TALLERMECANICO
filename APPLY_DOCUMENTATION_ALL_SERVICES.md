# Script d'Application - Documentation à Tous les Services

## 📋 Récapitulatif des Modifications Effectuées

### ✅ OrdenTrabajoMS (COMPLÉTÉ)

- [x] Dépendance SpringDoc ajoutée à `pom.xml`
- [x] Classe `OrdenTrabajo` documentée avec Javadoc et @Schema
- [x] Contrôleur `OrdenTrabajoController` entièrement documenté avec @Operation et @ApiResponse
- [x] `application.properties` configuré pour Swagger/SpringDoc
- [x] Accessible via : http://localhost:8083/swagger-ui.html

---

## 🔄 À Faire pour les Autres Services

Appliquer les modifications suivantes à chaque microservice :

### Service : ClienteMS (Port 8080)

#### 1. Modifier `pom.xml`

Localiser la section `<dependencies>` et ajouter :

```xml
<!-- SpringDoc OpenAPI for API Documentation (Swagger) -->
<dependency>
    <groupId>org.springdoc</groupId>
    <artifactId>springdoc-openapi-starter-webmvc-ui</artifactId>
    <version>2.6.0</version>
</dependency>
```

#### 2. Modifier `application.properties`

Remplacer par :

```properties
spring.application.name=ClienteMS

# ===================================================
# Server Configuration
# ===================================================
server.port=8080

# ===================================================
# Database Configuration
# ===================================================
spring.datasource.url=jdbc:mysql://localhost:3306/clientems_db
spring.datasource.username=root
spring.datasource.password=
spring.jpa.hibernate.ddl-auto=update
spring.jpa.show-sql=false
spring.jpa.properties.hibernate.dialect=org.hibernate.dialect.MySQLDialect

# ===================================================
# SpringDoc OpenAPI / Swagger Configuration
# ===================================================
springdoc.swagger-ui.enabled=true
springdoc.swagger-ui.path=/swagger-ui.html
springdoc.swagger-ui.operations-sorter=method
springdoc.swagger-ui.tags-sorter=alpha

springdoc.api-docs.path=/v3/api-docs
springdoc.api-docs.enabled=true

# API Information
springdoc.api-title=Cliente MS API
springdoc.api-description=Microservicio para la gestión de clientes en el taller mecánico. Proporciona endpoints REST para crear, leer, actualizar y eliminar clientes.
springdoc.api-version=1.0.0
springdoc.api-license-name=MIT

# Contact Information
springdoc.contact-name=Taller Mecánico Team
springdoc.contact-url=https://github.com/your-org/TALLERMECANICO3
springdoc.contact-email=support@tallermecanicoapi.com

# Server Information for Swagger
springdoc.servers[0].url=http://localhost:8080
springdoc.servers[0].description=Servidor de Desarrollo

# Package to scan
springdoc.packagesToScan=cl.duoc.ClienteMS

# ===================================================
# Logging Configuration
# ===================================================
logging.level.root=INFO
logging.level.cl.duoc=DEBUG
logging.level.org.springframework.web=WARN
logging.level.org.hibernate=WARN
```

#### 3. Documentar Entités

Pour chaque classe en `src/main/java/.../model/` :

```java
import io.swagger.v3.oas.annotations.media.Schema;

/**
 * Cliente Entity
 * 
 * Representa un cliente del taller mecánico.
 * Un cliente es quien solicita los servicios de reparación o mantenimiento.
 * 
 * @author Taller Mecánico Team
 * @version 1.0
 * @since 2026-06-16
 */
@Data
@AllArgsConstructor
@NoArgsConstructor
@Entity
@Table(name = "cliente")
@Schema(name = "Cliente", description = "Representa un cliente del taller mecánico")
public class Cliente {
    
    /**
     * Identificador único del cliente.
     * Se genera automáticamente.
     * 
     * @example 1
     */
    @Id
    @GeneratedValue(strategy = GenerationType.IDENTITY)
    @Schema(
        description = "Identificador único del cliente",
        example = "1",
        accessMode = Schema.AccessMode.READ_ONLY
    )
    private Integer id;
    
    // ... resto de atributos con Javadoc y @Schema similares
}
```

#### 4. Documentar Contrôleur

Pour `src/main/java/.../controller/ClienteController.java` :

```java
import io.swagger.v3.oas.annotations.Operation;
import io.swagger.v3.oas.annotations.Parameter;
import io.swagger.v3.oas.annotations.responses.ApiResponse;
import io.swagger.v3.oas.annotations.responses.ApiResponses;
import io.swagger.v3.oas.annotations.tags.Tag;

/**
 * ClienteController
 * 
 * API REST para la gestión de clientes...
 */
@RestController
@RequestMapping("/api/v1/clientes")
@Tag(name = "Clientes", description = "API para gestión de clientes")
public class ClienteController {
    
    /**
     * Listar todos los clientes
     * 
     * Recupera una lista completa de todos los clientes registrados.
     * Regles de Negocio: Solo retorna clientes activos.
     */
    @GetMapping
    @Operation(
        summary = "Listar todos los clientes",
        description = "Recupera una lista completa de todos los clientes",
        operationId = "listarClientes"
    )
    @ApiResponses(value = {
        @ApiResponse(
            responseCode = "200",
            description = "Lista de clientes recuperada exitosamente"
        ),
        @ApiResponse(
            responseCode = "204",
            description = "No hay clientes registrados"
        )
    })
    public ResponseEntity<List<Cliente>> listar() {
        // ... implementación
    }
    
    // Documenter TOUS les autres endpoints similairement
}
```

---

### Service : VehiculoMS (Port 8081)

#### Même processus que ClienteMS

1. Ajouter dépendance SpringDoc au `pom.xml`
2. Configurer `application.properties` (port 8081, base vehiculoms_db)
3. Ajouter Javadoc et @Schema à `Vehiculo.java`
4. Documenter `VehiculoController.java`

**Fichier de configuration à utiliser :**

```properties
springdoc.api-title=Vehiculo MS API
springdoc.api-description=Microservicio para la gestión de vehículos
springdoc.servers[0].url=http://localhost:8081
springdoc.packagesToScan=cl.duoc.VehiculoMS
```

---

### Service : EmpleadoMS (Port 8082)

Même processus. Configuration :

```properties
springdoc.api-title=Empleado MS API
springdoc.api-description=Microservicio para la gestión de empleados
springdoc.servers[0].url=http://localhost:8082
springdoc.packagesToScan=cl.duoc.EmpleadoMS
```

---

### Service : DiagnosticoMS (Port 8084)

Même processus. Configuration :

```properties
springdoc.api-title=Diagnostico MS API
springdoc.api-description=Microservicio para la gestión de diagnósticos
springdoc.servers[0].url=http://localhost:8084
springdoc.packagesToScan=cl.duoc.DiagnosticoMS
```

---

### Service : RepuestoMS (Port 8085)

Même processus. Configuration :

```properties
springdoc.api-title=Repuesto MS API
springdoc.api-description=Microservicio para la gestión de repuestos
springdoc.servers[0].url=http://localhost:8085
springdoc.packagesToScan=cl.duoc.RepuestoMS
```

---

### Service : ReparacionMS (Port 8086)

Même processus. Configuration :

```properties
springdoc.api-title=Reparacion MS API
springdoc.api-description=Microservicio para la gestión de reparaciones
springdoc.servers[0].url=http://localhost:8086
springdoc.packagesToScan=cl.duoc.ReparacionMS
```

---

### Service : PagosMS (Port 8087)

Même processus. Configuration :

```properties
springdoc.api-title=Pagos MS API
springdoc.api-description=Microservicio para la gestión de pagos
springdoc.servers[0].url=http://localhost:8087
springdoc.packagesToScan=cl.duoc.PagosMS
```

---

## 📊 Statut d'Application

| Service | Dépendance | Configuration | Entités | Contrôleur | Swagger | Status |
|---------|-----------|---------------|---------|-----------|---------|--------|
| ClienteMS | ❌ À faire | ❌ À faire | ❌ À faire | ❌ À faire | ❌ Non | À faire |
| VehiculoMS | ❌ À faire | ❌ À faire | ❌ À faire | ❌ À faire | ❌ Non | À faire |
| EmpleadoMS | ❌ À faire | ❌ À faire | ❌ À faire | ❌ À faire | ❌ Non | À faire |
| **OrdenTrabajoMS** | ✅ Fait | ✅ Fait | ✅ Fait | ✅ Fait | ✅ OUI | ✅ Complet |
| DiagnosticoMS | ❌ À faire | ❌ À faire | ❌ À faire | ❌ À faire | ❌ Non | À faire |
| RepuestoMS | ❌ À faire | ❌ À faire | ❌ À faire | ❌ À faire | ❌ Non | À faire |
| ReparacionMS | ❌ À faire | ❌ À faire | ❌ À faire | ❌ À faire | ❌ Non | À faire |
| PagosMS | ❌ À faire | ❌ À faire | ❌ À faire | ❌ À faire | ❌ Non | À faire |

---

## 🧩 Template Complet pour une Entité

Copier-coller ce template pour chaque classe modèle :

```java
package cl.duoc.ServiceMS.model;

import jakarta.persistence.*;
import lombok.*;
import io.swagger.v3.oas.annotations.media.Schema;

/**
 * CLASSNAME Entity
 * 
 * Brève description.
 * Description plus détaillée si nécessaire.
 * 
 * @author Taller Mecánico Team
 * @version 1.0
 * @since 2026-06-16
 */
@Data
@AllArgsConstructor
@NoArgsConstructor
@Entity
@Table(name = "table_name")
@Schema(name = "CLASSNAME", description = "Description pour Swagger")
public class CLASSNAME {
    
    /**
     * Description de l'attribut.
     * @example exemplar value
     */
    @Id
    @GeneratedValue(strategy = GenerationType.IDENTITY)
    @Schema(
        description = "Identificador único",
        example = "1",
        accessMode = Schema.AccessMode.READ_ONLY
    )
    private Integer id;
    
    // Autres attributs...
}
```

---

## 🧩 Template Complet pour un Contrôleur

```java
package cl.duoc.ServiceMS.controller;

import org.springframework.beans.factory.annotation.Autowired;
import org.springframework.http.ResponseEntity;
import org.springframework.web.bind.annotation.*;
import io.swagger.v3.oas.annotations.*;
import io.swagger.v3.oas.annotations.responses.*;
import io.swagger.v3.oas.annotations.tags.Tag;

/**
 * CLASSNAMEController
 * 
 * API REST pour la gestion de...
 */
@RestController
@RequestMapping("/api/v1/resources")
@Tag(name = "Resources", description = "API pour gestión de resources")
public class CLASSNAMEController {
    
    @Autowired
    private CLASSNAMEService service;
    
    /**
     * Listar todos los CLASSNAME
     * 
     * Recupera una lista completa...
     * Regles de Negocio: ...
     */
    @GetMapping
    @Operation(
        summary = "Listar todos",
        description = "Recupera lista completa",
        operationId = "listar"
    )
    @ApiResponses({
        @ApiResponse(responseCode = "200", description = "Éxito"),
        @ApiResponse(responseCode = "204", description = "Sin contenido")
    })
    public ResponseEntity<List<CLASSNAME>> listar() {
        // Implémentation...
    }
}
```

---

## 🚀 Commande Maven pour Compiler

Après avoir appliqué les modifications :

```bash
cd ServiceMS
mvn clean install -DskipTests
```

---

## ✅ Vérification

Après l'application complète :

```bash
# Démarrer un service
cd OrdenTrabajoMS
java -jar target/OrdenTrabajoMS-0.0.1-SNAPSHOT.jar

# Accéder à Swagger UI
curl http://localhost:8083/swagger-ui.html

# Ou via navigateur
# http://localhost:8083/swagger-ui.html

# Voir la doc JSON
curl http://localhost:8083/v3/api-docs
```

---

## 📞 Aide

Si tu as besoin que j'applique ces modifications à tous les services automatiquement, dis-moi !

Je peux :
1. Ajouter la dépendance SpringDoc à TOUS les `pom.xml`
2. Configurer TOUS les `application.properties`
3. Documenter les entités principales
4. Documenter les contrôleurs
5. Compiler et vérifier

---

**Version Guide** : 1.0  
**Dernière mise à jour** : 2026-06-16  
**Auteur** : GitHub Copilot - Taller Mecánico Project
