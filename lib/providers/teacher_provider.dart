import 'package:flutter/material.dart';
import '../models/user_model.dart';
import '../models/class_model.dart';
import '../models/student_model.dart';

class TeacherProvider with ChangeNotifier {
  UserModel? _user;
  List<ClassModel> _classes = [];
  List<StudentModel> _students = [];

  UserModel? get user => _user;
  List<ClassModel> get classes => _classes;
  List<StudentModel> get students => _students;

  // Set initial user after login
  void setUser(UserModel user) {
    _user = user;
    _loadDummyData(); // Simulate fetching data from API
    notifyListeners();
  }

  // Toggle student attendance locally
  void toggleAttendance(int index, bool value) {
    _students[index].isPresent = value;
    notifyListeners();
  }

  // Load Dummy Data for Teacher workflows
  void _loadDummyData() {
    _classes = [
      ClassModel(id: '1', name: 'Mathematics', grade: 'Grade 10-A', time: '09:00 AM'),
      ClassModel(id: '2', name: 'Physics', grade: 'Grade 11-B', time: '11:00 AM'),
      ClassModel(id: '3', name: 'Chemistry', grade: 'Grade 10-B', time: '01:00 PM'),
    ];

    _students = [
      StudentModel(id: '101', name: 'Arjun Mehta', rollNumber: '1', grade: 'Grade 10-A'),
      StudentModel(id: '102', name: 'Sanya Sharma', rollNumber: '2', grade: 'Grade 10-A'),
      StudentModel(id: '103', name: 'Rohan Das', rollNumber: '3', grade: 'Grade 10-A'),
      StudentModel(id: '104', name: 'Priya Verma', rollNumber: '4', grade: 'Grade 10-A'),
    ];
  }

  // Future API Integration placeholder
  Future<void> saveAttendance() async {
    // Logic to send presentStudentIds to backend
    print('Attendance Saved for ${_students.where((s) => s.isPresent).length} students');
  }

  void logout() {
    _user = null;
    _classes = [];
    _students = [];
    notifyListeners();
  }
}
