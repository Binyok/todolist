import 'package:flutter/material.dart';
import 'task.dart';

class UpdateTaskScreen extends StatefulWidget {
  final List<Task> tasks;

  const UpdateTaskScreen({super.key, required this.tasks});

  @override
  _UpdateTaskScreenState createState() => _UpdateTaskScreenState();
}

class _UpdateTaskScreenState extends State<UpdateTaskScreen> {
  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        title: const Text('Update Tasks'),
        backgroundColor: Colors.blueAccent, // Menambahkan warna latar belakang AppBar
      ),
      body: Padding(
        padding: const EdgeInsets.all(16.0), // Menambahkan padding untuk ruang yang lebih baik
        child: ListView.builder(
          itemCount: widget.tasks.length,
          itemBuilder: (ctx, index) {
            final task = widget.tasks[index];
            return Card(
              margin: const EdgeInsets.symmetric(vertical: 8.0), // Margin antara card
              elevation: 4, // Efek shadow pada card
              child: ListTile(
                contentPadding: const EdgeInsets.all(16.0), // Padding di dalam ListTile
                title: Text(
                  task.title,
                  style: TextStyle(
                    decoration: task.isCompleted
                        ? TextDecoration.lineThrough
                        : TextDecoration.none,
                    fontSize: 16.0,
                    fontWeight: FontWeight.w500,
                  ),
                ),
                leading: Checkbox(
                  value: task.isCompleted,
                  onChanged: (value) {
                    setState(() {
                      task.isCompleted = value ?? false;
                    });
                  },
                ),
              ),
            );
          },
        ),
      ),
      floatingActionButton: FloatingActionButton(
        onPressed: () {
          Navigator.of(context).pop(widget.tasks); // Kembali dengan daftar tugas yang diperbarui
        },
        backgroundColor: Colors.blueAccent, // Warna latar belakang tombol
        tooltip: 'Save Changes',
        child: Icon(Icons.check),
      ),
    );
  }
}
