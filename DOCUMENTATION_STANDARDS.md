# Guide de Documentation et Normes du Projet

## 📚 Standards de Documentation - Taller Mecánico

Ce document définit les normes et les règles de documentation pour tous les microservices du projet.

---

## 🎯 Objectifs

✅ **Code auto-documenté** : Les développeurs comprennent facilement le code  
✅ **API documentée** : Les clients/intégrateurs voient tous les endpoints et leurs usages  
✅ **Règles de gestion claires** : Les validations et contraintes sont explicites  
✅ **Facilité de maintenance** : Nouveau développeur peut onboarder rapidement

---

## 📖 1. Javadoc pour les Classes

### Format Standard

```java
/**
 * Nom de la Classe
 * 
 * Description brève (1-2 lignes).
 * 
 * Description détaillée si nécessaire.
 * Expliquer le rôle de cette classe dans l'architecture.
 * 
 * Exemple d'utilisation (si applicable).
 * 
 * @author Nom de l'équipe ou auteur
 * @version 1.0
 * @since 2026-06-16
 */
```

### Exemple Complet

```java
/**
 * OrdenTrabajo Entity
 * 
 * Représente une ordre de travail dans le système du taller mécánico.
 * Une ordre de travail est le document principal qui vincule un cliente,
 * son vehiculo, un empleado et toutes les activités de réparation.
 * 
 * @author Taller Mecánico Team
 * @version 1.0
 * @since 2026-06-16
 */
@Data
@Entity
@Table(name = "orden_trabajo")
@Schema(name = "OrdenTrabajo", description = "Représente une ordre de travail")
public class OrdenTrabajo { ... }
```

---

## 📝 2. Javadoc pour les Attributs

### Format Standard

```java
/**
 * Brève description de l'attribut.
 * 
 * Description détaillée si nécessaire.
 * Expliquer le contexte et l'utilité.
 * 
 * @example valeur d'exemple
 * @required true/false
 * @minLength/maxLength/pattern
 * @relationship Classe liée (si c'est une FK)
 */
```

### Exemple Complet

```java
/**
 * Identificateur unique de l'ordre de travail.
 * Se génère automatiquement avec stratégie IDENTITY.
 * 
 * @example 1
 */
@Id
@GeneratedValue(strategy = GenerationType.IDENTITY)
@Schema(
    description = "Identificateur unique de l'ordre de travail",
    example = "1",
    accessMode = Schema.AccessMode.READ_ONLY
)
private Integer id;

/**
 * Identificateur du client associé à cette ordre.
 * Référence à la table cliente dans ClienteMS.
 * Représente le propriétaire du véhicule.
 * 
 * @example 1
 * @required true
 * @relationship Cliente (via ClienteMS)
 */
@Column(name = "cliente_id", nullable = false)
@Schema(
    description = "Identificateur du client propriétaire du véhicule",
    example = "1",
    requiredMode = Schema.RequiredMode.REQUIRED
)
private Integer clienteId;
```

---

## 🔧 3. Javadoc pour les Méthodes du Contrôleur

### Format Standard avec Swagger

```java
/**
 * Brève description de la méthode.
 * 
 * Description détaillée :
 * - Ce que fait la méthode
 * - Comment l'utiliser
 * - Cas d'usage
 * 
 * Regles de Negocio:
 * - Contrainte 1
 * - Contrainte 2
 * - Validation effectuée
 * 
 * @param parametre Description du paramètre
 * @return Description de la réponse
 * @throws RuntimeException circonstances d'erreur
 * 
 * @example METHODE /url
 *          Body: { exemple d'envoi }
 *          Response: 200 OK { exemple de réponse }
 */
@PostMapping("/endpoint")
@Operation(
    summary = "Résumé court et clair",
    description = "Description plus détaillée pour Swagger UI",
    operationId = "idMethode"
)
@ApiResponses(value = {
    @ApiResponse(
        responseCode = "200",
        description = "Description du succès",
        content = @Content(schema = @Schema(implementation = Classe.class))
    ),
    @ApiResponse(
        responseCode = "400",
        description = "Erreur de validation"
    ),
    @ApiResponse(
        responseCode = "404",
        description = "Ressource non trouvée"
    )
})
public ResponseEntity<Classe> methode(
    @RequestBody 
    @Parameter(description = "Description du paramètre")
    Classe obj
) { ... }
```

### Exemple Complet (Tiré du Projet)

