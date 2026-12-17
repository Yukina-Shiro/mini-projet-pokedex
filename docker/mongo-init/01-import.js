qurconst fs = require('fs');
const lire = (f) => JSON.parse(fs.readFileSync('/donnees/' + f, 'utf8'));
const base = db.getSiblingDB('pokedex');
const types = lire('types.json');

base.pokemon.insertMany(lire('pokemon.json'));
base.attaques.insertMany(lire('attaques.json'));
base.types.insertMany(types.types);
base.efficacite.insertMany(types.efficacite);
