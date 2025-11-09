class ClassModel {
  final int? classId;
  final String className;

  ClassModel({
    this.classId,
    required this.className,
  });

  factory ClassModel.fromJson(Map<String, dynamic> json) {
    return ClassModel(
      classId: json['class_id'],
      className: json['class_name'],
    );
  }

  Map<String, dynamic> toJson() {
    return {
      'class_id': classId,
      'class_name': className,
    };
  }
}
