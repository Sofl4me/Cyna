const express = require('express');
const cors = require('cors');
const { Pool } = require('pg');
const authRoutes = require('./routes/auth');  // Importer le fichier auth.js

const app = express();
const port = 3000;

app.use(express.json());
app.use(cors());
app.use('/api', authRoutes);

app.listen(PORT, () => {
  console.log(`Backend server running on port ${PORT}`);
});

// Connexion PostgreSQL
const pool = new Pool({
  user: 'postgres',  // Remplace par ton utilisateur PostgreSQL
  host: 'db',        // Doit correspondre au nom du service dans Docker Compose
  database: 'cyna',  // Remplace par ton nom de BDD
  password: 'postgres',  // Remplace par ton mot de passe PostgreSQL
  port: 5432,
});

app.use('/auth', authRoutes);  // Les routes /auth/register et /auth/login fonctionnent ici
app.use('/api', authRoutes); // Ajouter cette ligne pour inclure les nouvelles routes

app.listen(port, () => {
  console.log(`Backend running on port ${port}`);
});
