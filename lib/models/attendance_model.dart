class AttendanceModel {
  final String date;
  final String classId;
  final List<String> presentStudentIds;

  AttendanceModel({
    required this.date,
    required this.classId,
    required this.presentStudentIds,
  });

  Map<String, dynamic> toJson() {
    return {
      'date': date,
      'classId': classId,
      'presentStudentIds': presentStudentIds,
    };
  }
}
