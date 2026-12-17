CREATE INDEX pokemon_id IF NOT EXISTS FOR (p:Pokemon) ON (p.id);
CREATE INDEX attaque_id IF NOT EXISTS FOR (a:Attaque) ON (a.id);

CALL apoc.load.json('file:///types.json') YIELD value
UNWIND value.efficacite AS e
MERGE (a:Type {nom: e.attaquant})
MERGE (d:Type {nom: e.defenseur})
MERGE (a)-[r:EFFICACITE]->(d) SET r.multiplicateur = e.multiplicateur;

CALL apoc.load.json('file:///pokemon.json') YIELD value AS p
MERGE (n:Pokemon {id: p.id})
SET n.nom = p.nom, n.forme_principale = p.forme_principale
WITH n, p UNWIND p.types AS t
MATCH (ty:Type {nom: t})
MERGE (n)-[:A_TYPE]->(ty);

CALL apoc.load.json('file:///pokemon.json') YIELD value AS p
WITH p WHERE p.forme_principale AND p.evolution.evolue_de IS NOT NULL
MATCH (de:Pokemon {nom: p.evolution.evolue_de}), (vers:Pokemon {id: p.id})
MERGE (de)-[:EVOLUE_EN]->(vers);


CALL apoc.load.json('file:///pokemon.json') YIELD value AS p
MATCH (n:Pokemon {id: p.id})
SET n += p.stats, n.total_stats = p.total_stats;

CALL apoc.load.json('file:///attaques.json') YIELD value AS a
MERGE (n:Attaque {id: a.id})
SET n.nom = a.nom, n.puissance = a.puissance, n.categorie = a.categorie
WITH n, a MATCH (t:Type {nom: a.type})
MERGE (n)-[:DE_TYPE]->(t);

CALL apoc.load.json('file:///pokemon.json') YIELD value AS p
MATCH (n:Pokemon {id: p.id})
UNWIND p.attaques AS a
MATCH (at:Attaque {id: a.id})
MERGE (n)-[r:APPREND {methode: a.methode}]->(at)
SET r.niveau = a.niveau;
