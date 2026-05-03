class AppGlobal {
  static double _screenWidth = 0.0;
  static double _screenHeight = 0.0;
  static const String _appVersion = 'v1.0.0';
  static const String _baseUrl = 'https://match-server-wkkj.onrender.com';
  static const String _apiKey = 'HaEW8zRipo6bGSf9+noGI6uPXZArOiQJLYCkCPa4I8oqIPgJp+JhdlVbRRC7Dy+w3QrWiiwIQl7XxJUKfgH/bQ==';

  static double get screenWidth => _screenWidth;
  static double get screenHeight => _screenHeight;
  static String get appVersion => _appVersion;
  static String get baseUrl => _baseUrl;
  static String get apiKey => _apiKey;

  static Map<String, String> get headers => {
    'Content-Type': 'application/json',
    'x-api-key': _apiKey,
  };

  static void setScreenSize(double width, double height) {
    _screenWidth = width;
    _screenHeight = height;
  }
}
