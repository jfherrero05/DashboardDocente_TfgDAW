const pool = require('./src/db/pool');

async function test() {
    try {
        const userId = 5; // Carlos
        const asignacionId = 1; // Assuming 1 exists. If not, we'll see FK error for asignacion too.
        
        console.log(`Testing insert for User ${userId} with Assignation ${asignacionId}`);

        const sql = `
            INSERT INTO actividad_evaluable 
            (titulo, descripcion, aula, fecha_inicio, fecha_fin, id_tipo, id_estado, id_asignacion, creado_por) 
            VALUES (?, ?, ?, ?, ?, ?, ?, ?, ?)
        `;
        
        const params = [
            'Tarea Test Carlos',
            'Descripcion test',
            '11', // Aula
            new Date('2026-02-10T09:00:00'),
            new Date('2026-02-10T10:00:00'),
            1, // id_tipo (assuming 1 exists)
            1, // id_estado
            asignacionId,
            userId
        ];

        const [result] = await pool.query(sql, params);
        console.log('Insert successful:', result);
        process.exit(0);
    } catch (e) {
        console.error('Insert failed:', e.sqlMessage || e.message);
        console.error('Full Error:', e);
        process.exit(1);
    }
}

test();
