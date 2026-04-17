class ClassModel {
  final String id;
  final String name;
  final String grade;
  final String time;

  ClassModel({
    required this.id,
    required this.name,
    required this.grade,
    required this.time,
  });

  factory ClassModel.fromJson(Map<String, dynamic> json) {
    return ClassModel(
      id: json['id'].toString(),
      name: json['name'],
      grade: json['grade'],
      time: json['time'],
    );
  }
}
