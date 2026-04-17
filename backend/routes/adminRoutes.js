const express = require('express');
const router = express.Router();
const adminController = require('../controllers/adminController');

router.post('/teachers', adminController.createTeacher);
router.post('/classes', adminController.createClass);
router.post('/schedule', adminController.createSchedule);

module.exports = router;
