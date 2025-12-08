// login_page.dart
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

  // جلب مجلد التطبيق
  Future<Directory> _appSupportDir() async {
    return await getApplicationSupportDirectory();
  }

  // ملف التخزين
  Future<File> _credentialsFile() async {
    final dir = await _appSupportDir();
    final file = File('${dir.path}/credentials.txt');
    return file;
  }

  // حفظ البيانات في الملف كنص عادي
  Future<void> _saveCredentialsToFile(String username, String password) async {
    setState(() => _saving = true);
    try {
      final file = await _credentialsFile();

      // التأكد من أن المجلد موجود
      if (!await file.parent.exists()) {
        await file.parent.create(recursive: true);
      }

      // كتابة البيانات كنص عادي: كل سطر قيمة
      String content = 'username:$username\npassword:$password';
      await file.writeAsString(content, flush: true);

      ScaffoldMessenger.of(context).showSnackBar(
        const SnackBar(content: Text('تم حفظ البيانات بنجاح')),
      );
    } catch (e) {
      ScaffoldMessenger.of(context).showSnackBar(
        SnackBar(content: Text('فشل الحفظ: $e')),
      );
    } finally {
      setState(() => _saving = false);
    }
  }

  // عند الضغط على زر حفظ
  void _onSavePressed() async {
    final username = _userController.text.trim();
    final password = _passController.text;

    if (username.isEmpty || password.isEmpty) {
      ScaffoldMessenger.of(context).showSnackBar(
        const SnackBar(content: Text('الرجاء إدخال اسم المستخدم وكلمة المرور')),
      );
      return;
    }

    await _saveCredentialsToFile(username, password);
  }

  // عند الضغط على زر عرض المحتوى
  void _onShowPressed() async {
    try {
      final file = await _credentialsFile();
      if (await file.exists()) {
        final content = await file.readAsString();

        showDialog(
          context: context,
          builder: (_) => AlertDialog(
            title: const Text("محتوى الملف"),
            content: Text(content),
            actions: [
              TextButton(
                onPressed: () => Navigator.pop(context),
                child: const Text("إغلاق"),
              ),
            ],
          ),
        );
      } else {
        ScaffoldMessenger.of(context).showSnackBar(
          const SnackBar(content: Text('الملف غير موجود')),
        );
      }
    } catch (e) {
      ScaffoldMessenger.of(context).showSnackBar(
        SnackBar(content: Text('خطأ عند قراءة الملف: $e')),
      );
    }
  }

  @override
  Widget build(BuildContext context) {
    double height = MediaQuery.of(context).size.height;

    return Scaffold(
      backgroundColor: const Color(0xFF219ebc),
      body: SingleChildScrollView(
        child: Column(
          children: [
            Container(
              height: 160,
              width: double.infinity,
              color: const Color(0xFF219ebc),
              child: Center(
                child: Text(
                  "تسجيل الدخول",
                  style: TextStyle(
                    fontSize: 20,
                    fontWeight: FontWeight.w700,
                    color: Colors.white,
                  ),
                ),
              ),
            ),
            SizedBox(height: 15),
            Container(
              height: height * 0.80,
              width: double.infinity,
              decoration: const BoxDecoration(
                color: Colors.white,
                borderRadius: BorderRadius.only(
                  topLeft: Radius.circular(30),
                  topRight: Radius.circular(30),
                ),
              ),
              child: Padding(
                padding: const EdgeInsets.all(20.0),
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
                      label: const Text('حفظ'),
                      style: ElevatedButton.styleFrom(
                        backgroundColor: const Color(0xFF219ebc),
                      ),
                    ),
                    const SizedBox(height: 12),
                    ElevatedButton(
                      onPressed: _onShowPressed,
                      child: const Text("عرض محتوى الملف"),
                      style: ElevatedButton.styleFrom(
                        backgroundColor: const Color(0xFF219ebc),
                      ),
                    ),
                  ],
                ),
              ),
            ),
          ],
        ),
      ),
    );
  }
}