```java
/**
 * Créer une nouvelle ordre de travail
 * 
 * Enregistre une nouvelle ordre de travail dans le système.
 * Valide que tous les champs requis sont présents.
 * 
 * Regles de Negocio:
 * - Tous les champs sont obligatoires
 * - Le client doit exister dans ClienteMS
 * - L'employé doit exister dans EmpleadoMS
 * - Le véhicule doit exister dans VehiculoMS
 * - La description doit avoir entre 3 et 500 caractères
 * - Se génère automatiquement un ID unique
 * 
 * @param ordenTrabajo Objet OrdenTrabajo avec les données à enregistrer
 * @return OrdenTrabajo créée avec ID généré
 * @throws RuntimeException si erreur de validation ou base de données
 * 
 * @example POST /api/v1/ordenes-trabajo
 *          Body: {
 *            "descripcion": "Cambio de aceite y filtros",
 *            "fechaCreacion": "2026-06-16",
 *            "clienteId": 1,
 *            "empleadoId": 1,
 *            "vehiculoId": 1
 *          }
 *          Response: 201 Created
 */
@PostMapping
@Operation(
    summary = "Crear nueva orden de trabajo",
    description = "Registra una nueva orden de trabajo en el sistema. " +
                  "Valida que todos los campos requeridos estén presentes y sean válidos.",
    operationId = "guardarOrdenTrabajo"
)
@ApiResponses(value = {
    @ApiResponse(
        responseCode = "201",
        description = "Orden de trabajo creada exitosamente",
        content = @Content(schema = @Schema(implementation = OrdenTrabajo.class))
    ),
    @ApiResponse(
        responseCode = "400",
        description = "Datos inválidos o incompletos"
    )
})
public ResponseEntity<OrdenTrabajo> guardarOrdenTrabajo(
    @RequestBody 
    @Parameter(description = "Datos de la nueva orden")
    OrdenTrabajo ordenTrabajo
) { ... }
```

---

## 🔒 4. Regles de Negocio Obligatoires

Chaque endpoint DOIT documenter ses regles de negocio. Exemples :

### Validations

```java
/**
 * Regles de Negocio:
 * - Email doit être unique
 * - Edad >= 18 ans
 * - Fecha debe estar en formato YYYY-MM-DD
 * - Solo caracteres alfanuméricos permitidos
 */
```

### Autorisations

```java
/**
 * Regles de Negocio:
 * - Solo usuarios con rol ADMIN pueden eliminar
 * - Solo el propietario puede modificar sus datos
 * - No se puede eliminar si hay órdenes asociadas
 */
```

### Procesos

```java
/**
 * Regles de Negocio:
 * - Si estado es FINALIZADO, no se puede modificar
 * - Trigger: Al crear una orden, se envía email al cliente
 * - Cascade: Al eliminar cliente, se eliminan sus órdenes
 */
```

---

## 🔗 5. Anotaciones @Schema para Swagger

### Atributos de Entité

Toutes les entités doivent avoir :

```java
@Schema(
    name = "NomEntidade",
    description = "Description de l'entité",
    example = "JSON example si applicable"
)
public class Entidad { ... }
```

### Atributs de Classe

```java
@Schema(
    description = "Description de ce champ",
    example = "Exemple de valeur",
    minLength = 3,
    maxLength = 100,
    pattern = "regex si applicable",
    requiredMode = Schema.RequiredMode.REQUIRED  // ou NOT_REQUIRED
)
private String nombre;
```

### Valeurs Spéciales

```java
// Champ auto-généré (lecture seule)
@Schema(
    description = "ID auto-généré",
    accessMode = Schema.AccessMode.READ_ONLY
)
private Integer id;

// Champ d'entrée seulement (pas en réponse)
@Schema(
    description = "Mot de passe",
    accessMode = Schema.AccessMode.WRITE_ONLY
)
private String password;
```

---

## 6. Configuration dans application.properties

### Pour Chaque Service

```properties
# ===================================================
# SpringDoc OpenAPI / Swagger Configuration
# ===================================================
springdoc.swagger-ui.enabled=true
springdoc.swagger-ui.path=/swagger-ui.html
springdoc.api-docs.path=/v3/api-docs

# API Information
springdoc.api-title=Service Name API
springdoc.api-description=Description du service
springdoc.api-version=1.0.0

# Contact
springdoc.contact-name=Taller Mecánico Team
springdoc.contact-email=support@email.com

# Serveurs
springdoc.servers[0].url=http://localhost:8080
springdoc.servers[0].description=Servidor de Desarrollo

# Packages à scanner
springdoc.packagesToScan=cl.duoc.ServiceMS
```

---

## 📚 7. Dépendances Requises dans pom.xml

