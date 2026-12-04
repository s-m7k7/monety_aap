
import 'package:flutter/material.dart';
import '../database/database_helper.dart';
import '../services/auth_service.dart';
import '../services/image_service.dart';

class AddSchoolScreen extends StatefulWidget {
  const AddSchoolScreen({super.key});

  @override
  State<AddSchoolScreen> createState() => _AddSchoolScreenState();
}

class _AddSchoolScreenState extends State<AddSchoolScreen> {

  final schoolName = TextEditingController();
  final block = TextEditingController();
  final district = TextEditingController();
  final udiseCode = TextEditingController();
  final schoolCode = TextEditingController();
  final session = TextEditingController();

  String signatureType = 'Principal';

  String? logoPath;
  String? signaturePath;

  bool saving = false;

  final imageService = ImageService();

  Future<void> selectLogo() async {
    final path = await imageService.pickAndSaveImage();

    if (path != null && mounted) {
      setState(() => logoPath = path);
    }
  }

  Future<void> selectSignature() async {
    final path = await imageService.pickAndSaveImage();

    if (path != null && mounted) {
      setState(() => signaturePath = path);
    }
  }

  Future<void> saveSchool() async {

    if (schoolName.text.trim().isEmpty ||
        block.text.trim().isEmpty ||
        district.text.trim().isEmpty) {

      ScaffoldMessenger.of(context).showSnackBar(
        const SnackBar(
          content: Text('Required fields fill karein'),
        ),
      );

      return;
    }

    setState(() => saving = true);

    try {
      final db = await DatabaseHelper.instance.database;

      final userId = await AuthService().getCurrentUserId();

      if (userId == null) {
        throw Exception('User login nahi hai');
      }

      await db.insert('schools', {
        'user_id': userId,
        'school_name': schoolName.text.trim(),
        'block': block.text.trim(),
        'district': district.text.trim(),
        'udise_code': udiseCode.text.trim(),
        'school_code': schoolCode.text.trim(),
        'session': session.text.trim(),
        'signature_type': signatureType,
        'signature_path': signaturePath ?? '',
        'logo_path': logoPath ?? '',
      });

      if (!mounted) return;

      ScaffoldMessenger.of(context).showSnackBar(
        const SnackBar(
          content: Text('School Successfully Saved'),
        ),
      );

      Navigator.pop(context);

    } catch (e) {

      if (!mounted) return;

      ScaffoldMessenger.of(context).showSnackBar(
        SnackBar(content: Text('Error: $e')),
      );

    } finally {
      if (mounted) {
        setState(() => saving = false);
      }
    }
  }

  Widget inputField(
      String label,
      TextEditingController controller,
      ) {
    return Padding(
      padding: const EdgeInsets.only(bottom: 15),
      child: TextField(
        controller: controller,
        decoration: InputDecoration(
          labelText: label,
          border: const OutlineInputBorder(),
        ),
      ),
    );
  }

  @override
  void dispose() {
    schoolName.dispose();
    block.dispose();
    district.dispose();
    udiseCode.dispose();
    schoolCode.dispose();
    session.dispose();
    super.dispose();
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        title: const Text('Add New School'),
      ),

      body: SingleChildScrollView(
        padding: const EdgeInsets.all(16),

        child: Column(
          children: [

            inputField('School Name *', schoolName),
            inputField('Block *', block),
            inputField('District *', district),
            inputField('UDISE Code', udiseCode),
            inputField('School Code', schoolCode),
            inputField('Session (2026-27)', session),

            DropdownButtonFormField<String>(
              value: signatureType,
              decoration: const InputDecoration(
                labelText: 'Signature Type',
                border: OutlineInputBorder(),
              ),
              items: const [
                DropdownMenuItem(
                  value: 'Principal',
                  child: Text('Principal'),
                ),
                DropdownMenuItem(
                  value: 'Headmaster',
                  child: Text('Headmaster'),
                ),
                DropdownMenuItem(
                  value: 'Director',
                  child: Text('Director'),
                ),
              ],
              onChanged: (value) {
                if (value != null) {
                  setState(() => signatureType = value);
                }
              },
            ),

            const SizedBox(height: 20),

            OutlinedButton.icon(
              onPressed: selectLogo,
              icon: const Icon(Icons.image),
              label: Text(
                logoPath == null
                    ? 'Upload School Logo'
                    : 'Logo Selected',
              ),
            ),

            OutlinedButton.icon(
              onPressed: selectSignature,
              icon: const Icon(Icons.draw),
              label: Text(
                signaturePath == null
                    ? 'Upload Signature'
                    : 'Signature Selected',
              ),
            ),

            const SizedBox(height: 25),

            SizedBox(
              width: double.infinity,
              child: ElevatedButton(
                onPressed: saving ? null : saveSchool,
                child: Text(
                  saving ? 'Saving...' : 'SAVE SCHOOL',
                ),
              ),
            ),
          ],
        ),
      ),
    );
  }
}
