
import 'package:flutter/material.dart';
import '../database/database_helper.dart';

class ClassScreen extends StatefulWidget {
  final int schoolId;
  final String schoolName;

  const ClassScreen({
    super.key,
    required this.schoolId,
    required this.schoolName,
  });

  @override
  State<ClassScreen> createState() => _ClassScreenState();
}

class _ClassScreenState extends State<ClassScreen> {

  Future<List<Map<String, dynamic>>> getClasses() async {
    final db = await DatabaseHelper.instance.database;

    return db.query(
      'classes',
      where: 'school_id = ?',
      whereArgs: [widget.schoolId],
      orderBy: 'id DESC',
    );
  }

  final classController = TextEditingController();
  final sectionController = TextEditingController();

  Future<void> addClassDialog() async {
    classController.clear();
    sectionController.clear();

    await showDialog(
      context: context,
      builder: (dialogContext) {
        return AlertDialog(
          title: const Text('Add New Class'),

          content: Column(
            mainAxisSize: MainAxisSize.min,
            children: [
              TextField(
                controller: classController,
                decoration: const InputDecoration(
                  labelText: 'Class Name',
                  hintText: 'Example: Class 1',
                ),
              ),

              const SizedBox(height: 15),

              TextField(
                controller: sectionController,
                decoration: const InputDecoration(
                  labelText: 'Section',
                  hintText: 'Example: A',
                ),
              ),
            ],
          ),

          actions: [
            TextButton(
              onPressed: () {
                Navigator.pop(dialogContext);
              },
              child: const Text('Cancel'),
            ),

            ElevatedButton(
              onPressed: () async {

                if (classController.text.trim().isEmpty ||
                    sectionController.text.trim().isEmpty) {
                  return;
                }

                final db =
                await DatabaseHelper.instance.database;

                await db.insert('classes', {
                  'school_id': widget.schoolId,
                  'class_name': classController.text.trim(),
                  'section': sectionController.text.trim(),
                });

                if (!mounted) return;

                Navigator.pop(dialogContext);

                setState(() {});
              },
              child: const Text('SAVE'),
            ),
          ],
        );
      },
    );
  }

  @override
  void dispose() {
    classController.dispose();
    sectionController.dispose();
    super.dispose();
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        title: Text(widget.schoolName),
      ),

      body: FutureBuilder(
        future: getClasses(),
        builder: (context, snapshot) {

          if (snapshot.connectionState ==
              ConnectionState.waiting) {
            return const Center(
              child: CircularProgressIndicator(),
            );
          }

          final classes = snapshot.data ?? [];

          if (classes.isEmpty) {
            return const Center(
              child: Text('No Class Added Yet'),
            );
          }

          return ListView.builder(
            padding: const EdgeInsets.all(12),
            itemCount: classes.length,

            itemBuilder: (context, index) {
              final item = classes[index];

              return Card(
                child: ListTile(
                  leading: const CircleAvatar(
                    child: Icon(Icons.class_),
                  ),

                  title: Text(item['class_name']),

                  subtitle: Text(
                    'Section: ${item['section']}',
                  ),

                  trailing: const Icon(
                    Icons.arrow_forward_ios,
                  ),

                  onTap: () {
                    ScaffoldMessenger.of(context).showSnackBar(
                      const SnackBar(
                        content: Text(
                          'Next step: Student Screen connect karenge',
                        ),
                      ),
                    );
                  },
                ),
              );
            },
          );
        },
      ),

      floatingActionButton: FloatingActionButton.extended(
        onPressed: addClassDialog,
        icon: const Icon(Icons.add),
        label: const Text('Add Class'),
      ),
    );
  }
}
