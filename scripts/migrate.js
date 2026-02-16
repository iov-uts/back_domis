const fs = require('fs');
const path = require('path');
const dotenv = require('dotenv');
const pgPromise = require('pg-promise');

dotenv.config();

const pgp = pgPromise();
const db = pgp({
  host: process.env.DB_HOST,
  port: process.env.DB_PORT,
  database: process.env.DB_NAME,
  user: process.env.DB_USER,
  password: process.env.DB_PASSWORD,
});

const MIGRATIONS_DIR = path.join(process.cwd(), 'db', 'migrations');

async function runMigrations() {
  try {
    // tabla de control
    await db.none(`
      CREATE TABLE IF NOT EXISTS migrations (
        id SERIAL PRIMARY KEY,
        filename VARCHAR(255) UNIQUE NOT NULL,
        executed_at TIMESTAMP NOT NULL DEFAULT now()
      );
    `);

    const files = fs
      .readdirSync(MIGRATIONS_DIR)
      .filter(f => f.endsWith('.sql'))
      .sort();

    for (const file of files) {
      const exists = await db.oneOrNone(
        'SELECT 1 FROM migrations WHERE filename = $1',
        [file]
      );

      if (exists) {
        console.log(`✔ Ya ejecutada: ${file}`);
        continue;
      }

      console.log(`▶ Ejecutando: ${file}`);

      const sql = fs.readFileSync(
        path.join(MIGRATIONS_DIR, file),
        'utf8'
      );

      try {
        await db.tx(async t => {
          await t.none(sql);
          await t.none(
            'INSERT INTO migrations (filename) VALUES ($1)',
            [file]
          );
        });

        console.log(`✅ OK: ${file}`);
      } catch (err) {
        console.error(`❌ Error en ${file}`);
        console.error(err.message);
        process.exit(1);
      }
    }

    console.log('🎉 Migraciones completadas');
    pgp.end();
  } catch (err) {
    console.error('❌ Error general de migraciones');
    console.error(err);
    process.exit(1);
  }
}

runMigrations();
