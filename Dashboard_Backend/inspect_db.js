const fs = require('fs');
const pool = require('./src/db/pool');

async function inspect() {
    try {
        const output = {};
        
        console.log('--- TABLE STRUCTURE ---');
        const [columns] = await pool.query('DESCRIBE actividad_evaluable');
        output.structure = columns;

        console.log('--- RECENT ACTIVITIES ---');
        const [rows] = await pool.query('SELECT id_actividad, titulo, aula, fecha_inicio, fecha_fin FROM actividad_evaluable ORDER BY id_actividad DESC LIMIT 10');
        output.rows = rows;
        
        const [menciones] = await pool.query('SELECT * FROM actividad_mencion ORDER BY id_actividad DESC LIMIT 10');
        output.menciones = menciones;

        fs.writeFileSync('db_dump.json', JSON.stringify(output, null, 2));
        console.log('Dump saved to db_dump.json');
        
        process.exit(0);
    } catch (e) {
        console.error(e);
        process.exit(1);
    }
}

inspect();
