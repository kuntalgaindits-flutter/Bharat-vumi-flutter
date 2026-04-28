class ApiEndPoint {
  static final ApiEndPoint _instance = ApiEndPoint._();

  ApiEndPoint._();

  factory ApiEndPoint() => _instance;

  /// ============ [BASE URL] ===============

  static const String baseurl = 'http://192.168.0.210:5000/api/web';
  static const String endpoint = 'http://192.168.0.210:5000';

  /// ============ [AUTH ENDPOINTS] ===============

  static const login = "$baseurl/login";
  static const register = "$baseurl/signup";
  static const logout = "$baseurl/logout";
  static const getLoggedInUser = "$baseurl/getLoggedInUser";

  /// ============ [FEED ENDPOINTS] ===============

  static const getCategoryList = "$baseurl/getAllCategories";
}