```xml
<!-- SpringDoc OpenAPI for API Documentation (Swagger) -->
<dependency>
    <groupId>org.springdoc</groupId>
    <artifactId>springdoc-openapi-starter-webmvc-ui</artifactId>
    <version>2.6.0</version>
</dependency>
```

Ajouter cela à chaque service pour générer la documentation automatiquement.

---

## 🔍 8. Accéder à la Documentation

### URLs de Swagger UI

Après démarrage du service :

- **ClienteMS** : http://localhost:8080/swagger-ui.html
- **VehiculoMS** : http://localhost:8081/swagger-ui.html
- **EmpleadoMS** : http://localhost:8082/swagger-ui.html
- **OrdenTrabajoMS** : http://localhost:8083/swagger-ui.html
- **DiagnosticoMS** : http://localhost:8084/swagger-ui.html
- **RepuestoMS** : http://localhost:8085/swagger-ui.html
- **ReparacionMS** : http://localhost:8086/swagger-ui.html
- **PagosMS** : http://localhost:8087/swagger-ui.html

### Fichier OpenAPI JSON

- Format : `http://localhost:PORT/v3/api-docs`
- Exemple : http://localhost:8083/v3/api-docs

---

## ✅ Checklist de Documentation

Pour chaque classe :
- [ ] Javadoc avec description de la classe
- [ ] @author, @version, @since
- [ ] @Schema avec description

Pour chaque attribut :
- [ ] Javadoc explicative
- [ ] @Schema avec exemple
- [ ] Example et constraints documentés

Pour chaque endpoint :
- [ ] Javadoc complet avec regles de negocio
- [ ] @Operation avec summary et description
- [ ] @ApiResponses pour tous les codes HTTP possibles
- [ ] @Parameter pour chaque paramètre
- [ ] Exemple complet (METHODE, URL, Body, Response)

---

## 🚀 Appliquer à Tous les Services

### Template pour POM.xml

Ajouter cette dépendance à chaque `pom.xml` :

```xml
<!-- SpringDoc OpenAPI for API Documentation -->
<dependency>
    <groupId>org.springdoc</groupId>
    <artifactId>springdoc-openapi-starter-webmvc-ui</artifactId>
    <version>2.6.0</version>
</dependency>
```

### Template pour application.properties

```properties
# ===================================================
# SpringDoc OpenAPI / Swagger Configuration
# ===================================================
springdoc.swagger-ui.enabled=true
springdoc.swagger-ui.path=/swagger-ui.html
springdoc.api-docs.path=/v3/api-docs
springdoc.api-title={{SERVICE_NAME}} API
springdoc.api-description={{SERVICE_DESCRIPTION}}
springdoc.api-version=1.0.0
springdoc.contact-name=Taller Mecánico Team
springdoc.contact-email=support@tallermecanicoapi.com
springdoc.servers[0].url=http://localhost:{{SERVICE_PORT}}
springdoc.servers[0].description=Servidor de Desarrollo
springdoc.packagesToScan=cl.duoc.{{SERVICE_NAME}}
```

### Steps pour Chaque Service

1. Ajouter dépendance SpringDoc au `pom.xml`
2. Ajouter configuration Swagger à `application.properties`
3. Ajouter @Schema sur entités
4. Ajouter @Operation, @ApiResponse sur contrôleurs
5. Documenter avec Javadoc

---

## 📊 Exemple de Résultat

Une fois appliquées ces normes, les développeurs et clients peuvent :

1. **Découvrir les APIs** : Accéder à http://localhost:PORT/swagger-ui.html
2. **Voir tous les endpoints** : Interface interactive Swagger UI
3. **Comprendre les paramètres** : Descriptions claires et exemples
4. **Tester directement** : Bouton "Try it out" dans Swagger
5. **Consulter les codes d'erreur** : Tous les codes HTTP documentés
6. **Lire les regles de negocio** : Dans la documentation Javadoc

---

## 🎓 Avantages

✅ **Auto-documentation** : Pas besoin de maintenir doc séparement  
✅ **Tests facilités** : Swagger UI pour tester directement  
✅ **Onboarding rapide** : Nouveau dev comprend vite  
✅ **Client integrations** : Clientes voient clairement l'API  
✅ **Maintenabilité** : Code et doc toujours synchronisés  
✅ **Qualité** : Force les devs à bien structurer le code  

---

## 📝 Notes

- Les annotations Swagger ne changent PAS le code métier
- C'est du pur "documentation augmentée"
- Valide avec le principe SOLID (Single Responsibility)
- Approche professionnelle standard en industrie

---

**Version Document** : 1.0  
**Dernière mise à jour** : 2026-06-16  
**Status** : Documentation Officielle du Projet
