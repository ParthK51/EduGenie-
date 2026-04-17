# EduGenie 🎓🤖

**EduGenie** is a next-generation ERP (Enterprise Resource Planning) platform for educational institutions. It seamlessly integrates campus management with state-of-the-art AI mentorship to provide a premium experience for Administrators, Teachers, and Students.

---

## 🚀 Key Modules

### 👑 Administrator Control Panel
- **Staff Management**: Enroll and manage faculty accounts.
- **Institutional Logic**: Define class groups (Sections) and academic hierarchies.
- **Global Scheduling**: Assign teachers to classes and manage timetable matrices.

### 👨‍🏫 Teacher Hub
- **Reactive Attendance**: Real-time attendance logging with instant dashboard synchronization.
- **Classroom Insights**: AI-generated reports on class health and lesson plan suggestions.
- **Student Roster**: Manage enrollments and view detailed student academic histories.

### 🎓 Student Portal
- **AI Performance Mentor**: Personalized analysis of attendance and marks using Gemini AI.
- **Academic Dashboard**: Visual overview of attendance percentages and pending assignments.
- **Simulation Mode**: Interactive "Study Plans" to help students track their 7-day progress.

---

## 🛠️ Technology Stack

| Layer | Technology |
| :--- | :--- |
| **Frontend** | Flutter (Multi-platform) |
| **Backend** | Node.js + Express.js |
| **Database** | MySQL (Relational) |
| **Intelligence** | Google Gemini AI (Agentic Analysis) |
| **State Management** | Provider (Flutter) |

---

## ⚙️ Setup Instructions

### 1. Backend Integration
```bash
cd backend
npm install
node init-db.js  # Initializes MySQL Tables
node seed.js     # Populates Master Admin & Test Data
npm start        # Launches Server at http://localhost:3000
```
> **Note**: Ensure you have a `.env` file in the `backend` folder with your `DB_PASSWORD` and `GEMINI_API_KEY`.

### 2. Frontend Launch
```bash
flutter pub get
flutter run -d chrome  # Or your preferred mobile device
```

---

## 📂 Project Structure
- `lib/providers`: State management hub.
- `lib/screens`: Modular UI divided into `auth`, `admin`, `teacher`, and `student`.
- `lib/services`: API connectors for database and AI interactions.
- `backend/controllers`: The logical brain of the ERP system.

---

## 🛡️ Security & Closed-Loop Flow
EduGenie is designed as a **Closed Enterprise System**. Registration is restricted; users must be created by Authorized Administrators or Teachers, ensuring maximum institutional data security.

---

*Developed as a high-premium education management solution.*
