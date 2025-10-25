# DBunkr API

Une API REST sécurisée construite avec NestJS, TypeScript, Prisma et JWT pour l'authentification.

## Description

DBunkr API est une API REST moderne et sécurisée qui fournit :
- ✅ Authentification JWT sécurisée
- ✅ Validation des données avec class-validator
- ✅ Documentation Swagger automatique
- ✅ Sécurité renforcée avec Helmet
- ✅ Tests unitaires et e2e complets
- ✅ Base de données PostgreSQL avec Prisma ORM

## 🚀 Installation et Configuration

### 1. Installation rapide (Recommandé)

```bash
git clone <repository-url>
cd dbunkr-api
npm install
npm run setup
```

Le script `setup` va automatiquement :
- Créer le fichier `.env` depuis `.env.example`
- Démarrer PostgreSQL avec Docker
- Générer le client Prisma
- Appliquer les migrations

### 2. Installation manuelle

#### Étape 1 : Cloner et installer

```bash
git clone <repository-url>
cd dbunkr-api
npm install
```

#### Étape 2 : Configuration de l'environnement

```bash
cp .env.example .env
```

Modifiez le fichier `.env` avec vos valeurs :

```env
# Database
DATABASE_URL="postgresql://dbunkr_user:dbunkr_password@localhost:5432/dbunkr?schema=public"

# JWT Configuration
JWT_SECRET="your-super-secure-jwt-secret-key-at-least-32-characters-long"
JWT_EXPIRES_IN="7d"

# Application
PORT=3000
NODE_ENV="development"
```

#### Étape 3 : Base de données

**Option A : Avec Docker (Recommandé)**

```bash
docker-compose up -d
npm run db:generate
npm run db:migrate
```

**Option B : PostgreSQL local**

Si vous avez PostgreSQL installé localement, modifiez le `DATABASE_URL` dans votre fichier `.env` avec vos propres paramètres de connexion.

## 🏃‍♂️ Démarrage

```bash
# Mode développement
npm run start:dev

# Mode production
npm run start:prod

# Mode debug
npm run start:debug
```

L'API sera accessible sur :
- **API** : http://localhost:3000
- **Documentation Swagger** : http://localhost:3000/api/docs

## 🧪 Tests

```bash
# Tests unitaires
npm run test

# Tests e2e
npm run test:e2e

# Couverture de code
npm run test:cov

# Tests en mode watch
npm run test:watch
```

## 📋 Scripts Disponibles

```bash
# Configuration
npm run setup              # Configuration automatique complète
npm run db:generate        # Générer le client Prisma
npm run db:migrate         # Appliquer les migrations
npm run db:studio          # Interface graphique Prisma
npm run db:reset           # Réinitialiser la base de données

# Développement
npm run start:dev          # Démarrer en mode développement
npm run start:debug        # Démarrer en mode debug
npm run build              # Compiler le projet
npm run start:prod         # Démarrer en mode production

# Tests et qualité
npm run test               # Tests unitaires
npm run test:e2e           # Tests end-to-end
npm run test:cov           # Couverture de code
npm run lint               # Vérifier le code
npm run format             # Formater le code
```

## 📚 API Endpoints

### Authentification

| Méthode | Endpoint | Description | Auth Required |
|---------|----------|-------------|---------------|
| POST | `/auth/register` | Inscription d'un nouvel utilisateur | ❌ |
| POST | `/auth/login` | Connexion utilisateur | ❌ |
| GET | `/auth/profile` | Profil utilisateur actuel | ✅ |

### Exemples d'utilisation

#### Inscription
```bash
curl -X POST http://localhost:3000/auth/register \
  -H "Content-Type: application/json" \
  -d '{
    "email": "user@example.com",
    "password": "password123",
    "name": "John Doe"
  }'
```

#### Connexion
```bash
curl -X POST http://localhost:3000/auth/login \
  -H "Content-Type: application/json" \
  -d '{
    "email": "user@example.com",
    "password": "password123"
  }'
```

#### Accès au profil
```bash
curl -X GET http://localhost:3000/auth/profile \
  -H "Authorization: Bearer YOUR_JWT_TOKEN"
```

## 🏗️ Architecture

```
src/
├── auth/                 # Module d'authentification
│   ├── dto/             # Data Transfer Objects
│   ├── auth.controller.ts
│   ├── auth.service.ts
│   ├── auth.module.ts
│   ├── jwt-auth.guard.ts
│   └── jwt.strategy.ts
├── users/               # Module utilisateurs
│   ├── entities/
│   ├── users.service.ts
│   └── users.module.ts
├── prisma/              # Configuration Prisma
│   └── prisma.service.ts
├── app.module.ts        # Module principal
└── main.ts             # Point d'entrée
```

## 🔒 Sécurité

L'API implémente plusieurs mesures de sécurité :

- **JWT Authentication** : Tokens sécurisés pour l'authentification
- **Password Hashing** : Mots de passe hashés avec bcrypt (cost factor: 10)
- **Input Validation** : Validation stricte avec class-validator
- **Helmet** : Headers de sécurité HTTP
- **CORS** : Configuration CORS appropriée
- **Rate Limiting** : Protection contre les attaques par déni de service

## 🛠️ Technologies Utilisées

- **NestJS** - Framework Node.js progressif
- **TypeScript** - Langage de programmation typé
- **Prisma** - ORM moderne pour TypeScript
- **PostgreSQL** - Base de données relationnelle
- **JWT** - JSON Web Tokens pour l'authentification
- **Swagger** - Documentation API automatique
- **Jest** - Framework de tests
- **bcrypt** - Hachage de mots de passe

## 📝 License

Ce projet est sous licence MIT.
