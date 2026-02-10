const pool = require('./src/db/pool');

async function migrate() {
    try {
        console.log("Adding 'color' column to actividad_evaluable...");
        await pool.query("ALTER TABLE actividad_evaluable ADD COLUMN color VARCHAR(7) DEFAULT '#e3f2fd'");
        console.log("Migration successful!");
        process.exit(0);
    } catch (e) {
        if (e.code === 'ER_DUP_FIELDNAME') {
             console.log("Column 'color' already exists.");
        } else {
             console.error(e);
        }
        process.exit(0);
    }
}

migrate();
