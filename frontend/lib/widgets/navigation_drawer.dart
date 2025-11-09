import 'package:flutter/material.dart';
import 'package:frontend/screens/all_classes.dart';
import 'package:frontend/screens/all_students.dart';
import 'package:frontend/main.dart';
import 'package:frontend/screens/analyzer.dart';

class AppNavigationDrawer  extends StatelessWidget {
  const AppNavigationDrawer ({super.key});

  @override
  Widget build(BuildContext context) => Drawer(
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.stretch,
          children: <Widget>[
            buildHeader(context),
            buildMenuItems(context),
          ],
        ),
      );

  Widget buildHeader(BuildContext context) => Container(
        padding: const EdgeInsets.all(30),
        color: const Color.fromARGB(255, 242, 195, 250),
        child: const Text(
          "Menu",
          style: TextStyle(color: Colors.white, fontSize: 24),
        ),
      );

  Widget buildMenuItems(BuildContext context) => Column(
        children: [
          ListTile(
            leading: const Icon(Icons.class_),
            title: const Text("Analysis"),
            onTap: () {
              Navigator.push(
                context,
                MaterialPageRoute(builder: (context) => const StudentPieChartPage()),
              );
            },
          ),
          ListTile(
            leading: const Icon(Icons.person),
            title: const Text("Students"),
            onTap: () {
              Navigator.push(
                context,
                MaterialPageRoute(builder: (context) => const AllStudents()),
              );
            },
          ),
          ListTile(
            leading: const Icon(Icons.class_),
            title: const Text("Classes"),
            onTap: () {
              Navigator.push(
                context,
                MaterialPageRoute(builder: (context) => const AllClasses()),
              );
            },
          ),
        ],
      );
}
