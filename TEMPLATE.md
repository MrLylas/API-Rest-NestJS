# 🚀 Template NestJS API - Guide de Réutilisation

Ce projet sert de template de base pour créer rapidement des APIs REST sécurisées avec NestJS.

## 📦 Ce que contient ce template

### ✅ Fonctionnalités incluses

- **Authentification JWT** complète (register/login/profile)
- **Validation des données** avec class-validator
- **Documentation Swagger** automatique
- **Base de données** PostgreSQL avec Prisma ORM
- **Tests** unitaires et e2e configurés
- **Sécurité** : bcrypt, Helmet, CORS
- **Configuration Docker** pour PostgreSQL
- **Scripts d'automatisation** pour le setup

### 🏗️ Architecture modulaire

```
src/
├── auth/                 # Module d'authentification (JWT)
├── users/               # Module utilisateurs
├── prisma/              # Service Prisma ORM
├── app.module.ts        # Module racine
└── main.ts             # Point d'entrée
```

## 🔄 Comment utiliser ce template

### 1. Cloner et renommer

```bash
# Cloner le template
git clone <ce-repository> mon-nouveau-projet
cd mon-nouveau-projet

# Supprimer l'historique git existant
rm -rf .git
git init
```

### 2. Personnaliser le projet

#### A. Modifier package.json

```json
{
  "name": "mon-nouveau-projet-api",
  "description": "Description de votre nouveau projet",
  "author": "Votre Nom",
  "version": "1.0.0"
}
```

#### B. Adapter les variables d'environnement

```bash
cp .env.example .env
```

Modifiez `.env` :

```env
# Database - Changez le nom de la DB
DATABASE_URL="postgresql://user:password@localhost:5432/mon_nouveau_projet?schema=public"

# JWT - Générez un nouveau secret
JWT_SECRET="votre-nouveau-secret-jwt-super-securise-32-caracteres-minimum"
JWT_EXPIRES_IN="7d"

# Application
PORT=3000
NODE_ENV="development"
```

#### C. Adapter docker-compose.yml

```yaml
services:
  postgres:
    environment:
      POSTGRES_DB: mon_nouveau_projet
      POSTGRES_USER: mon_user
      POSTGRES_PASSWORD: mon_password
```

#### D. Mettre à jour la documentation

- Modifier `README.md` avec le nom et description de votre projet
- Adapter `QUICKSTART.md` si nécessaire
- Supprimer ce fichier `TEMPLATE.md` une fois terminé

### 3. Installation et démarrage

```bash
npm install
npm run setup
npm run start:dev
```

## 🛠️ Personnalisations courantes

### Ajouter de nouveaux modules

```bash
# Générer un nouveau module
nest g module nom-module
nest g controller nom-module
nest g service nom-module
```

### Modifier le modèle User

Éditez `prisma/schema.prisma` et ajoutez vos champs :

```prisma
model User {
  id        String   @id @default(cuid())
  email     String   @unique
  name      String
  password  String
  // Ajoutez vos nouveaux champs ici
  role      String   @default("user")
  avatar    String?
  phone     String?
  createdAt DateTime @default(now())
  updatedAt DateTime @updatedAt

  @@map("users")
}
```

Puis appliquez les changements :

```bash
npm run db:migrate
```

### Ajouter de nouveaux modèles

```prisma
model Post {
  id        String   @id @default(cuid())
  title     String
  content   String
  authorId  String
  author    User     @relation(fields: [authorId], references: [id])
  createdAt DateTime @default(now())
  updatedAt DateTime @updatedAt

  @@map("posts")
}
```

### Configurer les relations

```prisma
model User {
  // ... autres champs
  posts     Post[]
}
```

## 🔒 Sécurité - Points importants

### ⚠️ À faire absolument

1. **Changer JWT_SECRET** - Générez un secret unique de 32+ caractères
2. **Modifier les credentials DB** dans docker-compose.yml
3. **Configurer CORS** selon vos besoins dans main.ts
4. **Valider tous les inputs** avec class-validator
5. **Tester l'authentification** avant le déploiement

### 🛡️ Bonnes pratiques incluses

- Mots de passe hashés avec bcrypt (cost: 10)
- Headers de sécurité avec Helmet
- Validation stricte des DTOs
- Guards JWT pour protéger les routes
- Variables d'environnement pour les secrets

## 📝 Checklist de personnalisation

- [ ] Cloner et supprimer .git
- [ ] Modifier package.json (name, description, author)
- [ ] Adapter .env (DATABASE_URL, JWT_SECRET)
- [ ] Modifier docker-compose.yml (DB credentials)
- [ ] Mettre à jour README.md
- [ ] Adapter le schéma Prisma si nécessaire
- [ ] Tester l'installation avec `npm run setup`
- [ ] Vérifier l'authentification
- [ ] Supprimer TEMPLATE.md
- [ ] Initialiser nouveau repository git

## 🚀 Déploiement

Ce template est prêt pour le déploiement sur :

- **Heroku** (avec Heroku Postgres)
- **Railway** (avec PostgreSQL addon)
- **Vercel** (avec Neon/Supabase)
- **VPS** (avec Docker)

## 📚 Ressources utiles

- [Documentation NestJS](https://docs.nestjs.com/)
- [Documentation Prisma](https://www.prisma.io/docs/)
- [JWT Best Practices](https://auth0.com/blog/a-look-at-the-latest-draft-for-jwt-bcp/)
- [NestJS Security](https://docs.nestjs.com/security/authentication)

---

**Template créé avec ❤️ pour accélérer le développement d'APIs NestJS sécurisées**
