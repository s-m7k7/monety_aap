
import 'package:flutter/material.dart';
import '../database/database_helper.dart';
import '../services/auth_service.dart';
import 'add_school_screen.dart';
import 'class_screen.dart';

class HomeScreen extends StatefulWidget {
  const HomeScreen({super.key});

  @override
  State<HomeScreen> createState() => _HomeScreenState();
}

class _HomeScreenState extends State<HomeScreen> {

  Future<List<Map<String, dynamic>>> getSchools() async {
    final db = await DatabaseHelper.instance.database;

    final userId = await AuthService().getCurrentUserId();

    return await db.query(
      'schools',
      where: 'user_id = ?',
      whereArgs: [userId],
      orderBy: 'id DESC',
    );
  }

  void refreshPage() {
    setState(() {});
  }

  // Future<void> logout() async {
  //   await AuthService().logout();
  //
  //   if (!mounted) return;
  //
  //   Navigator.pushAndRemoveUntil(
  //     context,
  //     MaterialPageRoute(
  //       builder: (_) => const (),
  //     ),
  //         (route) => false,
  //   );
  // }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        title: const Text('My Schools'),

      ),

      body: FutureBuilder(
        future: getSchools(),
        builder: (context, snapshot) {

          if (snapshot.connectionState == ConnectionState.waiting) {
            return const Center(
              child: CircularProgressIndicator(),
            );
          }

          final schools = snapshot.data ?? [];

          if (schools.isEmpty) {
            return const Center(
              child: Text('No School Added Yet'),
            );
          }

          return ListView.builder(
            padding: const EdgeInsets.all(12),
            itemCount: schools.length,
            itemBuilder: (context, index) {

              final school = schools[index];

              return Card(
                child: ListTile(
                  leading: const CircleAvatar(
                    child: Icon(Icons.school),
                  ),
                  title: Text(school['school_name']),
                  subtitle: Text(
                    '${school['block']}, ${school['district']}',
                  ),
                  trailing: const Icon(
                    Icons.arrow_forward_ios,
                  ),
                  onTap: () {
                    Navigator.push(
                      context,
                      MaterialPageRoute(
                        builder: (_) => ClassScreen(
                          schoolId: school['id'],
                          schoolName: school['school_name'],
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
        onPressed: () async {
          await Navigator.push(
            context,
            MaterialPageRoute(
              builder: (_) => const AddSchoolScreen(),
            ),
          );

          refreshPage();
        },
        icon: const Icon(Icons.add, color: Colors.blue,),
        label: const Text('Add School'),
      ),
    );
  }
}
