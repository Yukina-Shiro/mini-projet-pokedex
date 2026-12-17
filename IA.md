# Usage de l'IA

## Outils et modèles
| Outil | Modèle exact et version | Utilisé par | Période |
| :--- | :--- | :--- | :--- |
| Claude Code | [À compléter via /model] | [Membres du groupe] | Décembre 2026 |

## Périmètre confié à l'IA
- Fichiers et dossiers que l'IA a pu modifier : `app/backend/`, `app/frontend/`, `docker-compose.yml`, `docker/`
- Ce qui a été écrit sans IA : tout le dossier `db/`, `donnees/`, `docs/api.md`, `AGENTS.md`, `CLAUDE.md`, `.claude/settings.json`

## Méthode
- Ressources fournies à l'agent : `AGENTS.md`, `db/modele.md`, `docs/api.md` et maquettes des écrans
- Découpage des tâches : une fonctionnalité et une session neuve (`/clear`) par tâche, validation systématique d'un plan avant écriture de code
- Vérifications : exécution des tests automatisés et relecture manuelle des `git diff` avant chaque commit `[IA]`

## Journal des sessions
| Date | Qui | Objectif | Consigne principale | Résultat | Corrigé ou rejeté | Commits |
| :--- | :--- | :--- | :--- | :--- | :--- | :--- |
| 17/12/2026 | Esteban | Conteneuriser les bases | « Écris le docker-compose et les scripts d'initialisation pour lancer MongoDB 8 et Neo4j 5 avec les données de `donnees/` importées au démarrage. Mot de passe dans `.env` » | `docker-compose.yml` (MongoDB, Neo4j + APOC, service `neo4j-init`), `docker/mongo-init/01-import.js`, `docker/neo4j-init.cypher` | Accepté, fichier validé par `docker compose config` | Aucun pour l'instant |

## Bilan critique
### Ce qui a bien marché

### Ce que l'agent a raté et pourquoi

### Ce que nous ferions autrement