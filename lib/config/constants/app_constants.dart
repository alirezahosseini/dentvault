class AppConstants {
  static const String appName = 'DentVault';
  static const String appTagline = 'Your Dental History, Secured';
  static const String appVersion = '1.0.0';

  // Tooth numbering (Universal System)
  static const int totalTeeth = 32;
  static const List<int> upperTeeth = [1, 2, 3, 4, 5, 6, 7, 8, 9, 10, 11, 12, 13, 14, 15, 16];
  static const List<int> lowerTeeth = [17, 18, 19, 20, 21, 22, 23, 24, 25, 26, 27, 28, 29, 30, 31, 32];

  // Admin credentials (initial setup)
  static const String adminEmail = 'admin@dentvault.com';

  // Pagination
  static const int pageSize = 20;

  // Animation durations
  static const Duration animationFast = Duration(milliseconds: 200);
  static const Duration animationNormal = Duration(milliseconds: 350);
  static const Duration animationSlow = Duration(milliseconds: 500);
}