class AppConstants {
  static const String appName = 'متجري';
  static const String baseUrl = 'https://fakestoreapi.com';
  static const String productsEndpoint = '/products';
  
  // SharedPreferences Keys
  static const String isLoggedInKey = 'is_logged_in';
  static const String loginMethodKey = 'login_method';
  static const String userDataKey = 'user_data';
  
  // OTP
  static const String staticOtp = '0000';
  
  // Countries
  static const List<Map<String, String>> countries = [
    {'name': 'المملكة العربية السعودية', 'code': '+966', 'flag': '🇸🇦'},
    {'name': 'الإمارات العربية المتحدة', 'code': '+971', 'flag': '🇦🇪'},
    {'name': 'الكويت', 'code': '+965', 'flag': '🇰🇼'},
    {'name': 'البحرين', 'code': '+973', 'flag': '🇧🇭'},
    {'name': 'قطر', 'code': '+974', 'flag': '🇶🇦'},
    {'name': 'عُمان', 'code': '+968', 'flag': '🇴🇲'},
    {'name': 'مصر', 'code': '+20', 'flag': '🇪🇬'},
    {'name': 'الأردن', 'code': '+962', 'flag': '🇯🇴'},
  ];
}
