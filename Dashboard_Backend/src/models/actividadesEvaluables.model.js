// src/models/actividadesEvaluables.model.js
const pool = require('../db/pool');

// 1. OBTENER TODAS (GET)
// Adaptado para traer el color y nombre de la asignatura
const getAllActividadesEvaluables = async function (userId) {
  const sql = `
    SELECT 
      ae.id_actividad, 
      ae.titulo, 
      ae.descripcion, 
      ae.aula,
      ae.fecha_inicio, 
      ae.fecha_fin, 
      ae.id_tipo,
      ae.id_estado,
      ae.creado_por,
      ae.color,
      -- Datos extra útiles para el calendario
      asi.nombre as nombre_asignatura,
      asi.color as color_asignatura,
      u.nombre as nombre_docente,
      GROUP_CONCAT(dm.nombre SEPARATOR ', ') as nombres_menciones,
      GROUP_CONCAT(dm.id_usuario SEPARATOR ',') as ids_menciones
    FROM actividad_evaluable ae
    JOIN asignacion_docente ad ON ae.id_asignacion = ad.id_asignacion
    JOIN asignatura asi ON ad.id_asignatura = asi.id_asignatura
    JOIN usuario u ON ae.creado_por = u.id_usuario
    LEFT JOIN actividad_mencion am ON ae.id_actividad = am.id_actividad
    LEFT JOIN usuario dm ON am.id_docente = dm.id_usuario
    WHERE ae.creado_por = ?
       OR ae.id_actividad IN (SELECT id_actividad FROM actividad_mencion WHERE id_docente = ?)
    GROUP BY ae.id_actividad
    ORDER BY ae.fecha_inicio ASC
  `;
  
  try {
    const [rows] = await pool.query(sql, [userId, userId]);
    return rows;
  } catch (error) {
    throw error;
  }
};

// 2. CREAR ACTIVIDAD (POST)
// Adaptado: Eliminados 'peso' e 'id_periodo'
const createActividadEvaluable = async function (datos) {
  const sql = `
    INSERT INTO actividad_evaluable 
    (titulo, descripcion, aula, fecha_inicio, fecha_fin, id_tipo, id_estado, id_asignacion, creado_por, color) 
    VALUES (?, ?, ?, ?, ?, ?, ?, ?, ?, ?)
  `;
  
  try {
    const [result] = await pool.query(sql, [
      datos.titulo,
      datos.descripcion,
      datos.aula || null,
      datos.fecha_inicio ? new Date(datos.fecha_inicio) : null,
      datos.fecha_fin ? new Date(datos.fecha_fin) : null,
      datos.id_tipo,
      datos.id_estado,
      datos.id_asignacion,
      datos.creado_por,
      datos.color || '#e3f2fd'
    ]);

    const idActividad = result.insertId;

    // GUARDAR MENCIONES
    if (datos.menciones && Array.isArray(datos.menciones) && datos.menciones.length > 0) {
      try {
        const sqlMenciones = 'INSERT INTO actividad_mencion (id_actividad, id_docente) VALUES ?';
        const values = datos.menciones.map(idDocente => [idActividad, idDocente]);
        await pool.query(sqlMenciones, [values]);
      } catch (errMencion) {
        console.error('Error insertando menciones:', errMencion);
        // No lanzamos error para no abortar la creación de la actividad, pero logueamos
      }
    }

    // Devolvemos el objeto creado con su nuevo ID
    return { id_actividad: idActividad, ...datos };
  } catch (error) {
    console.error('Error createActividadEvaluable:', error);
    throw error;
  }
};

// 3. OBTENER POR ID (Opcional, pero útil)
const getActividadEvaluableById = async function (id) {
  const sql = `SELECT * FROM actividad_evaluable WHERE id_actividad = ?`;
  const [rows] = await pool.query(sql, [id]);
  return rows[0];
};

// 4. BORRAR (DELETE)
const deleteActividadEvaluable = async function (id) {
  const sql = `DELETE FROM actividad_evaluable WHERE id_actividad = ?`;
  const [result] = await pool.query(sql, [id]);
  return result.affectedRows > 0;
};

// 5. ACTUALIZAR (PUT)
const updateActividadEvaluable = async function (id, datos) {
  const sql = `
    UPDATE actividad_evaluable SET
      titulo = ?, descripcion = ?, aula = ?, fecha_inicio = ?, fecha_fin = ?,
      id_tipo = ?, id_estado = ?, id_asignacion = ?, color = ?
    WHERE id_actividad = ?
  `;
  const [result] = await pool.query(sql, [
    datos.titulo, datos.descripcion, datos.aula || null, datos.fecha_inicio, datos.fecha_fin,
    datos.id_tipo, datos.id_estado, datos.id_asignacion, datos.color || '#e3f2fd', id
  ]);

  // ACTUALIZAR MENCIONES (Borrar e insertar nuevas)
  if (datos.menciones && Array.isArray(datos.menciones)) {
     // 1. Borrar anteriores
     await pool.query('DELETE FROM actividad_mencion WHERE id_actividad = ?', [id]);
     
     // 2. Insertar nuevas si hay
     if (datos.menciones.length > 0) {
        const sqlMenciones = 'INSERT INTO actividad_mencion (id_actividad, id_docente) VALUES ?';
        const values = datos.menciones.map(idDocente => [id, idDocente]);
        await pool.query(sqlMenciones, [values]);
     }
  }

  return result.affectedRows > 0 ? { id_actividad: id, ...datos } : null;
};

