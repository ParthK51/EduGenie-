import 'package:flutter/material.dart';
import 'package:google_fonts/google_fonts.dart';
import 'package:edugenie/models/user_model.dart';
import 'package:edugenie/screens/profile_screen.dart';
import 'package:edugenie/screens/admin/teacher_management.dart';
import 'package:edugenie/screens/admin/student_management.dart';
import 'package:edugenie/screens/admin/class_management.dart';
import 'package:edugenie/screens/admin/schedule_management.dart';

class AdminDashboard extends StatelessWidget {
  final UserModel? user;

  const AdminDashboard({super.key, this.user});

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: Colors.grey[50],
      appBar: AppBar(
        elevation: 0,
        backgroundColor: Colors.white,
        title: Text(
          'Admin Control Panel',
          style: GoogleFonts.poppins(color: Colors.teal[800], fontWeight: FontWeight.bold),
        ),
        leading: IconButton(
          icon: Icon(Icons.account_circle_outlined, color: Colors.teal[800]),
          onPressed: () => Navigator.push(context, MaterialPageRoute(builder: (_) => const ProfileScreen())),
        ),
        actions: [
          IconButton(
            icon: Icon(Icons.settings_outlined, color: Colors.teal[800]),
            onPressed: () {},
          ),
          const SizedBox(width: 10),
        ],
      ),
      body: SingleChildScrollView(
        padding: const EdgeInsets.all(24),
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            Text(
              'Welcome, Administrator',
              style: GoogleFonts.poppins(fontSize: 22, fontWeight: FontWeight.bold),
            ),
            Text(
              'Manage your institution from here',
              style: GoogleFonts.poppins(fontSize: 14, color: Colors.grey[600]),
            ),
            const SizedBox(height: 30),
            Row(
              children: [
                _buildMetricCard('Teachers', '32', Colors.blue),
                const SizedBox(width: 16),
                _buildMetricCard('Students', '840', Colors.teal),
                const SizedBox(width: 16),
                _buildMetricCard('Classes', '45', Colors.orange),
              ],
            ),
            const SizedBox(height: 30),
            GridView.count(
              shrinkWrap: true,
              physics: const NeverScrollableScrollPhysics(),
              crossAxisCount: 2,
              crossAxisSpacing: 16,
              mainAxisSpacing: 16,
              children: [
                _buildAdminCard(
                  context,
                  'Manage Teachers',
                  'Add or edit faculty',
                  Icons.supervisor_account_rounded,
                  Colors.blue,
                  const TeacherManagementScreen(),
                ),
                _buildAdminCard(
                  context,
                  'Manage Students',
                  'Register & enrollment',
                  Icons.groups_rounded,
                  Colors.teal,
                  const StudentManagementScreen(),
                ),
                _buildAdminCard(
                  context,
                  'Manage Classes',
                  'Create class groups',
                  Icons.class_rounded,
                  Colors.orange,
                  const ClassManagementScreen(),
                ),
                _buildAdminCard(
                  context,
                  'Manage Schedule',
                  'Timed timetable',
                  Icons.calendar_month_rounded,
                  Colors.red,
                  const ScheduleManagementScreen(),
                ),
              ],
            ),
          ],
        ),
      ),
    );
  }

  Widget _buildMetricCard(String label, String value, Color color) {
    return Expanded(
      child: Container(
        padding: const EdgeInsets.symmetric(vertical: 20, horizontal: 10),
        decoration: BoxDecoration(
          color: Colors.white,
          borderRadius: BorderRadius.circular(15),
          boxShadow: [BoxShadow(color: color.withOpacity(0.1), blurRadius: 10, offset: const Offset(0, 5))],
        ),
        child: Column(
          children: [
            Text(value, style: GoogleFonts.poppins(fontSize: 20, fontWeight: FontWeight.bold, color: color)),
            Text(label, style: const TextStyle(fontSize: 10, color: Colors.grey, fontWeight: FontWeight.w500)),
          ],
        ),
      ),
    );
  }

  Widget _buildAdminCard(BuildContext context, String title, String subtitle, IconData icon, Color color, Widget screen) {
    return GestureDetector(
      onTap: () => Navigator.push(context, MaterialPageRoute(builder: (_) => screen)),
      child: Container(
        padding: const EdgeInsets.all(20),
        decoration: BoxDecoration(
          color: Colors.white,
          borderRadius: BorderRadius.circular(20),
          border: Border.all(color: Colors.grey[200]!),
        ),
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          mainAxisAlignment: MainAxisAlignment.center,
          children: [
            Icon(icon, color: color, size: 30),
            const SizedBox(height: 15),
            Text(title, style: GoogleFonts.poppins(fontSize: 14, fontWeight: FontWeight.bold)),
            Text(subtitle, style: const TextStyle(fontSize: 10, color: Colors.grey)),
          ],
        ),
      ),
    );
  }
}
