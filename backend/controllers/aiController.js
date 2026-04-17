const { GoogleGenerativeAI } = require("@google/generative-ai");
const db = require('../config/db');
require('dotenv').config();

const genAI = new GoogleGenerativeAI(process.env.GEMINI_API_KEY);

exports.analyzeProfile = async (req, res) => {
    const { userId } = req.params;

    try {
        // 1. Fetch Student ID
        const [student] = await db.execute('SELECT id, name FROM students JOIN users ON students.user_id = users.id WHERE users.id = ?', [userId]);
        if (student.length === 0) return res.status(404).json({ message: 'Profile not found' });
        
        const studentId = student[0].id;
        const studentName = student[0].name;

        // 2. Fetch Marks
        const [marks] = await db.execute('SELECT subject, marks_obtained FROM marks WHERE student_id = ?', [studentId]);
        
        // 3. Fetch Attendance Stats
        const [attendanceRecords] = await db.execute('SELECT status FROM attendance WHERE student_id = ?', [studentId]);
        const totalClasses = attendanceRecords.length;
        const presentClasses = attendanceRecords.filter(r => r.status === 'present').length;
        const attendancePercentage = totalClasses > 0 ? ((presentClasses / totalClasses) * 100).toFixed(1) : 0;

        // 4. Format Data for AI (Keeping for later logic)
        /*
        const marksSummary = marks.map(m => `- ${m.subject}: ${m.marks_obtained}/100`).join('\n');
        
        const prompt = `
            You are an Academic Mentor at EduGenie.
            Analyze the performance of student ${studentName}.
            ...
        `;

        // 5. Query Gemini
        const model = genAI.getGenerativeModel({ model: "gemini-1.5-flash" });
        const result = await model.generateContent(prompt);
        const response = await result.response;
        const text = response.text();
        */

        // Returning Static Analysis for now as requested
        const staticAnalysis = "SIMULATION: High performance in Programming, attendance needs improvement.";

        res.json({ success: true, analysis: staticAnalysis });

    } catch (error) {
        console.error('AI Analysis Error:', error);
        res.status(500).json({ success: false, message: 'AI Analysis failed. Please check your API key.' });
    }
};
