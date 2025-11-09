import 'package:flutter/material.dart';
import 'package:frontend/api/class_api_service.dart';
import 'package:frontend/data/ClassModel.dart';
// import 'package:test_app/api/class_api_service.dart';
// import 'package:test_app/models/class_model.dart';

class EditClass extends StatefulWidget {
  final ClassModel classModel;
  const EditClass({super.key, required this.classModel});

  @override
  State<EditClass> createState() => _EditClassState();
}

class _EditClassState extends State<EditClass> {
  final _formKey = GlobalKey<FormState>();
  late TextEditingController _nameController;
  final ClassApiService classApiService = ClassApiService();

  @override
  void initState() {
    super.initState();
    _nameController = TextEditingController(text: widget.classModel.className);
  }

  Future<void> _updateClass() async {
    if (_formKey.currentState!.validate()) {
      final updated = ClassModel(
        classId: widget.classModel.classId,
        className: _nameController.text,
      );
      await classApiService.updateClass(updated);
      Navigator.pop(context, true);
    }
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(title: const Text("Edit Class")),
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
                onPressed: _updateClass,
                child: const Text("Update"),
              ),
            ],
          ),
        ),
      ),
    );
  }
}
