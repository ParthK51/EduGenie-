const mysql = require('mysql2/promise');
const bcrypt = require('bcryptjs');
require('dotenv').config();

async function seed() {
    const connection = await mysql.createConnection({
        host: process.env.DB_HOST,
        user: process.env.DB_USER,
        password: process.env.DB_PASSWORD,
        database: process.env.DB_NAME,
    });

    try {
        console.log('--- EduGenie System Seeder ---');

        const salt = await bcrypt.genSalt(10);
        const userPass = await bcrypt.hash('password123', salt);

        // 1. Create Users
        const [admin] = await connection.query('INSERT INTO users (name, email, password, role) VALUES (?, ?, ?, ?) ON DUPLICATE KEY UPDATE id=LAST_INSERT_ID(id)', 
            ['Master Admin', 'admin@edugenie.com', userPass, 'admin']);
        
        const [teacher] = await connection.query('INSERT INTO users (name, email, password, role) VALUES (?, ?, ?, ?) ON DUPLICATE KEY UPDATE id=LAST_INSERT_ID(id)', 
            ['Dr. Smith', 'teacher@edugenie.com', userPass, 'teacher']);
        
        const [studentUser] = await connection.query('INSERT INTO users (name, email, password, role) VALUES (?, ?, ?, ?) ON DUPLICATE KEY UPDATE id=LAST_INSERT_ID(id)', 
            ['John Doe', 'student@edugenie.com', userPass, 'student']);

        const teacherId = teacher.insertId;
        const studentUserId = studentUser.insertId;

        // 2. Create a Class
        const [classRoom] = await connection.query('INSERT INTO classes (name, section, teacher_id) VALUES (?, ?, ?)', 
            ['Grade 10', 'A', teacherId]);
        const classId = classRoom.insertId;

        // 3. Enroll Student
        const [studentProfile] = await connection.query('INSERT INTO students (user_id, class_id, roll_number) VALUES (?, ?, ?)', 
            [studentUserId, classId, '1001']);
        const studentId = studentProfile.insertId;

        // 4. Add Marks
        await connection.query('INSERT INTO marks (student_id, subject, marks_obtained) VALUES (?, ?, ?), (?, ?, ?), (?, ?, ?)', 
            [studentId, 'Mathematics', 45, studentId, 'Science', 52, studentId, 'Programming', 78]);

        // 5. Add Attendance Logs
        await connection.query('INSERT INTO attendance (student_id, class_id, status, date) VALUES (?, ?, ?, CURDATE()), (?, ?, ?, DATE_SUB(CURDATE(), INTERVAL 1 DAY))', 
            [studentId, classId, 'present', studentId, classId, 'absent']);

        console.log('✔ Full System Seeded: Admin, Teacher, Class, Student, Marks, and Attendance.');

    } catch (error) {
        console.error('Seeding failed:', error.message);
    } finally {
        await connection.end();
    }
}

seed();
