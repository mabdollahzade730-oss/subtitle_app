import 'package:flutter/material.dart';
import 'settings.dart';

class SettingsScreen extends StatefulWidget {
  const SettingsScreen({super.key});

  @override
  State<SettingsScreen> createState() => _SettingsScreenState();
}

class _SettingsScreenState extends State<SettingsScreen> {
  AppSettings? s;
  final keyCtrl = TextEditingController();

  @override
  void initState() {
    super.initState();
    AppSettings.load().then((v) {
      setState(() {
        s = v;
        keyCtrl.text = v.apiKey;
      });
    });
  }

  Future<void> save() async {
    s!.apiKey = keyCtrl.text.trim();
    await s!.save();
    if (mounted) {
      ScaffoldMessenger.of(context)
          .showSnackBar(const SnackBar(content: Text('ذخیره شد')));
    }
  }

  @override
  Widget build(BuildContext context) {
    if (s == null) {
      return const Scaffold(body: Center(child: CircularProgressIndicator()));
    }
    return Scaffold(
      appBar: AppBar(title: const Text('تنظیمات')),
      body: ListView(
        padding: const EdgeInsets.all(16),
        children: [
          const Text('روش تشخیص گفتار'),
          RadioListTile<SttEngine>(
            title: const Text('آفلاین (روی گوشی، رایگان)'),
            value: SttEngine.offline,
            groupValue: s!.engine,
            onChanged: (v) => setState(() => s!.engine = v!),
          ),
          RadioListTile<SttEngine>(
            title: const Text('آنلاین (Whisper، دقت بالا)'),
            value: SttEngine.online,
            groupValue: s!.engine,
            onChanged: (v) => setState(() => s!.engine = v!),
          ),
          if (s!.engine == SttEngine.online)
            Padding(
              padding: const EdgeInsets.symmetric(vertical: 8),
              child: TextField(
                controller: keyCtrl,
                obscureText: true,
                textDirection: TextDirection.ltr,
                decoration: const InputDecoration(
                  labelText: 'کلید API',
                  border: OutlineInputBorder(),
                ),
              ),
            ),
          const SizedBox(height: 16),
          FilledButton(onPressed: save, child: const Text('ذخیره')),
        ],
      ),
    );
  }
}
