import 'package:flutter/material.dart';
import 'package:frontend/api/student_api_service';
//import 'package:frontend/api/student_api_service.dart';
import 'package:frontend/widgets/navigation_drawer.dart';
import 'package:pie_chart/pie_chart.dart';
import 'package:frontend/data/Student.dart';

class StudentPieChartPage extends StatefulWidget {
  const StudentPieChartPage({super.key});

  @override
  State<StudentPieChartPage> createState() => _StudentPieChartPageState();
}

class _StudentPieChartPageState extends State<StudentPieChartPage> {
  final StudentApiService studentApiService = StudentApiService();
  Map<String, double> classCounts = {};
  Map<String, Color> classColors = {};
  Map<String, List<String>> classStudents = {}; //store names by class
  bool isLoading = true;
  String? error;

  @override
  void initState() {
    super.initState();
    fetchStudents();
  }

  Future<void> fetchStudents() async {
    try {
      final List<Student> students = await studentApiService.fetchAllStudents();

      final Map<String, double> counts = {};
      final Map<String, List<String>> studentNamesByClass = {};

      for (var student in students) {
        final className = student.classDetails.className;
        counts[className] = (counts[className] ?? 0) + 1;
        studentNamesByClass.putIfAbsent(className, () => []);
        studentNamesByClass[className]!.add(student.studentName);
      }

      final List<Color> colorList = [
        Colors.blue,
        Colors.red,
        Colors.green,
        Colors.orange,
        Colors.purple,
        Colors.yellow,
        Colors.cyan,
        Colors.pink,
        Colors.teal,
      ];

      final Map<String, Color> colors = {};
      int index = 0;
      counts.keys.forEach((key) {
        colors[key] = colorList[index % colorList.length];
        index++;
      });

      setState(() {
        classCounts = counts;
        classColors = colors;
        classStudents = studentNamesByClass;
        isLoading = false;
      });
    } catch (e) {
      setState(() {
        error = e.toString();
        isLoading = false;
      });
    }
  }

  @override
  Widget build(BuildContext context) {
    if (isLoading) {
      return const Scaffold(
        body: Center(child: CircularProgressIndicator()),
      );
    }

    if (error != null) {
      return Scaffold(
        body: Center(child: Text("Error: $error")),
      );
    }

    return Scaffold(
      drawer: AppNavigationDrawer(),
      appBar: AppBar(title: const Text("Student Count by Class")),
      body: Padding(
        padding: const EdgeInsets.all(16),
        child: Column(
          children: [
            // Pie Chart
            PieChart(
              dataMap: classCounts,
              animationDuration: const Duration(milliseconds: 800),
              chartType: ChartType.disc,
              colorList: classColors.values.toList(),
              chartValuesOptions: const ChartValuesOptions(
                showChartValuesInPercentage: true,
                showChartValues: true,
              ),
              legendOptions: const LegendOptions(showLegends: false),
            ),

            const SizedBox(height: 20),

            // Expandable Cards for Each Class
            Expanded(
              child: ListView(
                children: classCounts.keys.map((className) {
                  return Card(
                    margin: const EdgeInsets.symmetric(vertical: 4),
                    shape: RoundedRectangleBorder(
                      borderRadius: BorderRadius.circular(10),
                    ),
                    elevation: 2,
                    child: ExpansionTile(
                      leading: Container(
                        width: 20,
                        height: 20,
                        decoration: BoxDecoration(
                          color: classColors[className],
                          borderRadius: BorderRadius.circular(5),
                        ),
                      ),
                      title: Text(
                        className,
                        style: const TextStyle(
                            fontWeight: FontWeight.w600, fontSize: 16),
                      ),
                      trailing: Text(
                        "${classCounts[className]!.toInt()} students",
                        style: const TextStyle(fontWeight: FontWeight.w500),
                      ),
                      children: [
                        // 🧑‍🎓 Student Names List
                        Padding(
                          padding: const EdgeInsets.symmetric(horizontal: 16),
                          child: Column(
                            crossAxisAlignment: CrossAxisAlignment.start,
                            children: classStudents[className]!
                                .map((studentName) => ListTile(
                                      leading: const Icon(Icons.person,
                                          color: Colors.grey),
                                      title: Text(studentName),
                                      contentPadding: EdgeInsets.zero,
                                    ))
                                .toList(),
                          ),
                        ),
                      ],
                    ),
                  );
                }).toList(),
              ),
            ),
          ],
        ),
      ),
    );
  }
}










