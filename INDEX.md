# Index de Documentation - Taller Mecánico

## 📚 Tous les Documents Disponibles

### 🎯 Pour Commencer
1. **[README.md](./README.md)** - Vue d'ensemble du projet et démarrage rapide
   - Architecture overview
   - Démarrage rapide (5 min)
   - Endpoints principaux

### 🏗️ Architecture et Conception
2. **[ARCHITECTURE.md](./ARCHITECTURE.md)** - Architecture microservices détaillée
   - Diagramme d'architecture
   - Descriptions de chaque service
   - Patterns utilisés
   - Flux de communication
   - Evolution potentielle

### 🚀 Installation et Déploiement
3. **[INSTALLATION.md](./INSTALLATION.md)** - Guide complet d'installation
   - Configuration système requise
   - Installation des outils (Java, MySQL, Maven)
   - Configuration de la base de données
   - Cloner et compiler le projet
   - Démarrage des services
   - Vérification de l'installation
   - Dépannage

### 📖 Documentation API
4. **[API.md](./API.md)** - Documentation complète des endpoints
   - Format global de réponse
   - **ClienteMS (Port 8080)** - Gestion des clients
   - **VehiculoMS (Port 8081)** - Gestion des véhicules
   - **EmpleadoMS (Port 8082)** - Gestion des employés
   - **OrdenTrabajoMS (Port 8083)** - Gestion des ordres (avec POST /detalle/{id})
   - **DiagnosticoMS (Port 8084)** - Gestion des diagnostics
   - **RepuestoMS (Port 8085)** - Gestion des pièces
   - **ReparacionMS (Port 8086)** - Gestion des réparations
   - **PagosMS (Port 8087)** - Gestion des paiements
   - Codes HTTP et erreurs
   - Exemples cURL et Postman

### ⚙️ Configuration
5. **[CONFIGURATION.md](./CONFIGURATION.md)** - Configuration détaillée des services
   - Configuration de base
   - Configuration par service
   - Profils Spring Boot (dev, prod)
   - Variables d'environnement
   - Pool de connexions
   - Logging
   - CORS et Sécurité
   - Endpoints Actuator
   - Configuration des clients inter-services

### 🗄️ Base de Données
6. **[DATABASE.md](./DATABASE.md)** - Schémas et gestion de la base de données
   - Aperçu des bases par service
   - Schémas SQL détaillés pour chaque table
   - Scripts de création de bases
   - Données initiales de test
   - Vérification et maintenance
   - Optimisation des performances
   - Sécurité et sauvegardes
   - Migration de données
   - Dépannage

---

## 🎓 Guide de Lecture Recommandé

### Pour un Nouveau Développeur
```
1. README.md (5 min)
   ↓
2. ARCHITECTURE.md (15 min)
   ↓
3. INSTALLATION.md (20 min) - Effectuer l'installation
   ↓
4. API.md (30 min) - Lire les endpoints du service
   ↓
5. CONFIGURATION.md (20 min) - Configuration spécifique
```
**Temps total : ~1h30**

### Pour Un DevOps/SysAdmin
```
1. README.md - Vue d'ensemble
2. INSTALLATION.md - Installation détaillée
3. CONFIGURATION.md - Configuration des services
4. DATABASE.md - Configuration BD et sauvegardes
```

### Pour Un QA/Testeur
```
1. README.md
2. API.md - Endpoints et formats
3. Tester avec Postman
```

---

## 🔍 Recherche Rapide

