import 'package:flutter/material.dart';
import 'package:google_fonts/google_fonts.dart';

class TeacherAIAnalysisScreen extends StatelessWidget {
  const TeacherAIAnalysisScreen({super.key});

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: const Color(0xFFF0FDF4), // Light green tint
      appBar: AppBar(
        title: Text('Classroom AI Insights', style: GoogleFonts.poppins(fontWeight: FontWeight.bold)),
        elevation: 0,
        backgroundColor: Colors.white,
        foregroundColor: Colors.teal[800],
      ),
      body: SingleChildScrollView(
        padding: const EdgeInsets.all(20),
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            _buildSimulationBanner(),
            const SizedBox(height: 25),
            Text(
              'Weekly Class Performance',
              style: GoogleFonts.poppins(fontSize: 18, fontWeight: FontWeight.bold),
            ),
            const SizedBox(height: 15),
            _buildMetricTile('Class Attendance', '92%', Icons.people, Colors.teal),
            _buildMetricTile('Subject Mastery', 'B+', Icons.menu_book, Colors.blue),
            const SizedBox(height: 30),
            _buildAIGeneratedSection('Suggested Lesson Plan: Advanced Math', [
              'Focus: Integration by Parts basics.',
              'Activity: Interactive quiz on previous homework.',
              'Objective: 80% class comprehension of initial formulas.'
            ]),
            const SizedBox(height: 20),
            _buildAIGeneratedSection('Top Improvement Areas', [
              'Section B is struggling with Science definitions.',
              'Schedule a lab session for practical demonstration.'
            ]),
          ],
        ),
      ),
    );
  }

  Widget _buildSimulationBanner() {
    return Container(
      padding: const EdgeInsets.all(15),
      decoration: BoxDecoration(
        color: Colors.teal.withOpacity(0.1),
        borderRadius: BorderRadius.circular(12),
        border: Border.all(color: Colors.teal.withOpacity(0.3)),
      ),
      child: Row(
        children: [
          Icon(Icons.auto_awesome, color: Colors.teal[800], size: 20),
          const SizedBox(width: 10),
          const Expanded(child: Text('AI SIMULATION: Showing classroom health patterns.', style: TextStyle(color: Colors.teal, fontWeight: FontWeight.bold, fontSize: 12))),
        ],
      ),
    );
  }

  Widget _buildMetricTile(String label, String value, IconData icon, Color color) {
    return Container(
      margin: const EdgeInsets.only(bottom: 12),
      padding: const EdgeInsets.all(15),
      decoration: BoxDecoration(color: Colors.white, borderRadius: BorderRadius.circular(15), border: Border.all(color: Colors.grey[200]!)),
      child: Row(
        mainAxisAlignment: MainAxisAlignment.spaceBetween,
        children: [
          Row(
            children: [
              Icon(icon, color: color, size: 20),
              const SizedBox(width: 15),
              Text(label, style: const TextStyle(fontWeight: FontWeight.w500)),
            ],
          ),
          Text(value, style: GoogleFonts.poppins(fontWeight: FontWeight.bold, color: color, fontSize: 16)),
        ],
      ),
    );
  }

  Widget _buildAIGeneratedSection(String title, List<String> items) {
    return Container(
      width: double.infinity,
      padding: const EdgeInsets.all(20),
      decoration: BoxDecoration(
        color: Colors.white,
        borderRadius: BorderRadius.circular(20),
        border: Border.all(color: Colors.teal.withOpacity(0.1)),
      ),
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          Text(title, style: GoogleFonts.poppins(fontSize: 15, fontWeight: FontWeight.bold, color: Colors.teal[800])),
          const Divider(height: 25),
          ...items.map((item) => Padding(
                padding: const EdgeInsets.only(bottom: 10.0),
                child: Row(
                  crossAxisAlignment: CrossAxisAlignment.start,
                  children: [
                    const Icon(Icons.bolt, size: 16, color: Colors.amber),
                    const SizedBox(width: 10),
                    Expanded(child: Text(item, style: const TextStyle(fontSize: 13, color: Colors.black87))),
                  ],
                ),
              )),
        ],
      ),
    );
  }
}
