const model = require('../models/actividadesEvaluables.model');

exports.createActividad = async (req, res) => {
    try {
        const { 
            titulo, descripcion, aula, fecha_inicio, fecha_fin, 
            id_tipo, id_estado, id_asignacion, // creado_por ya no se lee del body
            peso, id_periodo, menciones, color
        } = req.body;

        const creado_por = req.usuarioId; // <-- USAR ID DEL TOKEN

        if (!titulo || !id_asignacion || !id_tipo) {
            return res.status(400).json({ message: 'Faltan datos obligatorios' });
        }

        // CHECK CONFLICTO AULA
        if (aula) {
            const hayConflicto = await model.checkAulaConflict(aula, fecha_inicio, fecha_fin);
            if (hayConflicto) {
                return res.status(409).json({ message: `El aula ${aula} está ocupada en ese horario.` });
            }
        }

        const nuevaActividad = await model.createActividadEvaluable({
            titulo, descripcion, aula, fecha_inicio, fecha_fin, 
            id_tipo, id_estado, id_asignacion, creado_por, 
            peso: peso || 0, id_periodo: id_periodo || null,
            menciones, color
        });

        res.json({ id: nuevaActividad.id_actividad, titulo, message: 'Actividad creada' });
    } catch (error) {
        console.error("Create Error:", error);
        return res.status(500).json({ message: 'Error interno', error: error.message, sql: error.sqlMessage });
    }
};

exports.getActividades = async (req, res) => {
    try {
        const userId = req.usuarioId; // Obtenido del token
        const rows = await model.getAllActividadesEvaluables(userId);
        res.json(rows);
    } catch (error) {
        return res.status(500).json({ message: 'Error obteniendo actividades', error });
    }
};

exports.getAulasDisponibles = async (req, res) => {
    try {
        const { fecha, inicio, fin } = req.query;
        if (!fecha || !inicio || !fin) {
            return res.status(400).json({ message: 'Faltan parámetros: fecha, inicio, fin' });
        }
        const aulas = await model.getAvailableAulas(fecha, inicio, fin);
        res.json(aulas);
    } catch (error) {
        console.error(error);
        return res.status(500).json({ message: 'Error buscando aulas', error });
    }
};

// FUNCIÓN PARA BORRAR 
exports.deleteActividad = async (req, res) => {
    try {
        const { id } = req.params;
        const success = await model.deleteActividadEvaluable(id);

        if (!success) {
            return res.status(404).json({ message: 'Actividad no encontrada' });
        }

        res.sendStatus(204); 
    } catch (error) {
        console.error(error);
        return res.status(500).json({ message: 'Error al eliminar', error });
    }
};

// FUNCIÓN PARA ACTUALIZAR (PUT)
exports.updateActividad = async (req, res) => {
    try {
        const { id } = req.params;
        const { 
            titulo, descripcion, aula, fecha_inicio, fecha_fin, 
            id_tipo, id_estado, id_asignacion, peso, id_periodo, menciones, color // <--- AÑADIDO
        } = req.body;

        // CHECK CONFLICTO AULA (Excluyendo la propia actividad)
        if (aula) {
            const hayConflicto = await model.checkAulaConflict(aula, fecha_inicio, fecha_fin, id);
            if (hayConflicto) {
                return res.status(409).json({ message: `El aula ${aula} está ocupada en ese horario.` });
            }
        }

        const actualizado = await model.updateActividadEvaluable(id, {
            titulo, descripcion, aula, fecha_inicio, fecha_fin, 
            id_tipo, id_estado, id_asignacion, peso: peso || 0, 
            id_periodo: id_periodo || null,
            menciones, color // <--- PASAR AL MODELO
        });

        if (!actualizado) {
            return res.status(404).json({ message: 'Actividad no encontrada' });
        }

        res.json({ message: 'Actividad actualizada correctamente' });
    } catch (error) {
        console.error("Update Error:", error);
        return res.status(500).json({ message: 'Error al actualizar', error: error.message, sql: error.sqlMessage });
    }
};

// CHECK TEACHER AVAILABILITY
exports.checkTeacherAvailability = async (req, res) => {
    try {
        const { id_docentes, fecha_inicio, fecha_fin } = req.body;

        if (!id_docentes || !Array.isArray(id_docentes) || id_docentes.length === 0) {
            return res.json({ available: true, conflicts: [] });
        }

        if (!fecha_inicio || !fecha_fin) {
            return res.status(400).json({ message: 'Faltan parámetros: fecha_inicio, fecha_fin' });
        }

        const conflicts = await model.getTeacherConflicts(id_docentes, fecha_inicio, fecha_fin);

        // Group conflicts by teacher
        const conflictsByTeacher = {};
        conflicts.forEach(c => {
            if (!conflictsByTeacher[c.id_usuario]) {
                conflictsByTeacher[c.id_usuario] = {
                    id_usuario: c.id_usuario,
                    nombre: c.nombre,
                    apellidos: c.apellidos,
                    tareas: []
                };
            }
            conflictsByTeacher[c.id_usuario].tareas.push({
                id_actividad: c.id_actividad,
                titulo: c.titulo,
                fecha_inicio: c.fecha_inicio,
                fecha_fin: c.fecha_fin
            });
        });

        const conflictList = Object.values(conflictsByTeacher);

        res.json({
            available: conflictList.length === 0,
            conflicts: conflictList
        });
    } catch (error) {
        console.error("Check Availability Error:", error);
        return res.status(500).json({ message: 'Error verificando disponibilidad', error: error.message });
    }
};