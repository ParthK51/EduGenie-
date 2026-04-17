const express = require('express');
const router = express.Router();
const teacherController = require('../controllers/teacherController');

router.get('/classes/:teacherId', teacherController.getTeacherClasses);
router.get('/students/:classId', teacherController.getStudentsInClass);
router.post('/attendance', teacherController.markAttendance);

module.exports = router;
