# 🚀 Démarrage Rapide - DBunkr API

## Prérequis

- Node.js (v18 ou plus récent)
- Docker et Docker Compose
- npm ou yarn

## Installation en 3 étapes

### 1. Cloner et installer
```bash
git clone <repository-url>
cd dbunkr-api
npm install
```

### 2. Configuration automatique
```bash
npm run setup
```

### 3. Démarrer l'API
```bash
npm run start:dev
```

## ✅ Vérification

L'API devrait maintenant être accessible sur :
- **API** : http://localhost:3000
- **Documentation Swagger** : http://localhost:3000/api/docs

## 🧪 Test rapide

### Inscription d'un utilisateur
```bash
curl -X POST http://localhost:3000/auth/register \
  -H "Content-Type: application/json" \
  -d '{
    "email": "test@example.com",
    "password": "password123",
    "name": "Test User"
  }'
```

### Connexion
```bash
curl -X POST http://localhost:3000/auth/login \
  -H "Content-Type: application/json" \
  -d '{
    "email": "test@example.com",
    "password": "password123"
  }'
```

## 🔧 Commandes utiles

```bash
# Voir les logs de la base de données
docker-compose logs postgres

# Arrêter la base de données
docker-compose down

# Interface graphique de la base de données
npm run db:studio

# Lancer les tests
npm test
```

## 🆘 Dépannage

### Erreur de connexion à la base de données
```bash
# Vérifier que Docker est démarré
docker ps

# Redémarrer la base de données
docker-compose down
docker-compose up -d
```

### Port 3000 déjà utilisé
Modifiez le `PORT` dans votre fichier `.env`

### Problème de migration
```bash
npm run db:reset
npm run db:migrate
```

---

Pour plus d'informations, consultez le [README.md](./README.md) complet.