// import 'package:flutter/material.dart';
// import 'package:frontend/api/student_api_service';
// import 'package:frontend/widgets/navigation_drawer.dart';
// import 'package:pie_chart/pie_chart.dart';
// //import 'package:frontend/api/student_api_service.dart';
// import 'package:frontend/data/Student.dart';

// class StudentPieChartPage extends StatefulWidget {
//   const StudentPieChartPage({super.key});

//   @override
//   State<StudentPieChartPage> createState() => _StudentPieChartPageState();
// }

// class _StudentPieChartPageState extends State<StudentPieChartPage> {
//   final StudentApiService studentApiService = StudentApiService();
//   Map<String, double> classCounts = {};
//   Map<String, Color> classColors = {};
//   bool isLoading = true;
//   String? error;

//   @override
//   void initState() {
//     super.initState();
//     fetchStudents();
//   }

//   Future<void> fetchStudents() async {
//     try {
//       final List<Student> students = await studentApiService.fetchAllStudents();

//       // Count students per class
//       final Map<String, double> counts = {};
//       for (var student in students) {
//         final className = student.classDetails.className;
//         counts[className] = (counts[className] ?? 0) + 1;
//       }

//       // Assign colors
//       final List<Color> colorList = [
//         Colors.blue,
//         Colors.red,
//         Colors.green,
//         Colors.orange,
//         Colors.purple,
//         Colors.yellow,
//         Colors.cyan,
//         Colors.pink,
//         Colors.teal,
//       ];

//       final Map<String, Color> colors = {};
//       int index = 0;
//       counts.keys.forEach((key) {
//         colors[key] = colorList[index % colorList.length];
//         index++;
//       });

//       setState(() {
//         classCounts = counts;
//         classColors = colors;
//         isLoading = false;
//       });
//     } catch (e) {
//       setState(() {
//         error = e.toString();
//         isLoading = false;
//       });
//     }
//   }

//   @override
//   Widget build(BuildContext context) {
//     if (isLoading) {
//       return const Scaffold(
//         body: Center(child: CircularProgressIndicator()),
//       );
//     }

//     if (error != null) {
//       return Scaffold(
//         body: Center(child: Text("Error: $error")),
//       );
//     }

//     return Scaffold(
//       drawer: AppNavigationDrawer(),
//       appBar: AppBar(title: const Text("Student Count by Class"),),
//       body: Padding(
//         padding: const EdgeInsets.all(16),
//         child: Column(
//           children: [
//             // Pie chart
//             PieChart(
//               dataMap: classCounts,
//               animationDuration: const Duration(milliseconds: 800),
//               chartType: ChartType.disc,
//               colorList: classColors.values.toList(),
//               chartValuesOptions: const ChartValuesOptions(
//                 showChartValuesInPercentage: true,
//                 showChartValues: true,
//               ),
//               legendOptions: const LegendOptions(
//                 showLegends: false, // we will show a custom legend
//               ),
//             ),
//             const SizedBox(height: 20),
//             // Legend
//             Expanded(
//               child: ListView(
//                 children: classCounts.keys.map((className) {
//                   return Card(
//                     margin: const EdgeInsets.symmetric(vertical: 4),
//                     child: ListTile(
//                       leading: Container(
//                         width: 40,
//                         height: 20,
//                         color: classColors[className],
//                       ),
//                       title: Text(className),
//                       trailing: Text("${classCounts[className]!.toInt()} students"),
//                     ),
//                   );
//                 }).toList(),
//               ),

//             ),
//           ],
//         ),
//       ),
//     );
//   }
// }
