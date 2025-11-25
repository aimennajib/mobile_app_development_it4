// login_page.dart
import 'dart:convert';
import 'dart:io';

import 'package:flutter/material.dart';
import 'package:path_provider/path_provider.dart';

class Files extends StatefulWidget {
  const Files({Key? key}) : super(key: key);

  @override
  State<Files> createState() => _FilesState();
}

class _FilesState extends State<Files> {
  final TextEditingController _userController = TextEditingController();
  final TextEditingController _passController = TextEditingController();
  bool _saving = false;

  @override
  void dispose() {
    _userController.dispose();
    _passController.dispose();
    super.dispose();
  }

  void showFilePath() async {
    final dir = await getApplicationSupportDirectory();
    print(dir.path);
  }

  Future<Directory> _appSupportDir() async {
    return await getApplicationSupportDirectory();
  }

  Future<File> _credentialsFile() async {
    final dir = await _appSupportDir();
    final file = File('${dir.path}/credentials.json');
    return file;
  }

  Future<void> _saveCredentialsToFile(String username, String password) async {
    setState(() => _saving = true);
    try {
      final file = await _credentialsFile();

      final Map<String, String> data = {
        'username': username,
        'password': password,
      };
      await file.writeAsString(jsonEncode(data), flush: true);
    } catch (e) {
      rethrow;
    } finally {
      setState(() => _saving = false);
    }
  }

  void _onSavePressed() async {
    final username = _userController.text.trim();
    final password = _passController.text;

    if (username.isEmpty || password.isEmpty) {
      ScaffoldMessenger.of(context).showSnackBar(
        const SnackBar(content: Text('الرجاء إدخال اسم المستخدم وكلمة المرور')),
      );
      return;
    }

    try {
      await _saveCredentialsToFile(username, password);
      ScaffoldMessenger.of(context).showSnackBar(
        const SnackBar(content: Text('تم حفظ البيانات بنجاح في ملف التطبيق')),
      );
      // للعرض: مسح الحقول (اختياري)
      // _userController.clear();
      // _passController.clear();
    } catch (e) {
      ScaffoldMessenger.of(
        context,
      ).showSnackBar(SnackBar(content: Text('فشل الحفظ: $e')));
    }
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(title: const Text('تسجيل الدخول')),
      body: Padding(
        padding: const EdgeInsets.all(16.0),
        child: Column(
          children: [
            TextField(
              controller: _userController,
              decoration: const InputDecoration(
                labelText: 'اسم المستخدم',
                border: OutlineInputBorder(),
              ),
            ),
            const SizedBox(height: 12),
            TextField(
              controller: _passController,
              obscureText: true,
              decoration: const InputDecoration(
                labelText: 'كلمة المرور',
                border: OutlineInputBorder(),
              ),
            ),
            const SizedBox(height: 20),
            ElevatedButton.icon(
              onPressed: _saving ? null : _onSavePressed,
              icon: _saving
                  ? const SizedBox(
                      width: 16,
                      height: 16,
                      child: CircularProgressIndicator(strokeWidth: 2),
                    )
                  : const Icon(Icons.save),
              label: const Text('حفظ إلى ملف'),
            ),
            ElevatedButton(
              onPressed: () async {
                final file = await _credentialsFile();
                if (await file.exists()) {
                  final content = await file.readAsString();
                  final data = jsonDecode(content);

                  showDialog(
                    context: context,
                    builder: (_) => AlertDialog(
                      title: const Text("محتوى الملف"),
                      content: Text(data.toString()),
                    ),
                  );
                }
              },
              child: const Text("عرض محتوى الملف"),
            ),
          ],
        ),
      ),
    );
  }
}
