import 'package:flutter_secure_storage/flutter_secure_storage.dart';
import 'package:get_storage/get_storage.dart';
import 'package:solva/navigation/custom_navigation.dart';
import 'package:solva/navigation/routes.dart';

class AppStorage {
  static final GetStorage _box = GetStorage();
  static const FlutterSecureStorage _secureStorage = FlutterSecureStorage();
  static const String _cookieKey = 'cookie';
  static const String _sessionTimestampKey = 'session_timestamp';
  static const String _passwordKey = 'password';
  static const String _biometricUsernameKey = 'biometricUsername';
  static const String _biometricPasswordKey = 'biometricPassword';
  static Future<void> init() async => await GetStorage.init();

  static Future<void> setString(String key, String value) async {
    await _box.write(key, value);
  }

  static String? getString(String key) {
    return _box.read<String>(key);
  }

  static Future<void> cacheSession(String cookie) async {
    await _secureStorage.write(key: _cookieKey, value: cookie);
    await _box.write(_sessionTimestampKey, DateTime.now().toIso8601String());
  }

  static Future<bool> isSessionValid() async {
    final cookie = await _secureStorage.read(key: _cookieKey);
    final timestampStr = _box.read<String>(_sessionTimestampKey);

    if (cookie == null || timestampStr == null) return false;

    final sessionTime = DateTime.parse(timestampStr);
    final currentTime = DateTime.now();

    if (currentTime.difference(sessionTime).inMinutes >= 5) {
      await clearSession();
      return false;
    }
    return true;
  }

  static Future<void> clearSession() async {
    await _secureStorage.delete(key: _cookieKey);
    await _box.remove(_sessionTimestampKey);
  }

  static Future<void> cacheCookie(String value) async {
    await cacheSession(value);
  }

  static Future<String?> getCookie() async {
    return await _secureStorage.read(key: _cookieKey);
  }

  static Future<void> clearCookie() async {
    await clearSession();
  }

  static Future<bool> isLogged() async {
    return await isSessionValid();
  }

  static void cacheEmail(String value) => _box.write('email', value);
  static String get getEmail => _box.read('email') ?? "";

  static void cacheOpenOnboarding(int id) => _box.write('onboarding', id);
  static int get getOpenOnboarding => _box.read('onboarding') ?? 0;

  static void cacheRememberMe(bool value) => _box.write('rememberMe', value);
  static bool get getRememberMe => _box.read('rememberMe') ?? false;

  static void cacheUsername(String value) => _box.write('username', value);
  static String get getUsername => _box.read('username') ?? "";

  static bool get areBiometricsCredentialsAvailable => _box.hasData(_biometricUsernameKey);

  static Future<void> cachePassword(String value) async {
    await _secureStorage.write(key: _passwordKey, value: value);
  }

  static Future<String> getPassword() async {
    return await _secureStorage.read(key: _passwordKey) ?? "";
  }

  static void cacheBiometricEnabled(bool value) => _box.write('biometricEnabled', value);
  static bool get isBiometricEnabled => _box.read('biometricEnabled') ?? false;

  static void cacheBiometricUsername(String value) => _box.write(_biometricUsernameKey, value);
  static String get getBiometricUsername => _box.read(_biometricUsernameKey) ?? "";

  static Future<void> cacheBiometricPassword(String value) async {
    await _secureStorage.write(key: _biometricPasswordKey, value: value);
  }

  static Future<String> getBiometricPassword() async {
    return await _secureStorage.read(key: _biometricPasswordKey) ?? "";
  }

  static Future<void> cacheBiometricCredentials(String username, String password) async {
    cacheBiometricUsername(username);
    await cacheBiometricPassword(password);
    cacheBiometricEnabled(true);
  }

  static Future<void> removeCache() async {
    await _box.erase();
    await _secureStorage.deleteAll();
    cacheOpenOnboarding(1);
  }

  static Future<void> signOut() async {
    await _box.erase();
    await _secureStorage.deleteAll();

    cacheOpenOnboarding(1);

    CustomNavigator.push(Routes.SPLASH, clean: true);
  }
}