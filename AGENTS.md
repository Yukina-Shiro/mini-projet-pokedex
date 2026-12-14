# AGENTS.md

## Projet
Application web qui sert de Pokédex avancé pour préparer des combats (recherche multi-critères, comparaison de statistiques, construction et analyse d'équipes) sur le jeu de données Pokémon (PokeAPI).

## Stack
Base principale : MongoDB 8, lancée par docker-compose
Base complémentaire : Neo4j 5 Community, lancée par docker-compose
Backend : [ex. Node.js / Express ou Python / FastAPI]
Frontend : [ex. React / TypeScript]

## Commandes
Lancer le projet avec docker compose up
Lancer les tests avec [ex. npm test ou pytest]

## Données
Le modèle est décrit dans db/modele.md
Les requêtes sont dans db/requetes/, une par fichier
Le backend les charge sans les modifier
Le contrat d'API est dans docs/api.md

## Interdictions
Ne jamais créer, modifier ou supprimer un fichier dans db/ ou donnees/
Ne jamais écrire de requête, signaler plutôt celle qui semble fausse
Ne jamais commiter de secret, utiliser un fichier .env ignoré par Git

## Conventions
Par défaut, filtrer sur forme_principale: true sauf option explicite de l'utilisateur
Chaque fonctionnalité est livrée avec un test
Chaque message de commit commence par [IA]