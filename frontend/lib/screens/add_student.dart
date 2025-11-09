import 'package:flutter/material.dart';
import 'package:frontend/api/class_api_service.dart';
import 'package:frontend/api/student_api_service';
import 'package:frontend/data/Student.dart';
import 'package:frontend/data/ClassModel.dart';

class AddStudent extends StatefulWidget {
  const AddStudent({super.key});

  @override
  State<AddStudent> createState() => _AddStudentState();
}

class _AddStudentState extends State<AddStudent> {
  final _formKey = GlobalKey<FormState>();
  final StudentApiService apiService = StudentApiService();
  final ClassApiService classApiService = ClassApiService();

  String studentName = '';
  int age = 0;
  ClassModel? selectedClass;

  List<ClassModel> classList = [];

  @override
  void initState() {
    super.initState();
    fetchClasses();
  }

  // Fetch existing classes from API
  void fetchClasses() async {
    try {
      List<ClassModel> classes = await classApiService.fetchAllClasses(); // implement fetchAllClasses in api
      setState(() {
        classList = classes;
        if (classList.isNotEmpty) selectedClass = classList[0];
      });
    } catch (error) {
      print("Error fetching classes: $error");
    }
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(title: const Text("Add Student")),
      body: Padding(
        padding: const EdgeInsets.all(16),
        child: Form(
          key: _formKey,
          child: Column(
            children: [
              // Student Name
              TextFormField(
                decoration: const InputDecoration(labelText: 'Student Name'),
                validator: (value) =>
                    value == null || value.isEmpty ? 'Enter student name' : null,
                onSaved: (value) => studentName = value!,
              ),

              // Age
              TextFormField(
                decoration: const InputDecoration(labelText: 'Age'),
                keyboardType: TextInputType.number,
                validator: (value) {
                  if (value == null || value.isEmpty) return 'Enter age';
                  if (int.tryParse(value) == null) return 'Enter a valid number';
                  return null;
                },
                onSaved: (value) => age = int.parse(value!),
              ),

              const SizedBox(height: 16),

              // Class dropdown
              DropdownButtonFormField<ClassModel>(
                decoration: const InputDecoration(labelText: 'Class'),
                value: selectedClass,
                items: classList.map((cls) {
                  return DropdownMenuItem<ClassModel>(
                    value: cls,
                    child: Text(cls.className),
                  );
                }).toList(),
                onChanged: (value) => setState(() => selectedClass = value),
                validator: (value) => value == null ? 'Select a class' : null,
              ),

              const SizedBox(height: 16),

              ElevatedButton(
                onPressed: () async {
                  if (_formKey.currentState!.validate()) {
                    _formKey.currentState!.save();

                    if (selectedClass == null) return;

                    // Create Student object
                    Student newStudent = Student(
                      studentName: studentName,
                      age: age,
                      classDetails: selectedClass!,
                    );

                    try {
                      await apiService.addStudent(newStudent);
                      Navigator.pop(context, true); 
                    } catch (error) {
                      print("Error adding student: $error");
                      ScaffoldMessenger.of(context).showSnackBar(
                        const SnackBar(content: Text("Failed to add student")),
                      );
                    }
                  }
                },
                child: const Text("Add Student"),
              ),
            ],
          ),
        ),
      ),
    );
  }
}
