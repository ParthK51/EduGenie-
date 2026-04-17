const db = require('../config/db');
const bcrypt = require('bcryptjs');

// 1. Create Teacher
exports.createTeacher = async (req, res) => {
    const { name, email, password } = req.body;
    try {
        const salt = await bcrypt.genSalt(10);
        const hashedPass = await bcrypt.hash(password, salt);
        
        const [result] = await db.execute(
            'INSERT INTO users (name, email, password, role) VALUES (?, ?, ?, ?)',
            [name, email, hashedPass, 'teacher']
        );
        res.status(201).json({ success: true, teacherId: result.insertId });
    } catch (error) {
        res.status(500).json({ success: false, message: error.message });
    }
};

// 2. Create Class
exports.createClass = async (req, res) => {
    const { name, section, teacherId } = req.body;
    try {
        const [result] = await db.execute(
            'INSERT INTO classes (name, section, teacher_id) VALUES (?, ?, ?)',
            [name, section, teacherId]
        );
        res.status(201).json({ success: true, classId: result.insertId });
    } catch (error) {
        res.status(500).json({ success: false, message: error.message });
    }
};

// 3. Assign Schedule
exports.createSchedule = async (req, res) => {
    const { classId, teacherId, subject, day, startTime, endTime } = req.body;
    try {
        await db.execute(
            'INSERT INTO schedules (class_id, teacher_id, subject, day_of_week, start_time, end_time) VALUES (?, ?, ?, ?, ?, ?)',
            [classId, teacherId, subject, day, startTime, endTime]
        );
        res.status(201).json({ success: true });
    } catch (error) {
        res.status(500).json({ success: false, message: error.message });
    }
};
