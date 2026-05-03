import 'dart:async';
import 'dart:developer';
import 'package:flutter_secure_storage/flutter_secure_storage.dart';

class SecurePreferences {
  bool _isDarkMode = false;
  bool _isLoggedIn = false;
  String _userName = '';
  String _userId = '';

  static Future<void> init() async {
    try {
      final inst = SecurePreferences.instance;
      final results = await Future.wait([
        inst._storage.read(key: _keyIsLoggedIn),
        inst._storage.read(key: _keyIsDarkMode),
        inst._storage.read(key: _keyUserName),
        inst._storage.read(key: _keyUserId),
      ]);
      inst._isLoggedIn = (results[0]?.toLowerCase() == 'true');
      inst._isDarkMode = (results[1]?.toLowerCase() == 'true');
      inst._userName = results[2] ?? '';
      inst._userId = results[3] ?? '';
    } catch (e, s) {
      log('SecurePreferences.init failed', error: e, stackTrace: s);
    }
  }

  SecurePreferences._internal()
    : _storage = const FlutterSecureStorage(
        // ignore: deprecated_member_use
        aOptions: AndroidOptions(encryptedSharedPreferences: true),
        iOptions: IOSOptions(
          accessibility: KeychainAccessibility.first_unlock_this_device,
        ),
      );

  static final SecurePreferences instance = SecurePreferences._internal();

  final FlutterSecureStorage _storage;

  static const String _keyIsLoggedIn = 'is_logged_in';
  static const String _keyIsDarkMode = 'is_dark_mode';
  static const String _keyUserName = 'user_name';
  static const String _keyUserId = 'user_id';

  bool get isLoggedIn => _isLoggedIn;

  void setIsLoggedIn(bool value) {
    _isLoggedIn = value;
    unawaited(
      _storage.write(key: _keyIsLoggedIn, value: value ? 'true' : 'false'),
    );
  }

  bool get isDarkMode => _isDarkMode;

  void setIsDarkMode(bool value) {
    _isDarkMode = value;
    unawaited(
      _storage.write(key: _keyIsDarkMode, value: value ? 'true' : 'false'),
    );
  }

  String get userName => _userName;

  void setUserName(String name) {
    _userName = name;
    unawaited(_storage.write(key: _keyUserName, value: name));
  }

  String get userId => _userId;

  void setUserId(String id) {
    _userId = id;
    unawaited(_storage.write(key: _keyUserId, value: id));
  }

  Future<void> clearPreferences() async {
    _isLoggedIn = false;
    _userName = '';
    _userId = '';
    await Future.wait([
      _storage.delete(key: _keyIsLoggedIn),
      _storage.delete(key: _keyUserName),
      _storage.delete(key: _keyUserId),
    ]);
  }
}
