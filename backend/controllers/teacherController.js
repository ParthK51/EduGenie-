const db = require('../config/db');

// 1. Get Teacher Classes
exports.getTeacherClasses = async (req, res) => {
    const { teacherId } = req.params;
    try {
        const [classes] = await db.execute(
            'SELECT * FROM classes WHERE teacher_id = ?',
            [teacherId]
        );
        res.json({ success: true, classes });
    } catch (error) {
        res.status(500).json({ success: false, message: error.message });
    }
};

// 2. Mark Attendance
exports.markAttendance = async (req, res) => {
    const { studentId, classId, status, date } = req.body;
    try {
        await db.execute(
            'INSERT INTO attendance (student_id, class_id, status, date) VALUES (?, ?, ?, ?)',
            [studentId, classId, status, date]
        );
        res.status(201).json({ success: true });
    } catch (error) {
        res.status(500).json({ success: false, message: error.message });
    }
};

// 3. Get Students by Class
exports.getStudentsInClass = async (req, res) => {
    const { classId } = req.params;
    try {
        const [students] = await db.execute(
            'SELECT s.*, u.name as student_name FROM students s JOIN users u ON s.user_id = u.id WHERE s.class_id = ?',
            [classId]
        );
        res.json({ success: true, students });
    } catch (error) {
        res.status(500).json({ success: false, message: error.message });
    }
};
