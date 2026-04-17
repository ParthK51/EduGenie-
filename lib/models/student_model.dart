class StudentModel {
  final String id;
  final String name;
  final String rollNumber;
  final String? grade;
  bool isPresent; 

  StudentModel({
    required this.id,
    required this.name,
    required this.rollNumber,
    this.grade,
    this.isPresent = true,
  });

  factory StudentModel.fromJson(Map<String, dynamic> json) {
    return StudentModel(
      id: json['id'].toString(),
      // Flexible mapping for 'student_name' (from JOIN) or 'name' (from direct table)
      name: json['student_name'] ?? json['name'] ?? 'Unknown',
      rollNumber: json['roll_number'] ?? json['rollNumber'] ?? 'N/A',
      grade: json['class_name'] ?? json['grade'],
    );
  }
}
