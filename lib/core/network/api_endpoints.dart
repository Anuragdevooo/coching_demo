class ApiEndpoints {
  ApiEndpoints._();

  // Real phone via `adb reverse tcp:3000 tcp:3000` -> use localhost.
  // Android emulator: http://10.0.2.2:3000
  // Real phone (Wi-Fi, no adb reverse): http://<PC-LAN-IP>:3000
  static const String baseUrl = 'http://localhost:3000';

  static const String login = '/api/login';
  static const String register = '/api/register';
}