### Par Sujet
- **Démarrer les services** → [INSTALLATION.md - Démarrage](./INSTALLATION.md#-démarrage-des-services)
- **Appels API** → [API.md](./API.md)
- **Configurer les ports** → [CONFIGURATION.md](./CONFIGURATION.md)
- **Schéma BD** → [DATABASE.md - Schémas](./DATABASE.md#-schémas-de-données)
- **Dépannage** → [INSTALLATION.md - Dépannage](./INSTALLATION.md#-dépannage-courant)
- **Sauvegardes** → [DATABASE.md - Sauvegardes](./DATABASE.md#-sécurité-de-la-base-de-données)

### Par Service
| Service | Documentation | Port |
|---------|---------------|------|
| ClienteMS | [API.md](./API.md#-clientems-port-8080) | 8080 |
| VehiculoMS | [API.md](./API.md#-vehiculoms-port-8081) | 8081 |
| EmpleadoMS | [API.md](./API.md#-empleadoms-port-8082) | 8082 |
| OrdenTrabajoMS | [API.md](./API.md#-ordentrabajoMS-port-8083) | 8083 |
| DiagnosticoMS | [API.md](./API.md#-diagnosticoms-port-8084) | 8084 |
| RepuestoMS | [API.md](./API.md#-repuestoms-port-8085) | 8085 |
| ReparacionMS | [API.md](./API.md#-reparacionms-port-8086) | 8086 |
| PagosMS | [API.md](./API.md#-pagosms-port-8087) | 8087 |

---

## 🛠️ Outils et Ressources

### Installation
- [Java](https://www.oracle.com/java/technologies/downloads/)
- [MySQL](https://dev.mysql.com/downloads/mysql/)
- [Maven](https://maven.apache.org/download.cgi)
- [Git](https://git-scm.com/)

### Développement
- [Spring Boot Documentation](https://spring.io/projects/spring-boot)
- [Spring Data JPA](https://spring.io/projects/spring-data-jpa)
- [MySQL Documentation](https://dev.mysql.com/doc/)

### Testing
- [Postman](https://www.postman.com/downloads/)
- [cURL](https://curl.se/)
- [Insomnia](https://insomnia.rest/)

---

## 📊 Informations Clés

### Architecture
- **Type** : Microservices
- **Framework** : Spring Boot 4.0.6
- **Langage** : Java 25.0.3
- **Base de Données** : MySQL 8.0+
- **Build** : Maven

### Ports
```
8080 = ClienteMS
8081 = VehiculoMS
8082 = EmpleadoMS
8083 = OrdenTrabajoMS
8084 = DiagnosticoMS
8085 = RepuestoMS
8086 = ReparacionMS
8087 = PagosMS
```

### Bases de Données
```
clientems_db
vehiculoms_db
empleadoms_db
ordentrabajos_db
diagnosticoms_db
repuestoms_db
reparacionms_db
pagoms_db
```

---

## 📝 Modification Récente

**Date** : 2026-06-16  
**Changement** : Endpoint OrdenTrabajoMS `/detalle/{id}` changé de GET à POST
- **Avant** : `GET /api/v1/ordenes-trabajo/detalle/{id}`
- **Après** : `POST /api/v1/ordenes-trabajo/detalle/{id}` (accepte un body JSON)
- **Raison** : Permettre l'envoi de paramètres pour filtrer les détails

Voir [API.md](./API.md#obtenir-les-détails-dune-ordre-nouveau---post) pour les détails.

---

## ✅ Checklist de Démarrage

- [ ] Lire README.md
- [ ] Installer Java, MySQL, Maven
- [ ] Créer les bases de données (voir INSTALLATION.md)
- [ ] Configurer application.properties pour chaque service
- [ ] Compiler tous les services : `mvn clean install`
- [ ] Démarrer tous les services
- [ ] Vérifier les endpoints avec Postman/cURL
- [ ] Lire l'API.md complète

---

## 🆘 Besoin d'Aide?

1. **Erreur de démarrage** → [INSTALLATION.md - Dépannage](./INSTALLATION.md#-dépannage-courant)
2. **Problème API** → [API.md - Codes d'Erreur](./API.md#-codes-derreur-spécifiques)
3. **Base de Données** → [DATABASE.md - Problèmes Courants](./DATABASE.md#-problèmes-courants-et-solutions)
4. **Configuration** → [CONFIGURATION.md](./CONFIGURATION.md)

---

## 📞 Contact et Support

Pour toute question :
1. Consulter la documentation appropriée
2. Vérifier les logs des services
3. Tester avec Postman/cURL
4. Consulter les traces d'erreur

---

## 📄 Métadonnées de Documentation

| Métadonnée | Valeur |
|-----------|--------|
| Version | 1.0 |
| Date de création | 2026-06-16 |
| Dernière mise à jour | 2026-06-16 |
| État | Complet |
| Nombre de documents | 7 |
| Nombre de services | 8 |
| Nombre de ports | 8 |

---

**Fin de l'Index**  
*Pour naviguer, utilisez les liens ci-dessus ou consultez le README.md principal.*
