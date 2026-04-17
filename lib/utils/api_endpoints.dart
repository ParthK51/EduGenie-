class ApiEndpoints {
  // Use 10.0.2.2 for Android Emulator, localhost for iOS/Web, or your local IP for real device
  static const String baseUrl = 'http://localhost:3000/api';
  
  static const String login = '$baseUrl/auth/login';
  static const String register = '$baseUrl/auth/register';
}
