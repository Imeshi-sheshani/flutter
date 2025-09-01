/*import 'package:flutter/material.dart';
import 'package:shared_preferences/shared_preferences.dart';
import 'dart:convert';

class TasksPage extends StatefulWidget {
  const TasksPage({super.key});

  @override
  State<TasksPage> createState() => _TasksPageState();
}

class _TasksPageState extends State<TasksPage> {
  List<Map<String, dynamic>> tasks = [];

  @override
  void initState() {
    super.initState();
    _loadTasks();
  }

  Future<void> _loadTasks() async {
    try {
      final prefs = await SharedPreferences.getInstance();
      final data = prefs.getString("tasks");
      if (data != null) {
        tasks = List<Map<String, dynamic>>.from(jsonDecode(data));
      }
      setState(() {});
    } catch (e) {
      _showError("Failed to load tasks");
    }
  }

  Future<void> _saveTasks() async {
    try {
      final prefs = await SharedPreferences.getInstance();
      await prefs.setString("tasks", jsonEncode(tasks));
    } catch (e) {
      _showError("Failed to save tasks");
    }
  }

  void _addTask() async {
    final nameCtrl = TextEditingController();
    DateTime? dueDate;
    String priority = "Low";
    String status = "Not Started";

    await showDialog(
      context: context,
      builder: (_) => StatefulBuilder(builder: (context, setDialogState) {
        return AlertDialog(
          title: const Text("Add Task"),
          content: SingleChildScrollView(
            child: Column(children: [
              TextField(controller: nameCtrl, decoration: const InputDecoration(labelText: "Task Name")),
              const SizedBox(height: 10),
              ElevatedButton(
                  onPressed: () async {
                    final picked = await showDatePicker(
                        context: context,
                        firstDate: DateTime(2020),
                        lastDate: DateTime(2100),
                        initialDate: DateTime.now());
                    if (picked != null) {
                      setDialogState(() => dueDate = picked);
                    }
                  },
                  child: Text(dueDate == null ? "Pick Due Date" : dueDate.toString().split(" ")[0])),
              DropdownButton<String>(
                  value: priority,
                  items: ["Low", "Medium", "High"].map((e) => DropdownMenuItem(value: e, child: Text(e))).toList(),
                  onChanged: (v) => setDialogState(() => priority = v!)),
              DropdownButton<String>(
                  value: status,
                  items: ["Not Started", "In Progress", "Done"].map((e) => DropdownMenuItem(value: e, child: Text(e))).toList(),
                  onChanged: (v) => setDialogState(() => status = v!)),
            ]),
          ),
          actions: [
            TextButton(onPressed: () => Navigator.pop(context), child: const Text("Cancel")),
            TextButton(
                onPressed: () {
                  if (nameCtrl.text.isEmpty || dueDate == null) return;
                  tasks.add({
                    "name": nameCtrl.text,
                    "dueDate": dueDate.toString().split(" ")[0],
                    "priority": priority,
                    "status": status
                  });
                  _saveTasks();
                  setState(() {});
                  Navigator.pop(context);
                },
                child: const Text("Save")),
          ],
        );
      }),
    );
  }

  void _updateStatus(int index, String newStatus) {
    tasks[index]["status"] = newStatus;
    _saveTasks();
    setState(() {});
  }

  void _showError(String msg) {
    ScaffoldMessenger.of(context).showSnackBar(SnackBar(content: Text(msg)));
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      floatingActionButton: FloatingActionButton(onPressed: _addTask, child: const Icon(Icons.add)),
      body: ListView.builder(
        itemCount: tasks.length,
        itemBuilder: (context, i) {
          final task = tasks[i];
          return ListTile(
            title: Text(task["name"]),
            subtitle: Text("Due: ${task["dueDate"]} | Priority: ${task["priority"]}"),
            trailing: DropdownButton<String>(
              value: task["status"],
              items: ["Not Started", "In Progress", "Done"]
                  .map((s) => DropdownMenuItem(value: s, child: Text(s)))
                  .toList(),
              onChanged: (v) => _updateStatus(i, v!),
            ),
          );
        },
      ),
    );
  }
}
*/
import 'package:flutter/material.dart';
import 'package:shared_preferences/shared_preferences.dart';
import 'dart:convert';

