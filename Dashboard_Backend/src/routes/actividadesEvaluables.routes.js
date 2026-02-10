const { Router } = require('express');
const verifyToken = require('../middlewares/auth.middleware');
// Importamos la nueva función deleteActividad y updateActividad
const { getActividades, createActividad, deleteActividad, updateActividad, getAulasDisponibles, checkTeacherAvailability } = require('../controllers/actividadesEvaluables.controller.js');

const router = Router();

router.get('/aulas-disponibles', verifyToken, getAulasDisponibles); // Protegemos también aulas? Sí, mejor.
router.post('/check-teacher-availability', verifyToken, checkTeacherAvailability); // NUEVA RUTA
router.get('/', verifyToken, getActividades);
router.post('/', verifyToken, createActividad);

// NUEVA RUTA DELETE
router.delete('/:id', verifyToken, deleteActividad);

// NUEVA RUTA PUT
router.put('/:id', updateActividad);

module.exports = router;