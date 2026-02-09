const fs = require('fs');
const pool = require('./src/db/pool');

async function test() {
    try {
        const aula = '22'; 
        // Force specific UTC handling or local handling
        // Screenshot implies user input "09:00"
        // Let's test with a Date object constructed from string
        const fechaStr = '2026-02-09'; 
        const inicioStr = '09:00:00';
        const finStr = '10:00:00';
        
        // This will create a local date
        const start = new Date(`${fechaStr}T${inicioStr}`);
        const end = new Date(`${fechaStr}T${finStr}`);

        console.log('Testing Overlap for:', aula, start, end);

        // Query 1: Check existing
        const [existing] = await pool.query('SELECT * FROM actividad_evaluable WHERE aula = ?', [aula]);
        
        // Query 2: Check overlap
        const sql = `
            SELECT id_actividad FROM actividad_evaluable 
            WHERE aula = ? 
            AND fecha_inicio < ? 
            AND fecha_fin > ?
        `;
        const params = [aula, end, start];
        
        const [rows] = await pool.query(sql, params);
        
        const output = {
            tested: { start, end, aula },
            existing: existing,
            overlapCount: rows.length,
            overlapRows: rows
        };
        
        fs.writeFileSync('test_result.json', JSON.stringify(output, null, 2));
        console.log('Result saved to test_result.json');

        process.exit(0);
    } catch (e) {
        console.error(e);
        process.exit(1);
    }
}

test();
