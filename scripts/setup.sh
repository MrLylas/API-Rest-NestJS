#!/bin/bash

echo "🚀 Configuration de DBunkr API..."

# Vérifier si Docker est installé
if ! command -v docker &> /dev/null; then
    echo "❌ Docker n'est pas installé. Veuillez l'installer d'abord."
    exit 1
fi

# Vérifier si docker-compose est installé
if ! command -v docker-compose &> /dev/null; then
    echo "❌ Docker Compose n'est pas installé. Veuillez l'installer d'abord."
    exit 1
fi

# Copier le fichier .env
if [ ! -f .env ]; then
    echo "📄 Création du fichier .env..."
    cp .env.example .env
    echo "✅ Fichier .env créé. Vous pouvez le modifier si nécessaire."
else
    echo "✅ Fichier .env existe déjà."
fi

# Démarrer PostgreSQL
echo "🐘 Démarrage de PostgreSQL avec Docker..."
docker-compose up -d

# Attendre que PostgreSQL soit prêt
echo "⏳ Attente que PostgreSQL soit prêt..."
sleep 5

# Générer le client Prisma
echo "🔧 Génération du client Prisma..."
npx prisma generate

# Créer et appliquer les migrations
echo "📊 Application des migrations de base de données..."
npx prisma migrate dev --name init

echo "✅ Configuration terminée !"
echo ""
echo "🎉 Vous pouvez maintenant démarrer l'API avec :"
echo "   npm run start:dev"
echo ""
echo "📚 Documentation Swagger disponible sur :"
echo "   http://localhost:3000/api/docs"
