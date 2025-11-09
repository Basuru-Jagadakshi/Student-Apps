import 'package:frontend/data/ClassModel.dart';

class Student {
  final int? studentId;
  final String studentName;
  final int age;
  final ClassModel classDetails;

  Student({
    this.studentId,
    required this.studentName,
    required this.age,
    required this.classDetails,
  });

  factory Student.fromJson(Map<String, dynamic> json) {
  return Student(
    studentId: json['student_id'],
    studentName: json['student_name'],
    age: json['age'],
    classDetails: json['class_details'] != null
        ? ClassModel.fromJson(json['class_details'])
        : ClassModel(classId: json['class_id'], className: ''), // fallback
  );
}

    Map<String, dynamic> toJson() {
    return {
      "student_name": studentName,
      "age": age,
      "class_id": classDetails.classId,
    };
  }


   Map<String, dynamic> toJsonForUpdate() {
    return {
      "student_id": studentId,
      "student_name": studentName,
      "age": age,
      "class_id": classDetails.classId,
    };
  }
}