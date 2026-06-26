# Documentation API - Taller Mecánico

## Vue d'Ensemble

Toutes les APIs utilisent le format **REST** avec les réponses en **JSON**.

### Format Global de Réponse

**Succès (200 OK):**
```json
{
  "id": 1,
  "name": "Valeur",
  "status": "active"
}
```

**Erreur (4xx/5xx):**
```json
{
  "timestamp": "2026-06-16T20:08:52.592Z",
  "status": 400,
  "error": "Bad Request",
  "message": "Description de l'erreur"
}
```

## 📋 ClienteMS (Port 8080)

### Lister tous les clients
```http
GET /api/v1/clientes
```
**Réponse (200):**
```json
[
  {
    "id": 1,
    "nombre": "Juan García",
    "apellido": "Pérez",
    "email": "juan@example.com",
    "telefono": "+56912345678",
    "rut": "12.345.678-9"
  }
]
```

### Créer un client
```http
POST /api/v1/clientes
Content-Type: application/json

{
  "nombre": "Juan",
  "apellido": "García",
  "email": "juan@example.com",
  "telefono": "+56912345678",
  "rut": "12.345.678-9"
}
```
**Réponse (201):** Retourne le client créé avec un `id`

### Obtenir un client par ID
```http
GET /api/v1/clientes/{id}
```

### Modifier un client
```http
PUT /api/v1/clientes/{id}
Content-Type: application/json

{
  "nombre": "Juan Modificado",
  "apellido": "García"
}
```

### Supprimer un client
```http
DELETE /api/v1/clientes/{id}
```
**Réponse (204):** No Content

---

## 🚗 VehiculoMS (Port 8081)

### Lister tous les véhicules
```http
GET /api/v1/vehiculos
```
**Réponse (200):**
```json
[
  {
    "id": 1,
    "marca": "Toyota",
    "modelo": "Corolla",
    "anio": 2022,
    "patente": "ABCD-1234",
    "color": "Blanco",
    "clienteId": 1
  }
]
```

### Créer un véhicule
```http
POST /api/v1/vehiculos
Content-Type: application/json

{
  "marca": "Toyota",
  "modelo": "Corolla",
  "anio": 2022,
  "patente": "ABCD-1234",
  "color": "Blanco",
  "clienteId": 1
}
```

### Obtenir un véhicule
```http
GET /api/v1/vehiculos/{id}
```

### Modifier un véhicule
```http
PUT /api/v1/vehiculos/{id}
Content-Type: application/json

{
  "color": "Negro"
}
```

### Supprimer un véhicule
```http
DELETE /api/v1/vehiculos/{id}
```

---

## 👤 EmpleadoMS (Port 8082)

### Lister tous les employés
```http
GET /api/v1/empleados
```
**Réponse (200):**
```json
[
  {
    "id": 1,
    "nombre": "Carlos",
    "apellido": "López",
    "rut": "98.765.432-1",
    "especialidad": "Mecanica General",
    "telefono": "+56987654321",
    "email": "carlos@taller.com"
  }
]
```

### Créer un employé
```http
POST /api/v1/empleados
Content-Type: application/json

{
  "nombre": "Carlos",
  "apellido": "López",
  "rut": "98.765.432-1",
  "especialidad": "Mecanica General",
  "telefono": "+56987654321",
  "email": "carlos@taller.com"
}
```

### Obtenir un employé
```http
GET /api/v1/empleados/{id}
```

### Modifier un employé
```http
PUT /api/v1/empleados/{id}
Content-Type: application/json

{
  "especialidad": "Electrica"
}
```

### Supprimer un employé
```http
DELETE /api/v1/empleados/{id}
```

---

## 📋 OrdenTrabajoMS (Port 8083)

### Lister toutes les ordres de travail
```http
GET /api/v1/ordenes-trabajo
```
**Réponse (200):**
```json
[
  {
    "id": 1,
    "descripcion": "Mantención",
    "fechaCreacion": "2026-06-16",
    "clienteId": 1,
    "empleadoId": 1,
    "vehiculoId": 1
  }
]
```

