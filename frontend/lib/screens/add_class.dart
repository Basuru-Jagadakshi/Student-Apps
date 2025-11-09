import 'package:flutter/material.dart';
import 'package:frontend/api/class_api_service.dart';
import 'package:frontend/data/ClassModel.dart';
// import 'package:test_app/api/class_api_service.dart';
// import 'package:test_app/models/class_model.dart';

class AddClass extends StatefulWidget {
  const AddClass({super.key});

  @override
  State<AddClass> createState() => _AddClassState();
}

class _AddClassState extends State<AddClass> {
  final _formKey = GlobalKey<FormState>();
  final TextEditingController _nameController = TextEditingController();
  final ClassApiService classApiService = ClassApiService();

  Future<void> _saveClass() async {
    if (_formKey.currentState!.validate()) {
      final newClass = ClassModel(classId: 0, className: _nameController.text);
      await classApiService.addClass(newClass);
      Navigator.pop(context, true);
    }
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(title: const Text("Add Class")),
      body: Padding(
        padding: const EdgeInsets.all(16),
        child: Form(
          key: _formKey,
          child: Column(
            children: [
              TextFormField(
                controller: _nameController,
                decoration: const InputDecoration(
                  labelText: "Class Name",
                  border: OutlineInputBorder(),
                ),
                validator: (value) =>
                    value == null || value.isEmpty ? "Enter class name" : null,
              ),
              const SizedBox(height: 20),
              ElevatedButton(
                onPressed: _saveClass,
                child: const Text("Save"),
              ),
            ],
          ),
        ),
      ),
    );
  }
}
