const express = require('express');
const bcrypt = require('bcrypt');
const { Pool } = require('../db');

const router = express.Router();
const pool = new Pool({
  user: 'postgres',
  host: 'db',
  database: 'cyna',
  password: 'postgres',
  port: 5432,
});

// Route d'inscription
router.post('/register', async (req, res) => {
  const { email, password } = req.body;
  if (!email || !password) {
    return res.status(400).json({ error: 'Missing fields' });
  }
  const hashedPassword = await bcrypt.hash(password, 10);
  try {
    await pool.query('INSERT INTO users (email, password) VALUES ($1, $2)', [email, hashedPassword]);
    res.status(201).json({ message: 'User registered' });
  } catch (err) {
    res.status(500).json({ error: err.message });
  }
});

// Route de connexion
router.post('/login', async (req, res) => {
  const { email, password } = req.body;
  try {
    const result = await pool.query('SELECT * FROM users WHERE email = $1', [email]);
    if (result.rows.length > 0 && await bcrypt.compare(password, result.rows[0].password)) {
      res.json({ message: 'Login successful', user: result.rows[0] });
    } else {
      res.status(401).json({ error: 'Invalid credentials' });
    }
  } catch (err) {
    res.status(500).json({ error: err.message });
  }
});

// Route pour récupérer les logs
router.get('/logs', async (req, res) => {
  try {
    // Simuler la récupération des logs depuis une source
    const logs = ["Log 1", "Log 2", "Log 3"];
    res.json(logs);
  } catch (err) {
    res.status(500).json({ error: err.message });
  }
});

// Route pour déclencher un déploiement
router.post('/deploy', async (req, res) => {
  try {
    // Simuler le déclenchement d'un déploiement
    // Ici, vous pouvez appeler un script ou un service pour effectuer le déploiement
    res.json({ message: 'Deployment triggered' });
  } catch (err) {
    res.status(500).json({ error: err.message });
  }
});

module.exports = router;

