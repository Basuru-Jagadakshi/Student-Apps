import 'package:flutter/material.dart';
import 'package:frontend/api/class_api_service.dart';
import 'package:frontend/api/student_api_service';
import 'package:frontend/data/Student.dart';
import 'package:frontend/data/ClassModel.dart';

class EditStudent extends StatefulWidget {
  final Student student;
  const EditStudent({super.key, required this.student});

  @override
  State<EditStudent> createState() => _EditStudentState();
}

class _EditStudentState extends State<EditStudent> {
  final _formKey = GlobalKey<FormState>();
  final StudentApiService apiService = StudentApiService();
  final ClassApiService classApiService = ClassApiService();

  late String studentName;
  late int age;
  ClassModel? selectedClass;
  List<ClassModel> classList = [];

  @override
  void initState() {
    super.initState();
    studentName = widget.student.studentName;
    age = widget.student.age;
    selectedClass = widget.student.classDetails;
    fetchClasses();
  }

  void fetchClasses() async {
    try {
      List<ClassModel> classes = await classApiService.fetchAllClasses();
      setState(() {
        classList = classes;
      });
    } catch (error) {
      print("Error fetching classes: $error");
    }
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(title: const Text("Edit Student")),
      body: Padding(
        padding: const EdgeInsets.all(16.0),
        child: classList.isEmpty
            ? const Center(child: CircularProgressIndicator())
            : Form(
                key: _formKey,
                child: SingleChildScrollView(
                  child: Column(
                    children: [
                      TextFormField(
                        initialValue: studentName,
                        decoration: const InputDecoration(labelText: "Student Name"),
                        validator: (value) => value == null || value.isEmpty
                            ? "Please enter student name"
                            : null,
                        onSaved: (value) => studentName = value!,
                      ),
                      const SizedBox(height: 16),
                      TextFormField(
                        initialValue: age.toString(),
                        decoration: const InputDecoration(labelText: "Age"),
                        keyboardType: TextInputType.number,
                        validator: (value) {
                          if (value == null || value.isEmpty) {
                            return "Please enter age";
                          }
                          if (int.tryParse(value) == null) {
                            return "Enter a valid number";
                          }
                          return null;
                        },
                        onSaved: (value) => age = int.parse(value!),
                      ),
                      const SizedBox(height: 16),
                      DropdownButtonFormField<ClassModel>(
                        decoration: const InputDecoration(labelText: "Class"),
                        value: selectedClass != null
                            ? classList.firstWhere(
                                (cls) => cls.classId == selectedClass!.classId,
                                orElse: () => classList.first,
                              )
                            : null,
                        items: classList
                            .map((cls) => DropdownMenuItem<ClassModel>(
                                  value: cls,
                                  child: Text(cls.className),
                                ))
                            .toList(),
                        onChanged: (value) =>
                            setState(() => selectedClass = value),
                        validator: (value) =>
                            value == null ? "Please select a class" : null,
                      ),
                      const SizedBox(height: 24),
                      ElevatedButton(
                        onPressed: () async {
                          if (_formKey.currentState!.validate()) {
                            _formKey.currentState!.save();

                            Student updatedStudent = Student(
                              studentId: widget.student.studentId,
                              studentName: studentName,
                              age: age,
                              classDetails: selectedClass!,
                            );

                            try {
                              await apiService.updateStudent(updatedStudent);
                              Navigator.pop(context, true); // Return true to signal update
                            } catch (error) {
                              print("Error updating student: $error");
                              ScaffoldMessenger.of(context).showSnackBar(
                                const SnackBar(content: Text("Failed to update student")),
                              );
                            }
                          }
                          }
                        ,
                        child: const Text("Update Student"),
                      ),
                    ],
                  ),
                ),
              ),
      ),
    );
  }
}
