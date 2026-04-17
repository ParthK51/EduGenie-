import 'package:flutter/material.dart';
import 'package:google_fonts/google_fonts.dart';
import 'package:provider/provider.dart';
import '../../providers/teacher_provider.dart';

class AttendanceScreen extends StatelessWidget {
  const AttendanceScreen({super.key});

  @override
  Widget build(BuildContext context) {
    final teacherProvider = Provider.of<TeacherProvider>(context);
    final students = teacherProvider.students;

    return Scaffold(
      backgroundColor: Colors.white,
      appBar: AppBar(
        title: Text('Mark Attendance', style: GoogleFonts.poppins(fontWeight: FontWeight.bold)),
        elevation: 0,
        backgroundColor: Colors.white,
        foregroundColor: Colors.indigo,
        actions: [
          TextButton(
            onPressed: () {
              teacherProvider.saveAttendance();
              ScaffoldMessenger.of(context).showSnackBar(
                const SnackBar(content: Text('Attendance Saved Successfully!'), backgroundColor: Colors.green),
              );
              Navigator.pop(context);
            },
            child: const Text('Save', style: TextStyle(fontWeight: FontWeight.bold)),
          ),
        ],
      ),
      body: Column(
        children: [
          Container(
            padding: const EdgeInsets.all(20),
            color: Colors.indigo.withOpacity(0.05),
            child: Row(
              mainAxisAlignment: MainAxisAlignment.spaceBetween,
              children: [
                Column(
                  crossAxisAlignment: CrossAxisAlignment.start,
                  children: [
                    Text('Physics - Grade 11-B', style: GoogleFonts.poppins(fontWeight: FontWeight.bold)),
                    const Text('Today\'s Session', style: TextStyle(fontSize: 12, color: Colors.grey)),
                  ],
                ),
                Text(
                  '${students.where((s) => s.isPresent).length}/${students.length} Present',
                  style: const TextStyle(color: Colors.indigo, fontWeight: FontWeight.bold),
                ),
              ],
            ),
          ),
          Expanded(
            child: ListView.separated(
              padding: const EdgeInsets.all(10),
              itemCount: students.length,
              separatorBuilder: (_, __) => const Divider(height: 1),
              itemBuilder: (context, index) {
                final student = students[index];
                return ListTile(
                  leading: CircleAvatar(
                    backgroundColor: Colors.indigo[100],
                    child: Text(student.name[0], style: const TextStyle(color: Colors.indigo)),
                  ),
                  title: Text(student.name, style: GoogleFonts.poppins(fontSize: 15)),
                  subtitle: Text('Roll No: ${student.rollNumber}', style: const TextStyle(fontSize: 12)),
                  trailing: Switch(
                    value: student.isPresent,
                    activeColor: Colors.green,
                    onChanged: (val) {
                      teacherProvider.toggleAttendance(index, val);
                    },
                  ),
                );
              },
            ),
          ),
        ],
      ),
    );
  }
}
