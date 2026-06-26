# Architecture Système - Taller Mecánico

## 📐 Vue d'ensemble Architecturale

Ce projet utilise une **architecture microservices** où chaque domaine métier est géré par un service indépendant avec sa propre base de données.

```
┌─────────────────────────────────────────────────────────────────┐
│                    Client / Postman / Frontend                   │
└──────┬──────────────────────────────────────────────────────────┘
       │ HTTP/REST
       ├─────────────────────────────────────────────────────────┐
       │                                                           │
   ┌───▼────┐  ┌──────────┐  ┌──────────┐  ┌──────────┐  ┌─────┐
   │ Cliente │  │ Vehiculo │  │ Empleado │  │ Orden    │  │ ...  │
   │   MS    │  │    MS    │  │   MS     │  │ Trabajo  │  │      │
   │ 8080    │  │  8081    │  │  8082    │  │  8083    │  │      │
   └───┬────┘  └──────────┘  └──────────┘  └──────────┘  └─────┘
       │           │              │             │
   ┌───▼────┐  ┌───▼──────┐  ┌────▼───┐   ┌────▼─────┐
   │ Cliente │  │ Vehiculo │  │Empleado│   │OrdenTrab│
   │  DB     │  │   DB     │  │  DB    │   │   DB    │
   │ MySQL   │  │  MySQL   │  │ MySQL  │   │  MySQL  │
   └────────┘  └──────────┘  └────────┘   └─────────┘
```

## 🔄 Patterns et Principes

### 1. **Microservices Indépendants**
- Chaque service gère son propre domaine
- Base de données dédiée par service
- Communication via API REST

### 2. **Communication Inter-Services**
Les services communiquent entre eux via HTTP :
- **ClienteClient.java** : Communication du service OrdenTrabajo vers ClienteMS
- **VehiculoClient.java** : Communication du service OrdenTrabajo vers VehiculoMS
- **EmpleadoClient.java** : Communication du service OrdenTrabajo vers EmpleadoMS

### 3. **Structure de Chaque Service**
```
ServiceMS/
├── src/main/java/cl/duoc/ServiceMS/
│   ├── controller/       # Endpoints REST
│   ├── service/          # Logique métier
│   ├── model/            # Entités JPA
│   ├── repository/       # Accès aux données
│   ├── dto/              # Data Transfer Objects
│   ├── client/           # Clients HTTP (appels d'autres services)
│   └── ServiceMsApplication.java  # Classe principale
├── src/main/resources/
│   ├── application.properties   # Configuration
│   └── templates/               # Templates HTML (le cas échéant)
├── pom.xml              # Dépendances Maven
└── HELP.md              # Aide Spring Boot
```

## 🔌 Services Détaillés

### ClienteMS (Port 8080)
**Responsabilité :** Gestion des clients  
**Base de données :** `clientems_db`  
**Entités principales :**
- Cliente (Client)
- Contacto (Contact information)

**Endpoints :**
- GET/POST `/api/v1/clientes`
- GET/PUT/DELETE `/api/v1/clientes/{id}`

---

### VehiculoMS (Port 8081)
**Responsabilité :** Gestion des véhicules  
**Base de données :** `vehiculoms_db`  
**Entités principales :**
- Vehiculo (Véhicule)

**Endpoints :**
- GET/POST `/api/v1/vehiculos`
- GET/PUT/DELETE `/api/v1/vehiculos/{id}`

---

### EmpleadoMS (Port 8082)
**Responsabilité :** Gestion des employés  
**Base de données :** `empleadoms_db`  
**Entités principales :**
- Empleado (Employé)
- Especialidad (Spécialité)

**Endpoints :**
- GET/POST `/api/v1/empleados`
- GET/PUT/DELETE `/api/v1/empleados/{id}`

---

### OrdenTrabajoMS (Port 8083)
**Responsabilité :** Gestion des ordres de travail (orchestration)  
**Base de données :** `ordentrabajos_db`  
**Entités principales :**
- OrdenTrabajo (Ordre de travail)