class TasksPage extends StatefulWidget {
  const TasksPage({super.key});

  @override
  State<TasksPage> createState() => _TasksPageState();
}

class _TasksPageState extends State<TasksPage> {
  List<Map<String, dynamic>> tasks = [];
  bool loading = true;

  @override
  void initState() {
    super.initState();
    _loadTasks();
  }

  Future<void> _loadTasks() async {
    try {
      final prefs = await SharedPreferences.getInstance();
      final data = prefs.getString("tasks");
      if (data != null) {
        tasks = List<Map<String, dynamic>>.from(jsonDecode(data));
      }
    } catch (_) {
      _showError("Failed to load tasks");
    }
    setState(() => loading = false);
  }

  Future<void> _saveTasks() async {
    try {
      final prefs = await SharedPreferences.getInstance();
      await prefs.setString("tasks", jsonEncode(tasks));
    } catch (_) {
      _showError("Failed to save tasks");
    }
  }

  void _addTask() async {
    final nameCtrl = TextEditingController();
    DateTime? dueDate;
    String priority = "Low";
    String status = "Not Started";

    await showDialog(
      context: context,
      builder: (_) => StatefulBuilder(
        builder: (context, setDialogState) => AlertDialog(
          title: const Text("Add Task"),
          content: Column(mainAxisSize: MainAxisSize.min, children: [
            TextField(controller: nameCtrl, decoration: const InputDecoration(labelText: "Task Name")),
            const SizedBox(height: 8),
            ElevatedButton(
              onPressed: () async {
                final picked = await showDatePicker(
                    context: context,
                    firstDate: DateTime(2020),
                    lastDate: DateTime(2100),
                    initialDate: DateTime.now());
                if (picked != null) setDialogState(() => dueDate = picked);
              },
              child: Text(dueDate == null ? "Pick Due Date" : dueDate.toString().split(" ")[0]),
            ),
            DropdownButton<String>(
              value: priority,
              items: ["Low", "Medium", "High"]
                  .map((e) => DropdownMenuItem(value: e, child: Text(e)))
                  .toList(),
              onChanged: (v) => setDialogState(() => priority = v!),
            ),
            DropdownButton<String>(
              value: status,
              items: ["Not Started", "In Progress", "Done"]
                  .map((e) => DropdownMenuItem(value: e, child: Text(e)))
                  .toList(),
              onChanged: (v) => setDialogState(() => status = v!),
            ),
          ]),
          actions: [
            TextButton(onPressed: () => Navigator.pop(context), child: const Text("Cancel")),
            TextButton(
              onPressed: () {
                if (nameCtrl.text.isEmpty || dueDate == null) return;
                tasks.add({
                  "name": nameCtrl.text,
                  "dueDate": dueDate.toString().split(" ")[0],
                  "priority": priority,
                  "status": status,
                });
                _saveTasks();
                setState(() {});
                Navigator.pop(context);
              },
              child: const Text("Save"),
            )
          ],
        ),
      ),
    );
  }

  void _updateStatus(int index, String newStatus) {
    tasks[index]["status"] = newStatus;
    _saveTasks();
    setState(() {});
  }

  void _showError(String msg) {
    ScaffoldMessenger.of(context).showSnackBar(SnackBar(content: Text(msg)));
  }

  @override
  Widget build(BuildContext context) {
    if (loading) return const Center(child: CircularProgressIndicator());

    if (tasks.isEmpty) {
      return const Center(child: Text("No tasks yet. Tap + to add one."));
    }

    return Scaffold(
      floatingActionButton: FloatingActionButton(onPressed: _addTask, child: const Icon(Icons.add)),
      body: ListView.builder(
        itemCount: tasks.length,
        itemBuilder: (context, i) {
          final task = tasks[i];
          return Card(
            margin: const EdgeInsets.all(6),
            child: ListTile(
              title: Text(task["name"]),
              subtitle: Text("Due: ${task["dueDate"]} | Priority: ${task["priority"]}"),
              trailing: DropdownButton<String>(
                value: task["status"],
                items: ["Not Started", "In Progress", "Done"]
                    .map((s) => DropdownMenuItem(value: s, child: Text(s)))
                    .toList(),
                onChanged: (v) => _updateStatus(i, v!),
              ),
            ),
          );
        },
      ),
    );
  }
}
