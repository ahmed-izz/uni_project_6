class ApiConstants {
  ApiConstants._();

  static const String baseUrl = 'http://testapi13.runasp.net';

  // مسارات ASP.NET Core Identity API القياسية
  // (إذا كانت الـ API لديك في الأسبوع الخامس تستخدم /api/Auth/login مثلاً، عدّلها هنا)
  static const String register = '/register';
  static const String login = '/login';
  static const String refresh = '/refresh';

  // مسار الأقسام
  static const String categories = '/api/Categories';

  static const Duration connectTimeout = Duration(seconds: 15);
  static const Duration receiveTimeout = Duration(seconds: 15);
  static const Duration sendTimeout = Duration(seconds: 15);
}