const express = require('express');
const router = express.Router();
const aiController = require('../controllers/aiController');

router.get('/analyze-profile/:userId', aiController.analyzeProfile);

module.exports = router;
