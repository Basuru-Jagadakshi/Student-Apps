import 'package:flutter/material.dart';
import 'package:frontend/api/student_api_service';
//import 'package:frontend/api/student_api_service.dart';
import 'package:frontend/data/Student.dart';
import 'package:frontend/screens/add_student.dart';
import 'package:frontend/screens/single_student.dart';
import 'package:frontend/widgets/navigation_drawer.dart';

class AllStudents extends StatefulWidget {
  const AllStudents({super.key});

  @override
  State<AllStudents> createState() => _AllStudentsState();
}

class _AllStudentsState extends State<AllStudents> {
  final StudentApiService studentApiService = StudentApiService();
  List<Student> _students = [];
  List<Student> _filteredStudents = [];
  bool _isLoading = true;
  String _searchQuery = "";

  @override
  void initState() {
    super.initState();
    _fetchStudents();
  }

  Future<void> _fetchStudents() async {
    try {
      List<Student> students = await studentApiService.fetchAllStudents();
      setState(() {
        _students = students;
        _filteredStudents = students;
        _isLoading = false;
      });
    } catch (e) {
      setState(() {
        _isLoading = false;
      });
      debugPrint("Error fetching students: $e");
    }
  }

  void _filterStudents(String query) {
    List<Student> filtered = _students
        .where((student) =>
            student.studentName.toLowerCase().contains(query.toLowerCase()))
        .toList();
    setState(() {
      _filteredStudents = filtered;
      _searchQuery = query;
    });
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      drawer: AppNavigationDrawer(),
      appBar: AppBar(
        title: const Text("All Students"),
      ),
      body: _isLoading
          ? const Center(child: CircularProgressIndicator())
          : Padding(
              padding: const EdgeInsets.all(10),
              child: Column(
                children: [
                  // Search Bar
                  TextField(
                    decoration: InputDecoration(
                      hintText: "Search students by name...",
                      prefixIcon: const Icon(Icons.search),
                      border: OutlineInputBorder(
                        borderRadius: BorderRadius.circular(12),
                      ),
                      contentPadding: const EdgeInsets.symmetric(horizontal: 16),
                    ),
                    onChanged: _filterStudents,
                  ),
                  const SizedBox(height: 10),

                  // Students List
                  Expanded(
                    child: _filteredStudents.isEmpty
                        ? const Center(child: Text("No students found"))
                        : ListView.builder(
                            itemCount: _filteredStudents.length,
                            itemBuilder: (context, index) {
                              Student student = _filteredStudents[index];
                              return Container(
                                margin: const EdgeInsets.only(bottom: 10),
                                decoration: BoxDecoration(
                                  borderRadius: BorderRadius.circular(10),
                                  color: Colors.grey[200],
                                ),
                                child: ListTile(
                                  leading: const CircleAvatar(
                                    radius: 30,
                                    backgroundImage:
                                        AssetImage("asserts/profile.png"),
                                  ),
                                  title: Text(student.studentName),
                                  subtitle:
                                      Text("ID: ${student.studentId ?? '-'}"),
                                  onTap: () async {
                                    final result = await Navigator.push(
                                      context,
                                      MaterialPageRoute(
                                        builder: (context) => SingleStudent(
                                            studentId: student.studentId!),
                                      ),
                                    );

                                    if (result == true) {
                                      _fetchStudents();
                                    }
                                  },
                                ),
                              );
                            },
                          ),
                  ),
                ],
              ),
            ),
      floatingActionButton: FloatingActionButton(
        onPressed: () async {
          final result = await Navigator.push(
            context,
            MaterialPageRoute(builder: (context) => const AddStudent()),
          );

          if (result == true) {
            _fetchStudents();
          }
        },
        child: const Icon(Icons.add),
      ),
    );
  }
}










// import 'package:flutter/material.dart';
// import 'package:frontend/api/student_api_service';
// import 'package:frontend/data/Student.dart';
// import 'package:frontend/screens/add_student.dart';
// import 'package:frontend/screens/single_student.dart';
// import 'package:frontend/widgets/navigation_drawer.dart';

// class AllStudents extends StatefulWidget {
//   const AllStudents({super.key});

//   @override
//   State<AllStudents> createState() => _AllStudentsState();
// }

// class _AllStudentsState extends State<AllStudents> {

//   final StudentApiService studentApiService = StudentApiService();


//   @override
//   Widget build(BuildContext context) {
    
//     return Scaffold(
//       drawer: AppNavigationDrawer(),
//       appBar: AppBar(
//         title: const Text("All Students"),
//       ),
//       body: Padding(
//         padding: const EdgeInsets.all(10),
//         child: FutureBuilder<List<Student>>(
//           future: studentApiService.fetchAllStudents(),
//           builder: (context, snapshot) {
//             if (snapshot.connectionState == ConnectionState.waiting) {
//               return const Center(
//                 child: CircularProgressIndicator(),
//               );
//             } else if (snapshot.hasError) {
//               return Center(
//                 child: Text("Error: ${snapshot.error}"),
//               );
//             } else if (!snapshot.hasData || snapshot.data!.isEmpty) {
//               return const Center(
//                 child: Text("No students found"),
//               );
//             } else {
//               List<Student> students = snapshot.data!;
//               return ListView.builder(
//                 itemCount: students.length,
//                 itemBuilder: (context, index) {
//                   Student student = students[index];
//                   return Container(
//                     margin: const EdgeInsets.only(bottom: 10),
//                     decoration: BoxDecoration(
//                       borderRadius: BorderRadius.circular(10),
//                       color: Colors.grey[200],
//                     ),
//                     child: ListTile(
//                       leading: CircleAvatar(
//                         radius: 30,
//                         backgroundImage: AssetImage("asserts/profile.png"),
//                       ),
//                       title: Text(student.studentName),
//                       subtitle: Text("ID: ${student.studentId}"),
//                       onTap: () async {
//                           // Navigate to SingleStudent and wait for result
//                           final result = await Navigator.push(
//                             context,
//                             MaterialPageRoute(
//                               builder: (context) => SingleStudent(studentId: student.studentId!),
//                             ),
//                           );

//                           //If SingleStudent signals update or delete, refresh the list
//                           if (result == true) {
//                             setState(() {});
//                           }
//                         },

//                     ),
//                   );
//                 },
//               );
//             }
//           },
//         ),
//       ),
//       floatingActionButton: FloatingActionButton(
//         onPressed: () async {
//           // Wait until AddStudent page is popped
//           final result = await Navigator.push(
//             context,
//             MaterialPageRoute(builder: (context) => const AddStudent()),
//           );

//           // If AddStudent completed successfully, refresh the list
//           if (result == true) {
//             setState(() {});
//           }
          
//         },
//         child: const Icon(Icons.add),
//       ),
//     );


//   }
// }