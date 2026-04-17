import 'package:http/http.dart' as http;
import 'dart:convert';
import 'package:edugenie/utils/api_endpoints.dart';
import 'package:edugenie/models/student_model.dart';
import 'package:edugenie/models/attendance_model.dart';

class StudentService {
  // 1. Fetch Students for Attendance Marking
  Future<List<StudentModel>> fetchStudentsByClass(String classId) async {
    try {
      final response = await http.get(
        Uri.parse('${ApiEndpoints.baseUrl}/teacher/students/$classId'),
      );

      if (response.statusCode == 200) {
        final List data = jsonDecode(response.body)['students'];
        return data.map((json) => StudentModel.fromJson(json)).toList();
      }
      return [];
    } catch (e) {
      print('Error fetching students: $e');
      return [];
    }
  }

  // 2. Submit Attendance to Backend
  Future<bool> submitAttendance(AttendanceModel attendance) async {
    try {
      final response = await http.post(
        Uri.parse('${ApiEndpoints.baseUrl}/teacher/attendance'),
        headers: {'Content-Type': 'application/json'},
        body: jsonEncode(attendance.toJson()),
      );
      return response.statusCode == 201;
    } catch (e) {
      return false;
    }
  }

  // 3. Get Personal Attendance Stats (for Student Role)
  Future<Map<String, dynamic>> getPersonalStats(String userId) async {
    try {
      final response = await http.get(
        Uri.parse('${ApiEndpoints.baseUrl}/student/attendance/$userId'),
      );
      if (response.statusCode == 200) {
        return jsonDecode(response.body)['stats'];
      }
      return {'percentage': 0, 'total': 0};
    } catch (e) {
      return {'percentage': 0, 'total': 0};
    }
  }
}
