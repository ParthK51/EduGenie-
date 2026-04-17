import 'package:flutter/material.dart';
import 'package:google_fonts/google_fonts.dart';

class AIAnalysisScreen extends StatelessWidget {
  final String userId;
  const AIAnalysisScreen({super.key, required this.userId});

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: const Color(0xFFF8FAFC),
      appBar: AppBar(
        title: Text('AI Mentor Analysis', style: GoogleFonts.poppins(fontWeight: FontWeight.bold)),
        elevation: 0,
        backgroundColor: Colors.white,
        foregroundColor: Colors.indigo,
      ),
      body: SingleChildScrollView(
        padding: const EdgeInsets.all(20),
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            _buildSimulationBanner(),
            const SizedBox(height: 25),
            _buildSection('Highlights', [
              'Excellent consistency in Programming (78/100).',
              'Strong participation in practical laboratory sessions.'
            ], Colors.green),
            const SizedBox(height: 20),
            _buildSection('Concerns', [
              'Attendance is currently at 65%, which is below the 75% threshold.',
              'Logical deduction in Mathematics needs focused practice.'
            ], Colors.red),
            const SizedBox(height: 20),
            _buildSection('7-Day Action Plan', [
              'Day 1-2: Review Algebra fundamentals for 2 hours daily.',
              'Day 3-5: Attend all scheduled lectures to improve attendance.',
              'Day 6-7: Take a mock test in Science to gauge improvement.'
            ], Colors.indigo),
            const SizedBox(height: 30),
            _buildQuoteCard(),
          ],
        ),
      ),
    );
  }

  Widget _buildSimulationBanner() {
    return Container(
      padding: const EdgeInsets.all(15),
      decoration: BoxDecoration(
        color: Colors.orange.withOpacity(0.1),
        borderRadius: BorderRadius.circular(12),
        border: Border.all(color: Colors.orange.withOpacity(0.3)),
      ),
      child: const Row(
        children: [
          Icon(Icons.info_outline, color: Colors.orange, size: 20),
          SizedBox(width: 10),
          Expanded(child: Text('SIMULATION MODE: Showing static insights.', style: TextStyle(color: Colors.orange, fontWeight: FontWeight.bold, fontSize: 12))),
        ],
      ),
    );
  }

  Widget _buildSection(String title, List<String> items, Color color) {
    return Container(
      width: double.infinity,
      padding: const EdgeInsets.all(20),
      decoration: BoxDecoration(
        color: Colors.white,
        borderRadius: BorderRadius.circular(20),
        boxShadow: [BoxShadow(color: color.withOpacity(0.05), blurRadius: 10)],
      ),
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          Text(title, style: GoogleFonts.poppins(fontSize: 16, fontWeight: FontWeight.bold, color: color)),
          const SizedBox(height: 10),
          ...items.map((item) => Padding(
                padding: const EdgeInsets.only(bottom: 8.0),
                child: Row(
                  crossAxisAlignment: CrossAxisAlignment.start,
                  children: [
                    Icon(Icons.check_circle_outline, size: 16, color: color),
                    const SizedBox(width: 10),
                    Expanded(child: Text(item, style: const TextStyle(fontSize: 14))),
                  ],
                ),
              )),
        ],
      ),
    );
  }

  Widget _buildQuoteCard() {
    return Center(
      child: Text(
        '"Success is the sum of small efforts, repeated day in and day out."',
        textAlign: TextAlign.center,
        style: GoogleFonts.poppins(fontStyle: FontStyle.italic, color: Colors.grey[600], fontSize: 13),
      ),
    );
  }
}
