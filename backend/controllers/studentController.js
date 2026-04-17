const db = require('../config/db');

// 1. Get My Attendance
exports.getStudentAttendance = async (req, res) => {
    const { userId } = req.params;
    try {
        // First find student entry
        const [student] = await db.execute('SELECT id FROM students WHERE user_id = ?', [userId]);
        if (student.length === 0) return res.status(404).json({ message: 'Student record not found' });

        const studentId = student[0].id;
        const [records] = await db.execute(
            'SELECT date, status FROM attendance WHERE student_id = ? ORDER BY date DESC',
            [studentId]
        );
        
        // Calculate percentage
        const total = records.length;
        const present = records.filter(r => r.status === 'present').length;
        const percentage = total > 0 ? (present / total) * 100 : 0;

        res.json({ success: true, records, stats: { total, present, percentage } });
    } catch (error) {
        res.status(500).json({ success: false, message: error.message });
    }
};
