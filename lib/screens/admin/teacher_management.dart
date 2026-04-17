import 'package:flutter/material.dart';
import 'package:google_fonts/google_fonts.dart';
import '../../widgets/edu_textfield.dart';

class TeacherManagementScreen extends StatefulWidget {
  const TeacherManagementScreen({super.key});

  @override
  State<TeacherManagementScreen> createState() => _TeacherManagementScreenState();
}

class _TeacherManagementScreenState extends State<TeacherManagementScreen> {
  final List<Map<String, String>> _teachers = [
    {'name': 'Dr. Sarah Smith', 'email': 'sarah.s@edugenie.com', 'subject': 'Mathematics'},
    {'name': 'Prof. James Bond', 'email': 'j.bond@edugenie.com', 'subject': 'Physics'},
    {'name': 'Ms. Elena Gilbert', 'email': 'elena@edugenie.com', 'subject': 'English'},
  ];

  void _showAddTeacherDialog() {
    final nameController = TextEditingController();
    final emailController = TextEditingController();
    final subjectController = TextEditingController();
    final passwordController = TextEditingController();

    showModalBottomSheet(
      context: context,
      isScrollControlled: true,
      shape: const RoundedRectangleBorder(borderRadius: BorderRadius.vertical(top: Radius.circular(25))),
      builder: (context) => Padding(
        padding: EdgeInsets.only(bottom: MediaQuery.of(context).viewInsets.bottom, left: 20, right: 20, top: 20),
        child: SingleChildScrollView(
          child: Column(
            mainAxisSize: MainAxisSize.min,
            crossAxisAlignment: CrossAxisAlignment.start,
            children: [
              Text('Add New Teacher', style: GoogleFonts.poppins(fontSize: 20, fontWeight: FontWeight.bold, color: Colors.teal)),
              const SizedBox(height: 20),
              EduTextField(label: 'Full Name', hint: 'e.g. John Doe', icon: Icons.person_outline, controller: nameController),
              const SizedBox(height: 15),
              EduTextField(label: 'Email Address', hint: 'e.g. john@school.com', icon: Icons.email_outlined, controller: emailController),
              const SizedBox(height: 15),
              EduTextField(label: 'Primary Subject', hint: 'e.g. Science', icon: Icons.book_outlined, controller: subjectController),
              const SizedBox(height: 15),
              EduTextField(label: 'Temp Password', hint: '••••••••', icon: Icons.lock_outline, isPassword: true, controller: passwordController),
              const SizedBox(height: 30),
              SizedBox(
                width: double.infinity,
                height: 55,
                child: ElevatedButton(
                  onPressed: () {
                    setState(() {
                      _teachers.add({
                        'name': nameController.text,
                        'email': emailController.text,
                        'subject': subjectController.text,
                      });
                    });
                    Navigator.pop(context);
                  },
                  style: ElevatedButton.styleFrom(backgroundColor: Colors.teal, shape: RoundedRectangleBorder(borderRadius: BorderRadius.circular(15))),
                  child: Text('Register Teacher', style: GoogleFonts.poppins(color: Colors.white, fontWeight: FontWeight.bold)),
                ),
              ),
              const SizedBox(height: 20),
            ],
          ),
        ),
      ),
    );
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        title: Text('Manage Teachers', style: GoogleFonts.poppins(fontWeight: FontWeight.bold)),
        elevation: 0,
        backgroundColor: Colors.white,
        foregroundColor: Colors.teal,
      ),
      body: ListView.builder(
        padding: const EdgeInsets.all(20),
        itemCount: _teachers.length,
        itemBuilder: (context, index) {
          final teacher = _teachers[index];
          return Card(
            elevation: 0,
            color: Colors.teal.withOpacity(0.05),
            margin: const EdgeInsets.only(bottom: 15),
            shape: RoundedRectangleBorder(borderRadius: BorderRadius.circular(15)),
            child: ListTile(
              leading: CircleAvatar(backgroundColor: Colors.teal, child: const Icon(Icons.person, color: Colors.white)),
              title: Text(teacher['name']!, style: const TextStyle(fontWeight: FontWeight.bold)),
              subtitle: Text('${teacher['subject']} | ${teacher['email']}'),
              trailing: IconButton(icon: const Icon(Icons.more_vert), onPressed: () {}),
            ),
          );
        },
      ),
      floatingActionButton: FloatingActionButton(
        onPressed: _showAddTeacherDialog,
        backgroundColor: Colors.teal,
        child: const Icon(Icons.add, color: Colors.white),
      ),
    );
  }
}
