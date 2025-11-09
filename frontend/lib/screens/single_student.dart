import 'package:flutter/material.dart';
import 'package:frontend/api/student_api_service';
import 'package:frontend/data/Student.dart';
import 'package:frontend/screens/edit_student.dart';

class SingleStudent extends StatefulWidget {
  final int studentId;

  const SingleStudent({super.key, required this.studentId});

  @override
  State<SingleStudent> createState() => _SingleStudentState();
}

class _SingleStudentState extends State<SingleStudent> {
  final StudentApiService studentApiService = StudentApiService();
  late Future<Student> studentFuture;

  @override
  void initState() {
    super.initState();
    fetchStudent();
  }

  // Load student details
  void fetchStudent() {
    studentFuture = studentApiService.fetchSingleStudent(widget.studentId);
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        title: const Text("Student Details"),
      ),
      body: FutureBuilder<Student>(
        future: studentFuture,
        builder: (context, snapshot) {
          if (snapshot.connectionState == ConnectionState.waiting) {
            return const Center(child: CircularProgressIndicator());
          } else if (snapshot.hasError) {
            return Center(child: Text("Error: ${snapshot.error}"));
          } else if (!snapshot.hasData) {
            return const Center(child: Text("Student not found"));
          }

          Student student = snapshot.data!;

          return SingleChildScrollView(
            padding: const EdgeInsets.all(16),
            child: Column(
              crossAxisAlignment: CrossAxisAlignment.center,
              children: [
                // Profile photo
                CircleAvatar(
                  radius: 60,
                  backgroundImage: AssetImage("asserts/profile.png"),
                ),
                const SizedBox(height: 16),

                // Student details
                Text(
                  student.studentName,
                  style: const TextStyle(fontSize: 24, fontWeight: FontWeight.bold),
                ),
                const SizedBox(height: 8),
                Text("ID: ${student.studentId}", style: const TextStyle(fontSize: 18)),
                Text("Age: ${student.age}", style: const TextStyle(fontSize: 18)),
                Text("Class: ${student.classDetails.className}", style: const TextStyle(fontSize: 18)),
                const SizedBox(height: 30),

                // Buttons
                Row(
                  mainAxisAlignment: MainAxisAlignment.spaceEvenly,
                  children: [
                    ElevatedButton(
                      onPressed: () async {
                        // Navigate to EditStudent and wait for result
                        final updated = await Navigator.push(
                          context,
                          MaterialPageRoute(
                            builder: (_) => EditStudent(student: student),
                          ),
                        );

                        if (updated == true) {
                          // Refresh the student details **without leaving this screen**
                          setState(() {
                            fetchStudent(); // re-fetch updated student
                          });

                          //Navigator.pop(context, true);

                          // Remove this line if you want to stay on SingleStudent page
                          Navigator.pop(context, true);
                        }
                      },
                      child: const Text("Update"),
                    ),
                    ElevatedButton(
                      onPressed: () async {
                        // Optional: Delete student here
                        final confirmed = await showDialog(
                          context: context,
                          builder: (context) => AlertDialog(
                            title: const Text("Delete Student"),
                            content: const Text("Are you sure you want to delete this student?"),
                            actions: [
                              TextButton(
                                onPressed: () => Navigator.pop(context, false),
                                child: const Text("Cancel"),
                              ),
                              TextButton(
                                onPressed: () => Navigator.pop(context, true),
                                child: const Text("Delete"),
                              ),
                            ],
                          ),
                        );

                        if (confirmed == true) {
                          await studentApiService.deleteStudent(student.studentId!);
                          Navigator.pop(context, true); // Return true to refresh list
                        }
                      },
                      child: const Text("Delete"),
                    ),
                  ],
                ),
              ],
            ),
          );
        },
      ),
    );
  }
}