**Clients internes (appels à d'autres services) :**
- ClienteClient → ClienteMS
- VehiculoClient → VehiculoMS
- EmpleadoClient → EmpleadoMS

**Endpoints :**
- GET/POST `/api/v1/ordenes-trabajo`
- GET/PUT/DELETE `/api/v1/ordenes-trabajo/{id}`
- GET `/api/v1/ordenes-trabajo/cliente/{clienteId}`
- **POST** `/api/v1/ordenes-trabajo/detalle/{id}` ← *Récemment changé de GET à POST*

---

### DiagnosticoMS (Port 8084)
**Responsabilité :** Gestion des diagnostics  
**Base de données :** `diagnosticoms_db`  
**Entités principales :**
- Diagnostico (Diagnostic)

**Endpoints :**
- GET/POST `/api/v1/diagnosticos`
- GET/PUT/DELETE `/api/v1/diagnosticos/{id}`

---

### RepuestoMS (Port 8085)
**Responsabilité :** Gestion des pièces de rechange  
**Base de données :** `repuestoms_db`  
**Entités principales :**
- Repuesto (Pièce de rechange)

**Endpoints :**
- GET/POST `/api/v1/repuestos`
- GET/PUT/DELETE `/api/v1/repuestos/{id}`

---

### ReparacionMS (Port 8086)
**Responsabilité :** Gestion des réparations  
**Base de données :** `reparacionms_db`  
**Entités principales :**
- Reparacion (Réparation)

**Endpoints :**
- GET/POST `/api/v1/reparaciones`
- GET/PUT/DELETE `/api/v1/reparaciones/{id}`

---

### PagosMS (Port 8087)
**Responsabilité :** Gestion des paiements  
**Base de données :** `pagoms_db`  
**Entités principales :**
- Pago (Paiement)
- MetodoPago (Méthode de paiement)

**Endpoints :**
- GET/POST `/api/v1/pagos`
- GET/PUT/DELETE `/api/v1/pagos/{id}`

## 🔀 Flux de Communication

### Exemple : Créer une Ordre de Travail

```
POST /api/v1/ordenes-trabajo
├── 1. OrdenTrabajoController.guardarOrdenTrabajo()
├── 2. OrdenTrabajoService.guardarOrdenTrabajo()
├── 3. Valider les données (Cliente, Vehiculo, Empleado, etc.)
│   ├── ClienteClient.verificarCliente(clienteId)
│   │   └─► GET http://localhost:8080/api/v1/clientes/{id}
│   ├── VehiculoClient.verificarVehiculo(vehiculoId)
│   │   └─► GET http://localhost:8081/api/v1/vehiculos/{id}
│   └── EmpleadoClient.verificarEmpleado(empleadoId)
│       └─► GET http://localhost:8082/api/v1/empleados/{id}
├── 4. Sauvegarder la OrdenTrabajo
└── 5. Retourner la réponse
```

## 🔐 Sécurité et Isolement

### Avantages de cette Architecture

✅ **Indépendance :** Chaque service peut être développé/déployé indépendamment  
✅ **Scalabilité :** Chaque service peut être scalé séparément  
✅ **Résilience :** Un service en panne n'affecte pas les autres  
✅ **Flexibilité :** Technologie et base de données différentes possibles par service  

### Défis et Solutions

| Défi | Solution |
|------|----------|
| Transactions distribuées | Implémenter la saga pattern ou eventual consistency |
| Communication réseau | Circuit breaker, retry logic, timeouts |
| Duplication de données | Bien définir les responsabilités par service |

## 📊 Considérations de Performance

1. **Appels HTTP inter-services :** Latence réseau à considérer
2. **Caching :** À implémenter pour les données fréquemment accédées
3. **Batching :** Grouper les requêtes quand possible
4. **Monitoring :** Implémenter des métriques centralisées

## 🔄 Patterns Utilisés

### 1. **Repository Pattern**
```
Controller → Service → Repository → JPA → MySQL
```

### 2. **DTO Pattern**
Utilisation de DTOs pour transférer les données entre services

### 3. **Client Pattern**
Classes `*Client.java` pour abstraire les appels HTTP inter-services

## 🚀 Evolution Potentielle

Pour améliorer cette architecture :

1. **API Gateway** : Router centralisé pour tous les services
2. **Service Registry** : Consul, Eureka pour la découverte de services
3. **Message Queue** : RabbitMQ, Kafka pour la communication asynchrone
4. **Circuit Breaker** : Resilience4j ou Hystrix
5. **Logging Centralisé** : ELK Stack
6. **Monitoring** : Prometheus + Grafana
7. **Containers** : Docker pour chaque service
8. **Orchestration** : Kubernetes pour le déploiement

---

**Architecture Version :** 1.0  
**Dernière mise à jour :** 2026-06-16
