import 'package:flutter/material.dart';
import 'package:google_fonts/google_fonts.dart';

class StudentAssignmentsScreen extends StatelessWidget {
  const StudentAssignmentsScreen({super.key});

  @override
  Widget build(BuildContext context) {
    final assignments = [
      {'title': 'Calculus HW 1', 'subject': 'Mathematics', 'due': 'Tomorrow', 'status': 'Pending'},
      {'title': 'Newton Laws Report', 'subject': 'Physics', 'due': '25 Oct', 'status': 'Pending'},
      {'title': 'Binary Search Tree', 'subject': 'Computer Science', 'due': '28 Oct', 'status': 'Submitted'},
      {'title': 'Organic Chemistry', 'subject': 'Chemistry', 'due': 'Done', 'status': 'Graded'},
    ];

    return Scaffold(
      backgroundColor: Colors.white,
      appBar: AppBar(
        title: Text('My Assignments', style: GoogleFonts.poppins(fontWeight: FontWeight.bold)),
        elevation: 0,
        backgroundColor: Colors.white,
        foregroundColor: Colors.orange[800],
      ),
      body: ListView.builder(
        padding: const EdgeInsets.all(20),
        itemCount: assignments.length,
        itemBuilder: (context, index) {
          final item = assignments[index];
          final isDone = item['status'] == 'Submitted' || item['status'] == 'Graded';

          return Container(
            margin: const EdgeInsets.only(bottom: 15),
            padding: const EdgeInsets.all(20),
            decoration: BoxDecoration(
              color: Colors.white,
              borderRadius: BorderRadius.circular(15),
              border: Border.all(color: Colors.grey[200]!),
              boxShadow: [
                BoxShadow(color: Colors.black.withOpacity(0.02), blurRadius: 10, offset: const Offset(0, 5)),
              ],
            ),
            child: Column(
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                Row(
                  mainAxisAlignment: MainAxisAlignment.spaceBetween,
                  children: [
                    Text(
                      item['subject']!,
                      style: GoogleFonts.poppins(fontSize: 12, color: Colors.indigo, fontWeight: FontWeight.bold),
                    ),
                    _buildStatusBadge(item['status']!),
                  ],
                ),
                const SizedBox(height: 10),
                Text(
                  item['title']!,
                  style: GoogleFonts.poppins(fontSize: 16, fontWeight: FontWeight.bold),
                ),
                const SizedBox(height: 15),
                Row(
                  children: [
                    const Icon(Icons.calendar_month_outlined, size: 14, color: Colors.grey),
                    const SizedBox(width: 5),
                    Text('Due: ${item['due']}', style: const TextStyle(fontSize: 12, color: Colors.grey)),
                    const Spacer(),
                    if (!isDone)
                      TextButton(
                        onPressed: () {},
                        child: const Text('Submit Now', style: TextStyle(fontWeight: FontWeight.bold)),
                      )
                    else
                      const Icon(Icons.check_circle_outline_rounded, color: Colors.green, size: 20),
                  ],
                ),
              ],
            ),
          );
        },
      ),
    );
  }

  Widget _buildStatusBadge(String status) {
    Color color;
    switch (status) {
      case 'Pending': color = Colors.orange; break;
      case 'Submitted': color = Colors.blue; break;
      case 'Graded': color = Colors.green; break;
      default: color = Colors.grey;
    }

    return Container(
      padding: const EdgeInsets.symmetric(horizontal: 10, vertical: 4),
      decoration: BoxDecoration(color: color.withOpacity(0.1), borderRadius: BorderRadius.circular(10)),
      child: Text(
        status,
        style: TextStyle(color: color, fontSize: 10, fontWeight: FontWeight.bold),
      ),
    );
  }
}
