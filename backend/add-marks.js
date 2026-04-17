const mysql = require('mysql2/promise');
require('dotenv').config();

async function addMarksTable() {
    const connection = await mysql.createConnection({
        host: process.env.DB_HOST,
        user: process.env.DB_USER,
        password: process.env.DB_PASSWORD,
        database: process.env.DB_NAME,
    });

    try {
        await connection.query(`
            CREATE TABLE IF NOT EXISTS marks (
                id INT AUTO_INCREMENT PRIMARY KEY,
                student_id INT NOT NULL,
                subject VARCHAR(50) NOT NULL,
                marks_obtained INT NOT NULL,
                total_marks INT DEFAULT 100,
                exam_date DATE NOT NULL,
                FOREIGN KEY (student_id) REFERENCES students(id) ON DELETE CASCADE
            );
        `);
        
        // Seed some dummy marks for John Doe (ID 1 in seeder)
        await connection.query(`
            INSERT INTO marks (student_id, subject, marks_obtained, exam_date) 
            VALUES (1, 'Mathematics', 45, CURDATE()), 
                   (1, 'Science', 52, CURDATE()), 
                   (1, 'Programming', 78, CURDATE());
        `);
        
        console.log('✔ Marks table created and seeded for John Doe.');
    } catch (e) {
        console.log('Table might already exist or seeding failed:', e.message);
    } finally {
        await connection.end();
    }
}

addMarksTable();
