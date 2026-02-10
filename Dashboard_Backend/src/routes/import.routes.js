const { Router } = require('express');
const multer = require('multer');
const { importFile, importWeb } = require('../controllers/import.controller.js');
const verifyToken = require('../middlewares/auth.middleware');

const router = Router();
const upload = multer({ dest: 'uploads/' });

router.post('/file', verifyToken, upload.single('file'), importFile);
router.post('/web', verifyToken, importWeb);

module.exports = router;
