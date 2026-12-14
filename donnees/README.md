# Jeu de données du sujet Pokémon

Ce dossier contient les données du sujet 1 du projet R5.10. Elles ont été construites le 12 décembre 2026 à partir des fichiers CSV publiés par le projet communautaire [PokeAPI](https://github.com/PokeAPI/pokeapi), dossier `data/v2/csv`. Les noms sont en français, avec le nom anglais en complément.

Les données ne sont chargées dans aucune base. Le choix du SGBD, la structure et le script d'import font partie de votre travail.

## Fichiers

| Fichier | Contenu | Taille |
| --- | --- | --- |
| `pokemon.json` | Un tableau JSON de 1 351 documents, un par Pokémon, formes alternatives comprises | 8,1 Mo |
| `attaques.json` | Un tableau JSON de 920 attaques | 0,2 Mo |
| `types.json` | Les 18 types et les 324 couples attaquant et défenseur avec leur multiplicateur | 28 Ko |

Les fichiers sont encodés en UTF-8. Les noms français utilisent l'apostrophe typographique (’), par exemple `Raichu d’Alola`.

## pokemon.json

Les 1 351 documents se répartissent en 1 025 espèces, une par numéro du Pokédex national, et 326 formes alternatives (formes régionales, Méga-évolutions, formes Gigamax, formes de combat).

| Champ | Type | Description |
| --- | --- | --- |
| `id` | entier | Identifiant unique. Il vaut le numéro national pour la forme principale et 10 001 ou plus pour une forme alternative |
| `numero` | entier | Numéro du Pokédex national, de 1 à 1 025, partagé par toutes les formes d'une espèce |
| `nom` | texte | Nom français, qui inclut la forme pour une forme alternative (`Raichu d’Alola`) |
| `nom_en` | texte | Nom anglais de l'espèce |
| `forme` | texte ou null | Libellé de la forme alternative (`Forme d’Alola`), null pour la forme principale |
| `forme_principale` | booléen | Vrai pour la forme principale de l'espèce |
| `generation` | entier | Génération d'apparition de l'espèce, de 1 à 9 |
| `categorie` | texte | Catégorie du Pokédex (`Pokémon Graine`) |
| `taille_m` | décimal | Taille en mètres |
| `poids_kg` | décimal | Poids en kilogrammes |
| `types` | liste de textes | Un ou deux types, dans l'ordre du jeu |
| `stats` | objet | Les six statistiques de base `pv`, `attaque`, `defense`, `att_spe`, `def_spe` et `vitesse` |
| `total_stats` | entier | Somme des six statistiques |
| `talents` | liste d'objets | Chaque talent avec son `nom` et `cache`, vrai pour le talent caché |
| `legendaire`, `fabuleux` | booléens | Statut de l'espèce |
| `evolution.chaine` | entier | Numéro de la chaîne d'évolution, commun à toute la famille |
| `evolution.evolue_de` | texte ou null | Espèce dont celle-ci évolue |
| `evolution.conditions` | liste d'objets | Conditions pour obtenir cette espèce par évolution (voir plus bas) |
| `evolution.evolue_en` | liste de textes | Espèces vers lesquelles celle-ci évolue |
| `attaques_jeu` | texte ou null | Jeu dont proviennent les attaques apprises |
| `attaques` | liste d'objets | Attaques apprises avec `id`, `nom`, `methode` et `niveau` |

### Conditions d'évolution

Chaque condition contient toujours un `declencheur` (`Montée de niveau`, `Utilisation d’un objet`, `Échange`...). Les autres clés n'apparaissent que lorsqu'elles s'appliquent.

| Clé | Signification |
| --- | --- |
| `niveau_min` | Niveau minimal |
| `objet` | Objet à utiliser (`Pierre Foudre`) |
| `objet_tenu` | Objet que le Pokémon doit tenir |
| `moment` | `jour`, `nuit`, `crépuscule` ou `pleine lune` |
| `bonheur_min` | Bonheur minimal |
| `attaque_connue`, `type_attaque_connue` | Attaque ou type d'attaque que le Pokémon doit connaître |
| `sexe` | `femelle` ou `mâle` |
| `echange_contre` | Espèce contre laquelle l'échange doit se faire |
| `avec_dans_equipe` | Espèce qui doit être présente dans l'équipe |

Une espèce peut avoir plusieurs conditions quand elle s'obtient de plusieurs façons. Certaines conditions rares (lieu précis, météo, nombre de pas) ne sont pas reprises.

### Attaques apprises

Les attaques viennent de Pokémon Écarlate et Violet pour 870 Pokémon. Pour les autres, elles viennent du jeu le plus récent où le Pokémon apparaît, indiqué dans `attaques_jeu`. 34 formes alternatives n'ont aucune attaque connue et ont une liste vide.

| `methode` | Signification | `niveau` |
| --- | --- | --- |
| `Montée de niveau` | Apprise en atteignant un niveau | Niveau d'apprentissage, 1 pour une attaque de départ |
| `Capsule` | Apprise par une CT | null |
| `Œuf` | Transmise à l'éclosion | null |
| `Enseigné` | Enseignée par un personnage | null |
| `Réapprentissage` | Disponible auprès du Maître des capacités | null |
| `Changement de Forme` | Liée à un changement de forme | null |

Une même attaque peut apparaître deux fois avec deux méthodes différentes.

## attaques.json

| Champ | Type | Description |
| --- | --- | --- |
| `id` | entier | Identifiant de l'attaque, repris dans `pokemon.json` |
| `nom`, `nom_en` | texte | Noms français et anglais |
| `type` | texte | Type de l'attaque |
| `categorie` | texte | `physique`, `spéciale` ou `statut` |
| `puissance` | entier ou null | Puissance, null pour les attaques de statut ou à puissance variable |
| `precision` | entier ou null | Précision en pourcentage, null pour une attaque qui ne rate jamais |
| `pp` | entier ou null | Points de pouvoir |
| `priorite` | entier | Priorité, de -7 à 5 |
| `generation` | entier | Génération d'apparition |

## types.json

Le fichier contient un objet avec deux clés. `types` liste les 18 types avec `id`, `nom` et `nom_en`. `efficacite` liste les 324 couples avec `attaquant`, `defenseur` et `multiplicateur`, qui vaut 0, 0.5, 1 ou 2.

Pour un défenseur à deux types, le multiplicateur final est le produit des deux multiplicateurs. Une attaque Sol contre un Pokémon Électrik et Vol vaut 2 × 0 = 0.

## Points d'attention

Les formes alternatives partagent le `numero`, le `nom_en`, la `generation`, la `categorie`, le statut légendaire et les informations d'évolution de leur espèce. Une Méga-évolution affiche donc les conditions d'évolution de l'espèce de base, ce qui n'a pas de sens en combat. Décidez tôt si vous gardez les formes dans les recherches et les classements.

Les données décrivent les statistiques de base, pas celles d'un Pokémon au niveau 100.

## Licence

Les données de PokeAPI sont publiées par la communauté PokeAPI. Les noms et marques Pokémon appartiennent à Nintendo, Game Freak et The Pokémon Company. Ce jeu de données est réservé à un usage pédagogique.

