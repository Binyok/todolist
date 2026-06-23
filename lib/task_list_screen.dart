import 'package:flutter/material.dart';
import 'task.dart'; // Import model Task
import 'package:http/http.dart' as http;
import 'dart:convert';
import 'package:shared_preferences/shared_preferences.dart';
import 'package:intl/intl.dart'; // Import intl untuk format tanggal

// Halaman Task List
class TaskListScreen extends StatefulWidget {
  const TaskListScreen({super.key});

  @override
  _TaskListScreenState createState() => _TaskListScreenState();
}

class _TaskListScreenState extends State<TaskListScreen> {
  List<Task> _tasks = [];
  final String apiUrl = "http://localhost:3000/tasks";

  @override
  void initState() {
    super.initState();
    _loadTasks(); // Memuat tugas dari API
  }

  // Fungsi untuk memuat task dari API
  void _loadTasks() async {
    final prefs = await SharedPreferences.getInstance();
    String? token = prefs.getString('token');
    if (token != null) {
      try {
        final response = await http.get(
          Uri.parse(apiUrl),
          headers: {
            'Content-Type': 'application/json',
            'Authorization': 'Bearer $token',
          },
        );
        if (response.statusCode == 200) {
          List<dynamic> tasksJson = jsonDecode(response.body);
          setState(() {
            _tasks = tasksJson.map((taskJson) => Task.fromJson(taskJson)).toList();
          });
        } else {
          throw Exception('Failed to load tasks');
        }
      } catch (e) {
        print('Error: $e');
        setState(() {
          _tasks = [];
        });
      }
    }
  }

  // Fungsi untuk menyimpan tugas baru ke API
  void _saveTask(Task task) async {
    final prefs = await SharedPreferences.getInstance();
    String? token = prefs.getString('token');
    if (token != null) {
      try {
        final response = await http.post(
          Uri.parse(apiUrl),
          headers: {
            'Content-Type': 'application/json',
            'Authorization': 'Bearer $token',
          },
          body: jsonEncode(task.toJson()),
        );
        if (response.statusCode == 201) {
          _loadTasks(); // Reload tasks after saving
        } else {
          throw Exception('Failed to add task');
        }
      } catch (e) {
        print('Error: $e');
      }
    }
  }

  // Fungsi untuk memperbarui status tugas ke API
  void _updateTask(Task updatedTask) async {
    final prefs = await SharedPreferences.getInstance();
    String? token = prefs.getString('token');
    if (token != null) {
      try {
        final response = await http.put(
          Uri.parse('$apiUrl/${updatedTask.id}'),
          headers: {
            'Content-Type': 'application/json',
            'Authorization': 'Bearer $token',
          },
          body: jsonEncode(updatedTask.toJson()),
        );
        if (response.statusCode == 200) {
          _loadTasks(); // Reload tasks after update
        } else {
          throw Exception('Failed to update task');
        }
      } catch (e) {
        print('Error: $e');
      }
    }
  }

  // Fungsi untuk menghapus tugas dari API
  void _deleteTask(String taskId) async {
    final prefs = await SharedPreferences.getInstance();
    String? token = prefs.getString('token');
    if (token != null) {
      try {
        final response = await http.delete(
          Uri.parse('$apiUrl/$taskId'),
          headers: {
            'Content-Type': 'application/json',
            'Authorization': 'Bearer $token',
          },
        );
        if (response.statusCode == 200) {
          _loadTasks(); // Reload tasks after deleting
        } else {
          throw Exception('Failed to delete task');
        }
      } catch (e) {
        print('Error: $e');
      }
    }
  }

  // Fungsi untuk logout
  void _logout() async {
    final prefs = await SharedPreferences.getInstance();
    await prefs.remove('token');
    Navigator.pushReplacementNamed(context, '/login');
  }

