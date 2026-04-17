const express = require('express');
const router = express.Router();
const studentController = require('../controllers/studentController');

router.get('/attendance/:userId', studentController.getStudentAttendance);

module.exports = router;
