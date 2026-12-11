// Remembers the Light / Dark choice as an encrypted key-value pair.
// flutter_secure_storage keeps the value in Android's Keystore-backed
// EncryptedSharedPreferences, so it survives app restarts.
import 'package:flutter_secure_storage/flutter_secure_storage.dart';

class ThemePrefs {
  static const _key = 'app_theme_mode'; // 'dark' or 'light'
  static const _storage = FlutterSecureStorage();

  /// Returns true for dark mode. Dark is the default.
  static Future<bool> loadThemeMode() async {
    try {
      return (await _storage.read(key: _key)) != 'light';
    } catch (_) {
      return true; // storage unavailable (e.g. in tests): use dark
    }
  }

  static Future<void> saveThemeMode(bool isDarkMode) async {
    try {
      await _storage.write(key: _key, value: isDarkMode ? 'dark' : 'light');
    } catch (_) {}
  }
}
