const { Pool } = require('pg');

const pool = new Pool({
  user: 'postgres',
  host: 'db', // service docker-compose
  database: 'cyna',
  password: 'postgres',
  port: 5432,
});

module.exports = pool;
