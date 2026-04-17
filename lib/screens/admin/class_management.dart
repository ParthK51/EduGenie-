import 'package:flutter/material.dart';
import 'package:google_fonts/google_fonts.dart';

class ClassManagementScreen extends StatefulWidget {
  const ClassManagementScreen({super.key});

  @override
  State<ClassManagementScreen> createState() => _ClassManagementScreenState();
}

class _ClassManagementScreenState extends State<ClassManagementScreen> {
  final List<Map<String, String>> _classes = [
    {'name': 'Grade 10-A', 'teacher': 'Dr. Sarah Smith', 'students': '32'},
    {'name': 'Grade 11-B', 'teacher': 'Prof. James Bond', 'students': '28'},
  ];

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        title: Text('Manage Classes', style: GoogleFonts.poppins(fontWeight: FontWeight.bold)),
        elevation: 0,
        backgroundColor: Colors.white,
        foregroundColor: Colors.orange[800],
      ),
      body: ListView.builder(
        padding: const EdgeInsets.all(20),
        itemCount: _classes.length,
        itemBuilder: (context, index) {
          final cls = _classes[index];
          return Container(
            margin: const EdgeInsets.only(bottom: 15),
            padding: const EdgeInsets.all(20),
            decoration: BoxDecoration(
              color: Colors.orange.withOpacity(0.05),
              borderRadius: BorderRadius.circular(15),
              border: Border.all(color: Colors.orange.withOpacity(0.1)),
            ),
            child: Column(
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                Row(
                  mainAxisAlignment: MainAxisAlignment.spaceBetween,
                  children: [
                    Text(cls['name']!, style: GoogleFonts.poppins(fontSize: 18, fontWeight: FontWeight.bold, color: Colors.orange[800])),
                    const Icon(Icons.class_rounded, color: Colors.orange),
                  ],
                ),
                const SizedBox(height: 10),
                Text('Class Teacher: ${cls['teacher']}', style: const TextStyle(fontWeight: FontWeight.w500)),
                Text('Total Students: ${cls['students']}', style: const TextStyle(color: Colors.grey)),
              ],
            ),
          );
        },
      ),
      floatingActionButton: FloatingActionButton(
        onPressed: () {},
        backgroundColor: Colors.orange[800],
        child: const Icon(Icons.add, color: Colors.white),
      ),
    );
  }
}
