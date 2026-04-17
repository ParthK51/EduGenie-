const db = require('../config/db');

const User = {
    // Find user by email
    findByEmail: async (email) => {
        const [rows] = await db.execute('SELECT * FROM users WHERE email = ?', [email]);
        return rows[0];
    },

    // Create a new user
    create: async (userData) => {
        const { name, email, password, role } = userData;
        const [result] = await db.execute(
            'INSERT INTO users (name, email, password, role) VALUES (?, ?, ?, ?)',
            [name, email, password, role]
        );
        return result.insertId;
    },

    // Find user by ID (useful for middleware later)
    findById: async (id) => {
        const [rows] = await db.execute('SELECT id, name, email, role FROM users WHERE id = ?', [id]);
        return rows[0];
    }
};

module.exports = User;
