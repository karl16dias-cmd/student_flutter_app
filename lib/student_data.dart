import 'package:flutter/material.dart';
import 'student_store.dart';

class StudentDataPage extends StatelessWidget {
  const StudentDataPage({super.key});

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(title: const Text("Student Data")),
      body: ListView.builder(
        itemCount: StudentStore.students.length,
        itemBuilder: (context, index) {
          final s = StudentStore.students[index];
          return ListTile(
            title: Text(s['name']!),
            subtitle: Text("Age: ${s['age']}  Roll: ${s['roll']}"),
          );
        },
      ),
    );
  }
}