### Créer une ordre de travail
```http
POST /api/v1/ordenes-trabajo
Content-Type: application/json

{
  "descripcion": "Cambio de aceite y filtros",
  "fechaCreacion": "2026-06-16",
  "clienteId": 1,
  "empleadoId": 1,
  "vehiculoId": 1
}
```

### Obtenir une ordre de travail
```http
GET /api/v1/ordenes-trabajo/{id}
```

### Obtenir les détails d'une ordre (NOUVEAU - POST)
```http
POST /api/v1/ordenes-trabajo/detalle/{id}
Content-Type: application/json

{
  "incluirReparaciones": true,
  "incluirRepuestos": true
}
```
**Note:** Cet endpoint a été récemment changé de GET à POST pour permettre l'envoi de données.

**Réponse (200):**
```json
{
  "id": 1,
  "descripcion": "Mantención",
  "cliente": {
    "id": 1,
    "nombre": "Juan García"
  },
  "vehiculo": {
    "id": 1,
    "marca": "Toyota"
  },
  "empleado": {
    "id": 1,
    "nombre": "Carlos López"
  },
  "reparaciones": [...],
  "repuestos": [...]
}
```

### Obtenir ordres par client
```http
GET /api/v1/ordenes-trabajo/cliente/{clienteId}
```

### Modifier une ordre
```http
PUT /api/v1/ordenes-trabajo/{id}
Content-Type: application/json

{
  "descripcion": "Descripción modificada"
}
```

### Supprimer une ordre
```http
DELETE /api/v1/ordenes-trabajo/{id}
```

---

## 🔍 DiagnosticoMS (Port 8084)

### Lister tous les diagnostics
```http
GET /api/v1/diagnosticos
```
**Réponse (200):**
```json
[
  {
    "id": 1,
    "descripcion": "Motor con ruido extraño",
    "fecha": "2026-06-16",
    "ordenId": 1
  }
]
```

### Créer un diagnostic
```http
POST /api/v1/diagnosticos
Content-Type: application/json

{
  "descripcion": "Motor con ruido extraño",
  "fecha": "2026-06-16",
  "ordenId": 1
}
```

### Obtenir un diagnostic
```http
GET /api/v1/diagnosticos/{id}
```

### Modifier un diagnostic
```http
PUT /api/v1/diagnosticos/{id}
```

### Supprimer un diagnostic
```http
DELETE /api/v1/diagnosticos/{id}
```

---

## 🔧 RepuestoMS (Port 8085)

### Lister tous les repuestos
```http
GET /api/v1/repuestos
```
**Réponse (200):**
```json
[
  {
    "id": 1,
    "nombre": "Filtro de Aire",
    "codigo": "FA-001",
    "precio": 15000,
    "stock": 50,
    "proveedor": "ProveedorX"
  }
]
```

### Créer un repuesto
```http
POST /api/v1/repuestos
Content-Type: application/json

{
  "nombre": "Filtro de Aire",
  "codigo": "FA-001",
  "precio": 15000,
  "stock": 50,
  "proveedor": "ProveedorX"
}
```

### Obtenir un repuesto
```http
GET /api/v1/repuestos/{id}
```

### Modifier un repuesto
```http
PUT /api/v1/repuestos/{id}
```

### Supprimer un repuesto
```http
DELETE /api/v1/repuestos/{id}
```

---

## 🔨 ReparacionMS (Port 8086)

### Lister toutes les réparations
```http
GET /api/v1/reparaciones
```
**Réponse (200):**
```json
[
  {
    "id": 1,
    "descripcion": "Cambio de correa",
    "costoManoDeObra": 50000,
    "ordenId": 1
  }
]
```

