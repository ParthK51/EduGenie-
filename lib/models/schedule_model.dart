class ScheduleModel {
  final String id;
  final String classId;
  final String teacherId;
  final String subject;
  final String day; // e.g. Monday
  final String startTime;
  final String endTime;

  ScheduleModel({
    required this.id,
    required this.classId,
    required this.teacherId,
    required this.subject,
    required this.day,
    required this.startTime,
    required this.endTime,
  });

  factory ScheduleModel.fromJson(Map<String, dynamic> json) {
    return ScheduleModel(
      id: json['id'].toString(),
      classId: json['classId'].toString(),
      teacherId: json['teacherId'].toString(),
      subject: json['subject'],
      day: json['day'],
      startTime: json['startTime'],
      endTime: json['endTime'],
    );
  }

  Map<String, dynamic> toJson() {
    return {
      'id': id,
      'classId': classId,
      'teacherId': teacherId,
      'subject': subject,
      'day': day,
      'startTime': startTime,
      'endTime': endTime,
    };
  }
}
