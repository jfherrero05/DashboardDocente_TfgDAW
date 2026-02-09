const fs = require('fs');
const pool = require('./src/db/pool');

async function inspect() {
    try {
        const [rows] = await pool.query('SELECT * FROM aulas');
        console.log(JSON.stringify(rows, null, 2));
        fs.writeFileSync('aulas_dump.json', JSON.stringify(rows, null, 2));
        process.exit(0);
    } catch (e) {
        console.error(e);
        process.exit(1);
    }
}

inspect();