### Créer une réparation
```http
POST /api/v1/reparaciones
Content-Type: application/json

{
  "descripcion": "Cambio de correa",
  "costoManoDeObra": 50000,
  "ordenId": 1
}
```

### Obtenir une réparation
```http
GET /api/v1/reparaciones/{id}
```

### Modifier une réparation
```http
PUT /api/v1/reparaciones/{id}
```

### Supprimer une réparation
```http
DELETE /api/v1/reparaciones/{id}
```

---

## 💳 PagosMS (Port 8087)

### Lister tous les paiements
```http
GET /api/v1/pagos
```
**Réponse (200):**
```json
[
  {
    "id": 1,
    "monto": 125000,
    "fecha": "2026-06-16",
    "metodoPago": "Tarjeta Crédito",
    "ordenId": 1
  }
]
```

### Créer un paiement
```http
POST /api/v1/pagos
Content-Type: application/json

{
  "monto": 125000,
  "fecha": "2026-06-16",
  "metodoPago": "Tarjeta Crédito",
  "ordenId": 1
}
```

### Obtenir un paiement
```http
GET /api/v1/pagos/{id}
```

### Modifier un paiement
```http
PUT /api/v1/pagos/{id}
```

### Supprimer un paiement
```http
DELETE /api/v1/pagos/{id}
```

---

## 🔐 Codes de Réponse HTTP

| Code | Signification | Description |
|------|---------------|-------------|
| **200** | OK | Requête réussie, données retournées |
| **201** | Created | Ressource créée avec succès |
| **204** | No Content | Requête réussie, pas de contenu à retourner |
| **400** | Bad Request | Données invalides ou manquantes |
| **404** | Not Found | Ressource non trouvée |
| **405** | Method Not Allowed | Méthode HTTP non acceptée |
| **500** | Internal Server Error | Erreur serveur |
| **503** | Service Unavailable | Service indisponible |

## 📧 Codes d'Erreur Spécifiques

| Code | Message | Solution |
|------|---------|----------|
| **ERR-001** | Cliente no encontrado | Vérifier l'ID du client |
| **ERR-002** | Datos incompletos | Remplir tous les champs obligatoires |
| **ERR-003** | Conexión a BD fallida | Redémarrer le service MySQL |
| **ERR-404** | Recurso no encontrado | Vérifier l'ID de la ressource |

## 🧪 Exemples d'Utilisation avec cURL

### Créer un client
```bash
curl -X POST http://localhost:8080/api/v1/clientes \
  -H "Content-Type: application/json" \
  -d '{
    "nombre": "Juan",
    "apellido": "García",
    "email": "juan@example.com",
    "telefono": "+56912345678",
    "rut": "12.345.678-9"
  }'
```

### Obtenir tous les clients
```bash
curl http://localhost:8080/api/v1/clientes
```

### Obtenir un client spécifique
```bash
curl http://localhost:8080/api/v1/clientes/1
```

### Modifier un client
```bash
curl -X PUT http://localhost:8080/api/v1/clientes/1 \
  -H "Content-Type: application/json" \
  -d '{
    "nombre": "Juan Modificado"
  }'
```

### Supprimer un client
```bash
curl -X DELETE http://localhost:8080/api/v1/clientes/1
```

## 🧪 Utilisation de Postman

1. **Importer la collection** : Déposer le fichier `.postman_collection.json`
2. **Configurer les variables** :
   - `base_url` = `http://localhost`
   - `port_cliente` = `8080`
   - etc.
3. **Exécuter les tests** : Sélectionner une requête et cliquer "Send"
4. **Voir les résultats** : Les réponses s'affichent en bas

---

## ⚡ Performance et Limitations

- **Timeout** : 30 secondes par défaut
- **Taille max de requête** : 10MB
- **Rate limiting** : Non implémenté (à considérer)
- **Pagination** : À implémenter pour les grandes listes

---

**Version API :** 1.0  
**Dernière mise à jour :** 2026-06-16  
**Status :** Production
