import 'package:shared_preferences/shared_preferences.dart';

enum SttEngine { online, offline }

class AppSettings {
  SttEngine engine;
  String apiKey;

  AppSettings({this.engine = SttEngine.offline, this.apiKey = ''});

  static Future<AppSettings> load() async {
    final p = await SharedPreferences.getInstance();
    return AppSettings(
      engine: p.getString('engine') == 'online'
          ? SttEngine.online
          : SttEngine.offline,
      apiKey: p.getString('apiKey') ?? '',
    );
  }

  Future<void> save() async {
    final p = await SharedPreferences.getInstance();
    await p.setString('engine', engine == SttEngine.online ? 'online' : 'offline');
    await p.setString('apiKey', apiKey);
  }
}
