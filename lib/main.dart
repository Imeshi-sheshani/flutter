/*
import 'package:flutter/material.dart';
import 'attendance_page.dart';
import 'tasks_page.dart';

void main() {
  runApp(const MyApp());
}

class MyApp extends StatelessWidget {
  const MyApp({super.key});

  @override
  Widget build(BuildContext context) {
    return MaterialApp(
      title: 'Attendance & Tasks',
      debugShowCheckedModeBanner: false,
      theme: ThemeData(primarySwatch: Colors.blue),
      home: const HomePage(),
    );
  }
}

class HomePage extends StatefulWidget {
  const HomePage({super.key});

  @override
  State<HomePage> createState() => _HomePageState();
}

class _HomePageState extends State<HomePage> {
  int _index = 0;
  bool simulateError = false;

  void _toggleError() {
    setState(() => simulateError = !simulateError);
    if (simulateError) {
      throw Exception("Simulated Save/Load Error!");
    }
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        title: GestureDetector(
          onLongPress: _toggleError,
          child: const Text("Attendance & Tasks"),
        ),
      ),
      body: _index == 0
          ? AttendancePage(simulateError: simulateError)
          : const TasksPage(),
      bottomNavigationBar: BottomNavigationBar(
        currentIndex: _index,
        onTap: (i) => setState(() => _index = i),
        items: const [
          BottomNavigationBarItem(
              icon: Icon(Icons.access_time), label: "Attendance"),
          BottomNavigationBarItem(
              icon: Icon(Icons.task), label: "Tasks"),
        ],
      ),
    );
  }
}
*/
import 'package:flutter/material.dart';
import 'attendance_page.dart';
import 'tasks_page.dart';

void main() {
  runApp(const MyApp());
}

class MyApp extends StatelessWidget {
  const MyApp({super.key});

  @override
  Widget build(BuildContext context) {
    return MaterialApp(
      title: 'Attendance & Tasks',
      debugShowCheckedModeBanner: false,
      theme: ThemeData(primarySwatch: Colors.blue),
      home: const HomePage(),
    );
  }
}

class HomePage extends StatefulWidget {
  const HomePage({super.key});

  @override
  State<HomePage> createState() => _HomePageState();
}

class _HomePageState extends State<HomePage> {
  int _index = 0;
  bool simulateError = false;

  void _toggleError() {
    setState(() => simulateError = !simulateError);
    if (simulateError) {
      throw Exception("Simulated Save/Load Error!");
    }
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        title: GestureDetector(
          onLongPress: _toggleError,
          child: const Text("Attendance & Tasks"),
        ),
      ),
      body: _index == 0
          ? AttendancePage(simulateError: simulateError)
          : const TasksPage(),
      bottomNavigationBar: BottomNavigationBar(
        currentIndex: _index,
        onTap: (i) => setState(() => _index = i),
        items: const [
          BottomNavigationBarItem(icon: Icon(Icons.access_time), label: "Attendance"),
          BottomNavigationBarItem(icon: Icon(Icons.task), label: "Tasks"),
        ],
      ),
    );
  }
}
