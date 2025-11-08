import 'package:flutter/material.dart';
import 'student.dart';
import 'database_helper.dart';

void main() {
  runApp(MaterialApp(
    title: "Students Info Management",
    debugShowCheckedModeBanner: false,
    home: StudentsApp(),
  ));
}

class StudentsApp extends StatefulWidget {
  @override
  _StudentsAppState createState() => _StudentsAppState();
}

class _StudentsAppState extends State<StudentsApp> {
  final _nameController = TextEditingController();
  final _regController = TextEditingController();
  final _cgpaController = TextEditingController();

  List<Student> students = [];

  @override
  void initState() {
    super.initState();
    _loadStudents();
  }

  void _loadStudents() async {
    final data = await DatabaseHelper.instance.readAllStudents();
    setState(() {
      students = data;
    });
  }

  void _addStudent() async {
    if (_nameController.text.isEmpty ||
        _regController.text.isEmpty ||
        _cgpaController.text.isEmpty) return;

    final student = Student(
      name: _nameController.text,
      regno: _regController.text,
      cgpa: double.tryParse(_cgpaController.text) ?? 0.0,
    );

    await DatabaseHelper.instance.insertStudent(student);
    _nameController.clear();
    _regController.clear();
    _cgpaController.clear();
    _loadStudents();
  }

  void _deleteStudent(int id) async {
    await DatabaseHelper.instance.deleteStudent(id);
    _loadStudents();
  }

  void _updateStudent(Student student) async {
    _nameController.text = student.name;
    _regController.text = student.regno;
    _cgpaController.text = student.cgpa.toString();

    showDialog(
      context: context,
      builder: (_) => AlertDialog(
        title: Text("Edit Student"),
        content: Column(
          mainAxisSize: MainAxisSize.min,
          children: [
            TextField(controller: _nameController, decoration: InputDecoration(labelText: "Name")),
            TextField(controller: _regController, decoration: InputDecoration(labelText: "Reg No")),
            TextField(controller: _cgpaController, decoration: InputDecoration(labelText: "CGPA"), keyboardType: TextInputType.number),
          ],
        ),
        actions: [
          TextButton(
            onPressed: () async {
              final updated = Student(
                id: student.id,
                name: _nameController.text,
                regno: _regController.text,
                cgpa: double.tryParse(_cgpaController.text) ?? 0.0,
              );
              await DatabaseHelper.instance.updateStudent(updated);
              Navigator.pop(context);
              _loadStudents();
            },
            child: Text("Update"),
          ),
        ],
      ),
    );
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(title: Text("Student Info Management"), backgroundColor: Colors.indigo),
      body: Padding(
        padding: const EdgeInsets.all(12.0),
        child: Column(
          children: [
            TextField(controller: _nameController, decoration: InputDecoration(labelText: "Name")),
            TextField(controller: _regController, decoration: InputDecoration(labelText: "Reg No")),
            TextField(controller: _cgpaController, decoration: InputDecoration(labelText: "CGPA"), keyboardType: TextInputType.number),
            SizedBox(height: 10),
            ElevatedButton(onPressed: _addStudent, child: Text("Add Student")),
            Divider(),
            Expanded(
              child: ListView.builder(
                itemCount: students.length,
                itemBuilder: (context, index) {
                  final s = students[index];
                  return Card(
                    child: ListTile(
                      title: Text("${s.name} (${s.regno})"),
                      subtitle: Text("CGPA: ${s.cgpa}"),
                      trailing: Row(
                        mainAxisSize: MainAxisSize.min,
                        children: [
                          IconButton(icon: Icon(Icons.edit, color: Colors.green), onPressed: () => _updateStudent(s)),
                          IconButton(icon: Icon(Icons.delete, color: Colors.red), onPressed: () => _deleteStudent(s.id!)),
                        ],
                      ),
                    ),
                  );
                },
              ),
            ),
          ],
        ),
      ),
    );
  }
}