  // Fungsi untuk menghapus semua task yang sudah selesai
  void _deleteCompletedTasks() {
    List<Task> completedTasks = _tasks.where((task) => task.isCompleted).toList();
    for (var task in completedTasks) {
      _deleteTask(task.id);
    }
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        title: const Text('Task List'),
        backgroundColor: Colors.blueAccent,
        actions: [
          IconButton(
            icon: const Icon(Icons.add),
            onPressed: () {
              Navigator.push(
                context,
                MaterialPageRoute(
                  builder: (context) => TaskDetailScreen(
                    onSave: (title, deadline) {
                      if (title != null && title.isNotEmpty) {
                        final newTask = Task(
                          id: DateTime.now().toString(),
                          title: title,
                          deadline: deadline,
                        );
                        _saveTask(newTask);
                      } else {
                        ScaffoldMessenger.of(context).showSnackBar(
                          const SnackBar(content: Text('Please provide a task title.')),
                        );
                      }
                    },
                  ),
                ),
              );
            },
          ),
          IconButton(
            icon: const Icon(Icons.exit_to_app),
            onPressed: _logout,
            color: Colors.red,
          ),
        ],
      ),
      body: Column(
        children: [
          ElevatedButton(
            onPressed: _deleteCompletedTasks,
            child: const Text('Delete Completed Tasks'),
          ),
          Expanded(
            child: ListView.builder(
              itemCount: _tasks.length,
              itemBuilder: (context, index) {
                final task = _tasks[index];
                return Card(
                  child: ListTile(
                    title: Text(
                      task.title,
                      style: task.isCompleted
                          ? TextStyle(decoration: TextDecoration.lineThrough)
                          : null,
                    ),
                    subtitle: task.deadline != null
                        ? Text('Deadline: ${DateFormat.yMMMd().format(task.deadline!)}')
                        : null,
                    trailing: Row(
                      mainAxisSize: MainAxisSize.min,
                      children: [
                        Checkbox(
                          value: task.isCompleted,
                          onChanged: (value) {
                            setState(() {
                              task.isCompleted = value ?? false;
                            });
                            _updateTask(task);
                          },
                        ),
                        IconButton(
                          icon: const Icon(Icons.delete),
                          onPressed: () {
                            _deleteTask(task.id);
                          },
                        ),
                      ],
                    ),
                    onTap: () {
                      Navigator.push(
                        context,
                        MaterialPageRoute(
                          builder: (context) => TaskDetailScreen(
                            task: task,
                            onSave: (title, deadline) {
                              final updatedTask = Task(
                                id: task.id,
                                title: title ?? task.title,
                                isCompleted: task.isCompleted,
                                deadline: deadline ?? task.deadline,
                              );
                              _updateTask(updatedTask);
                            },
                          ),
                        ),
                      );
                    },
                  ),
                );
              },
            ),
          ),
        ],
      ),
    );
  }
}

// Halaman Task Detail untuk menambahkan/edit task
class TaskDetailScreen extends StatefulWidget {
  final Task? task;
  final Function(String?, DateTime?) onSave;

  TaskDetailScreen({super.key, this.task, required this.onSave});

  @override
  _TaskDetailScreenState createState() => _TaskDetailScreenState();
}

class _TaskDetailScreenState extends State<TaskDetailScreen> {
  final _titleController = TextEditingController();
  DateTime? _deadline;

  @override
  void initState() {
    super.initState();
    if (widget.task != null) {
      _titleController.text = widget.task!.title;
      _deadline = widget.task!.deadline;
    }
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        title: Text(widget.task == null ? 'Add Task' : 'Edit Task'),
        backgroundColor: Colors.blueAccent,
      ),
      body: Padding(
        padding: const EdgeInsets.all(16.0),
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            TextField(
              controller: _titleController,
              decoration: InputDecoration(labelText: 'Task Title'),
            ),
            const SizedBox(height: 16),
            TextFormField(
              decoration: InputDecoration(labelText: 'Deadline'),
              readOnly: true,
              onTap: () async {
                final pickedDate = await showDatePicker(
                  context: context,
                  initialDate: _deadline ?? DateTime.now(),
                  firstDate: DateTime(2000),
                  lastDate: DateTime(2101),
                );
                if (pickedDate != null) {
                  setState(() {
                    _deadline = pickedDate;
                  });
                }
              },
              controller: TextEditingController(
                text: _deadline != null
                    ? DateFormat.yMMMd().format(_deadline!)
                    : '',
              ),
            ),
            const SizedBox(height: 16),
            ElevatedButton(
              onPressed: () {
                final title = _titleController.text.isNotEmpty ? _titleController.text : null;
                widget.onSave(title, _deadline);
                Navigator.of(context).pop();
              },
              child: Text(widget.task == null ? 'Add Task' : 'Save Changes'),
            ),
          ],
        ),
      ),
    );
  }
}
