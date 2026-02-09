const fs = require('fs');
const pool = require('./src/db/pool');

async function inspect() {
    try {
        const [rows] = await pool.query('SHOW CREATE TABLE actividad_evaluable');
        console.log(JSON.stringify(rows, null, 2));
        fs.writeFileSync('create_table.json', JSON.stringify(rows, null, 2));
        process.exit(0);
    } catch (e) {
        console.error(e);
        process.exit(1);
    }
}

inspect();
