import 'package:flutter/material.dart';
import 'package:shared_preferences/shared_preferences.dart';
import 'dart:convert';

class AttendancePage extends StatefulWidget {
  final bool simulateError;
  const AttendancePage({super.key, required this.simulateError});

  @override
  State<AttendancePage> createState() => _AttendancePageState();
}

class _AttendancePageState extends State<AttendancePage> {
  String? name;
  Map<String, dynamic>? todayRecord;

  @override
  void initState() {
    super.initState();
    _loadData();
  }

  Future<void> _loadData() async {
    try {
      final prefs = await SharedPreferences.getInstance();
      name = prefs.getString("employeeName");
      final rec = prefs.getString("todayRecord");
      if (rec != null) todayRecord = jsonDecode(rec);
      setState(() {});
    } catch (e) {
      _showError("Failed to load data");
    }
  }

  Future<void> _saveRecord() async {
    try {
      if (widget.simulateError) throw Exception("Simulated error");
      final prefs = await SharedPreferences.getInstance();
      await prefs.setString("todayRecord", jsonEncode(todayRecord));
    } catch (e) {
      _showError("Failed to save record");
    }
  }

  void _setName() async {
    final controller = TextEditingController();
    await showDialog(
      context: context,
      builder: (_) => AlertDialog(
        title: const Text("Enter Name"),
        content: TextField(controller: controller),
        actions: [
          TextButton(
              onPressed: () {
                Navigator.pop(context);
              },
              child: const Text("Cancel")),
          TextButton(
              onPressed: () async {
                final prefs = await SharedPreferences.getInstance();
                await prefs.setString("employeeName", controller.text);
                setState(() => name = controller.text);
                Navigator.pop(context);
              },
              child: const Text("Save")),
        ],
      ),
    );
  }

  void _checkIn() {
    final now = DateTime.now();
    todayRecord = {
      "date": "${now.month}/${now.day}/${now.year}",
      "day": ["Sun","Mon","Tue","Wed","Thu","Fri","Sat"][now.weekday % 7],
      "checkIn": "${now.hour}:${now.minute.toString().padLeft(2,'0')}",
      "checkOut": todayRecord?["checkOut"],
    };
    _saveRecord();
    setState(() {});
  }

  void _checkOut() {
    if (todayRecord == null) return;
    final now = DateTime.now();
    todayRecord?["checkOut"] = "${now.hour}:${now.minute.toString().padLeft(2,'0')}";
    _saveRecord();
    setState(() {});
  }

  String _attendanceStatus() {
    if (todayRecord == null) return "Absent";
    if (todayRecord?["checkIn"] != null && todayRecord?["checkOut"] != null) {
      return "Present";
    }
    return "Incomplete";
  }

  void _showError(String msg) {
    ScaffoldMessenger.of(context).showSnackBar(SnackBar(content: Text(msg)));
  }

  @override
  Widget build(BuildContext context) {
    return Center(
      child: Column(mainAxisAlignment: MainAxisAlignment.center, children: [
        if (name == null)
          ElevatedButton(onPressed: _setName, child: const Text("Set Name"))
        else
          Text("Hello, $name", style: const TextStyle(fontSize: 20)),
        const SizedBox(height: 20),
        ElevatedButton(onPressed: _checkIn, child: const Text("Check In")),
        ElevatedButton(onPressed: _checkOut, child: const Text("Check Out")),
        const SizedBox(height: 20),
        if (todayRecord != null) ...[
          Text("Date: ${todayRecord?["date"]}"),
          Text("Day: ${todayRecord?["day"]}"),
          Text("Check In: ${todayRecord?["checkIn"] ?? "-"}"),
          Text("Check Out: ${todayRecord?["checkOut"] ?? "-"}"),
          Text("Status: ${_attendanceStatus()}"),
        ],
      ]),
    );
  }
}