// 6. CHECK CONFLICTO AULA
const checkAulaConflict = async function (aula, fechaInicio, fechaFin, excludeId = null) {
  if (!aula) return false;

  console.log('--- DEBUG checkAulaConflict ---');
  const start = new Date(fechaInicio);
  const end = new Date(fechaFin);
  console.log('Checking:', aula, start, end);

  // Normalizar nombres de aula para comparación (Ej: "Aula 22" vs "22")
  const nombreSimple = aula.replace(/^Aula\s+/i, '').trim();
  const variantes = [aula, nombreSimple, `Aula ${nombreSimple}`];
  const variantesUnicas = [...new Set(variantes)];

  let sql = `
    SELECT id_actividad FROM actividad_evaluable 
    WHERE aula IN (?) 
    AND fecha_inicio < ? 
    AND fecha_fin > ?
  `;
  
  const params = [variantesUnicas, end, start]; 

  if (excludeId) {
    sql += ' AND id_actividad != ?';
    params.push(excludeId);
  }

  try {
    const [rows] = await pool.query(sql, params);
    console.log('Conflict rows found:', rows.length);
    return rows.length > 0;
  } catch (error) {
    console.error('Error en checkAulaConflict:', error);
    throw error;
  }
};

// 7. GET AULAS DISPONIBLES
const getAvailableAulas = async function (fecha, horaInicio, horaFin) {
  const inicioStr = `${fecha}T${horaInicio}:00`;
  const finStr = `${fecha}T${horaFin}:00`;
  
  const inicio = new Date(inicioStr);
  const fin = new Date(finStr);

  console.log('--- DEBUG getAvailableAulas ---');
  console.log('Buscando ocupadas entre:', inicio, 'y', fin);

  // 1. Obtener aulas ocupadas
  const sqlOcupadas = `
    SELECT DISTINCT aula 
    FROM actividad_evaluable 
    WHERE aula IS NOT NULL 
    AND (fecha_inicio < ? AND fecha_fin > ?)
  `;
  
  try {
      const [ocupadas] = await pool.query(sqlOcupadas, [fin, inicio]);
      const aulasOcupadas = ocupadas.map(row => row.aula);
      
      console.log('Aulas ocupadas encontradas (Raw):', aulasOcupadas);

      // Normalizar lista de ocupadas para incluir variantes
      const ocupadasSet = new Set();
      aulasOcupadas.forEach(a => {
           if (!a) return;
           const s = a.trim();
           const simple = s.replace(/^Aula\s+/i, '');
           ocupadasSet.add(s.toLowerCase());
           ocupadasSet.add(simple.toLowerCase());
           ocupadasSet.add(`aula ${simple}`.toLowerCase());
      });

      // 2. Obtener todas las aulas
      const [todas] = await pool.query('SELECT nombre FROM aulas');
      
      // 3. Filtrar
      const disponibles = todas.filter(a => {
          const nombre = a.nombre.trim().toLowerCase();
          const simple = nombre.replace(/^aula\s+/i, '');
          // Si el nombre, o su versión simple, están en el set de ocupadas -> Fuera
          if (ocupadasSet.has(nombre)) return false;
          if (ocupadasSet.has(simple)) return false;
          return true;
      });
      
      return disponibles;
  } catch (error) {
      console.error('Error en getAvailableAulas:', error);
      throw error;
  }
};

// 8. CHECK TEACHER CONFLICTS
const getTeacherConflicts = async function (idDocentes, fechaInicio, fechaFin) {
  if (!idDocentes || idDocentes.length === 0) return [];

  const inicio = new Date(fechaInicio);
  const fin = new Date(fechaFin);

  console.log('--- DEBUG getTeacherConflicts ---');
  console.log('Checking teachers:', idDocentes);
  console.log('Time range:', inicio, 'to', fin);

  const sql = `
    SELECT DISTINCT
      u.id_usuario,
      u.nombre,
      u.apellidos,
      ae.id_actividad,
      ae.titulo,
      ae.fecha_inicio,
      ae.fecha_fin
    FROM usuario u
    JOIN actividad_evaluable ae ON (
      ae.creado_por = u.id_usuario 
      OR ae.id_actividad IN (
        SELECT id_actividad FROM actividad_mencion WHERE id_docente = u.id_usuario
      )
    )
    WHERE u.id_usuario IN (?)
    AND ae.fecha_inicio < ?
    AND ae.fecha_fin > ?
  `;

  try {
    const [rows] = await pool.query(sql, [idDocentes, fin, inicio]);
    console.log('Conflicts found:', rows.length);
    return rows;
  } catch (error) {
    console.error('Error en getTeacherConflicts:', error);
    throw error;
  }
};

module.exports = {
  getAllActividadesEvaluables,
  createActividadEvaluable,
  getActividadEvaluableById,
  deleteActividadEvaluable,
  updateActividadEvaluable,
  checkAulaConflict,
  getAvailableAulas,
  getTeacherConflicts
};