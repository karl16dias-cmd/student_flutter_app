import 'package:flutter/material.dart';
import 'student_store.dart';

class StudentEntryPage extends StatelessWidget {
  const StudentEntryPage({super.key});

  @override
  Widget build(BuildContext context) {
    final nameController = TextEditingController();
    final ageController = TextEditingController();
    final rollController = TextEditingController();

    return Scaffold(
      appBar: AppBar(title: const Text("Student Entry")),
      body: Padding(
        padding: const EdgeInsets.all(20),
        child: Column(
          children: [
            TextField(
              controller: nameController,
              decoration: const InputDecoration(labelText: "Name"),
            ),
            TextField(
              controller: ageController,
              decoration: const InputDecoration(labelText: "Age"),
            ),
            TextField(
              controller: rollController,
              decoration: const InputDecoration(labelText: "Roll No"),
            ),
            ElevatedButton(
              onPressed: () {
                StudentStore.addStudent(
                  nameController.text,
                  ageController.text,
                  rollController.text,
                );
              },
              child: const Text("Save"),
            ),
          ],
        ),
      ),
    );
  }
}
