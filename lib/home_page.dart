import 'package:flutter/material.dart';
import 'student_entry.dart';
import 'student_data.dart';

class HomePage extends StatefulWidget {
  const HomePage({super.key});

  @override
  State<HomePage> createState() => _HomePageState();
}

class _HomePageState extends State<HomePage> {
  int index = 0;

  final pages = [const StudentEntryPage(), const StudentDataPage()];

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      body: pages[index],
      bottomNavigationBar: BottomNavigationBar(
        currentIndex: index,
        onTap: (i) => setState(() => index = i),
        items: const [
          BottomNavigationBarItem(icon: Icon(Icons.edit), label: "Entry"),
          BottomNavigationBarItem(icon: Icon(Icons.list), label: "Data"),
        ],
      ),
    );
  }
}
