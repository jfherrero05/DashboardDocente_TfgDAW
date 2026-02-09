const { Router } = require('express');
const verifyToken = require('../middlewares/auth.middleware');
// Importamos la nueva función deleteActividad y updateActividad
const { getActividades, createActividad, deleteActividad, updateActividad, getAulasDisponibles } = require('../controllers/actividadesEvaluables.controller.js');

const router = Router();

router.get('/aulas-disponibles', verifyToken, getAulasDisponibles); // Protegemos también aulas? Sí, mejor.
router.get('/', verifyToken, getActividades);
router.post('/', verifyToken, createActividad);

// NUEVA RUTA DELETE
router.delete('/:id', verifyToken, deleteActividad);

// NUEVA RUTA PUT
router.put('/:id', updateActividad);

module.exports = router;