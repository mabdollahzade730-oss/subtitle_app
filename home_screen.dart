import 'package:file_picker/file_picker.dart';
import 'package:flutter/material.dart';
import 'settings_screen.dart';

class HomeScreen extends StatefulWidget {
  const HomeScreen({super.key});

  @override
  State<HomeScreen> createState() => _HomeScreenState();
}

class _HomeScreenState extends State<HomeScreen> {
  String? videoPath;

  Future<void> pickVideo() async {
    final result = await FilePicker.platform.pickFiles(type: FileType.video);
    if (result != null && result.files.single.path != null) {
      setState(() => videoPath = result.files.single.path);
    }
  }

  @override
  Widget build(BuildContext context) {
    final name = videoPath?.split('/').last;
    return Scaffold(
      appBar: AppBar(
        title: const Text('زیرنویس فارسی'),
        actions: [
          IconButton(
            icon: const Icon(Icons.settings),
            onPressed: () => Navigator.push(
              context,
              MaterialPageRoute(builder: (_) => const SettingsScreen()),
            ),
          ),
        ],
      ),
      body: Padding(
        padding: const EdgeInsets.all(24),
        child: Column(
          mainAxisAlignment: MainAxisAlignment.center,
          crossAxisAlignment: CrossAxisAlignment.stretch,
          children: [
            const Icon(Icons.video_library, size: 80),
            const SizedBox(height: 16),
            FilledButton.icon(
              onPressed: pickVideo,
              icon: const Icon(Icons.add),
              label: const Text('انتخاب ویدیو'),
            ),
            if (name != null) ...[
              const SizedBox(height: 24),
              Text('ویدیوی انتخاب‌شده:', textAlign: TextAlign.center),
              const SizedBox(height: 4),
              Text(name, textAlign: TextAlign.center),
              const SizedBox(height: 24),
              // مرحله بعد: این دکمه تشخیص گفتار را اجرا می‌کند
              FilledButton.tonal(
                onPressed: null,
                child: const Text('ساخت زیرنویس (مرحله ۲)'),
              ),
            ],
          ],
        ),
      ),
    );
  }
}
