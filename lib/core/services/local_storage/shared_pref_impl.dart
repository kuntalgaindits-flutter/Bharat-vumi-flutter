import 'package:bharat_bhumi/core/services/local_storage/shared_pref.dart';
import 'package:shared_preferences/shared_preferences.dart';

class SharedPrefImpl extends SharedPref {
  final String _loginStatus = "loginStatus";
  final String _userAuthToken = "token";
  final String _lmsAuthToken = "lmsToken";
  final String _lmsId = "lmsId";
  final String _userType = "usertype";
  final String _userId = "userId";
  final String _id = "id";
  final String _libraryCardId = "libraryCardId";
  final String _defaultSession = "defaultSession";
  final String _darkMode = "darkMode";

  @override
  Future<bool> getDarkMode() async {
    final SharedPreferences prefs = await super.prefs;
    return prefs.getBool(_darkMode) ?? false;
  }

  @override
  Future<void> setDarkMode(bool isDark) async {
    final SharedPreferences prefs = await super.prefs;
    await prefs.setBool(_darkMode, isDark);
  }

  @override
  Future<bool> getLoginStatus() async {
    final SharedPreferences prefs = await super.prefs;
    return prefs.getBool(_loginStatus) ?? false;
  }

  @override
  void setLoginStatus(bool status) async {
    final SharedPreferences prefs = await super.prefs;
    prefs.setBool(_loginStatus, status);
  }

  @override
  Future<String> getUserAuthToken() async {
    final SharedPreferences prefs = await super.prefs;
    return prefs.getString(_userAuthToken) ?? "";
  }

  @override
  void setUserAuthToken(String token) async {
    final SharedPreferences prefs = await super.prefs;
    prefs.setString(_userAuthToken, token);
  }

  @override
  Future<String> getUserType() async {
    final SharedPreferences prefs = await super.prefs;
    return prefs.getString(_userType) ?? "";
  }

  @override
  void setUserType(String userType) async {
    final SharedPreferences prefs = await super.prefs;
    prefs.setString(_userType, userType);
  }

  @override
  Future<String> getUserDefaultSession() async {
    final SharedPreferences prefs = await super.prefs;
    return prefs.getString(_defaultSession) ?? "";
  }

  @override
  void setUserDefaultSession(String defaultSession) async {
    final SharedPreferences prefs = await super.prefs;
    prefs.setString(_defaultSession, defaultSession);
  }

  @override
  Future<String> getUserId() async {
    final SharedPreferences prefs = await super.prefs;
    return prefs.getString(_userId) ?? "";
  }

  @override
  Future<String> getId() async {
    final SharedPreferences prefs = await super.prefs;
    return prefs.getString(_id) ?? "";
  }

  @override
  void setUserId(String rollId) async {
    final SharedPreferences prefs = await super.prefs;
    prefs.setString(_userId, rollId);
  }

  @override
  Future<String> getLibraryCardId() async {
    final SharedPreferences prefs = await super.prefs;
    return prefs.getString(_libraryCardId) ?? "";
  }

  @override
  void setLibraryCardId(String id) async {
    final SharedPreferences prefs = await super.prefs;
    prefs.setString(_libraryCardId, id);
  }

  @override
  void setId(String id) async {
    final SharedPreferences prefs = await super.prefs;
    prefs.setString(_id, id);
  }

  @override
  void setPermissionList(List<String> data) async {
    final SharedPreferences prefs = await super.prefs;
    await prefs.setStringList("approval_permissions", data);
  }

  @override
  Future<List<String>> getPermissionList() async {
    final SharedPreferences prefs = await super.prefs;
    return prefs.getStringList("approval_permissions") ?? [];
  }

  @override
  void clearOnLogout() async {
    final SharedPreferences prefs = await super.prefs;
    for (String key in prefs.getKeys()) {
      prefs.remove(key);
    }
  }

  @override
  Future<String> getLmsAuthToken() async {
    final SharedPreferences prefs = await super.prefs;
    return prefs.getString(_lmsAuthToken) ?? "";
  }

  @override
  void setLmsAuthToken(String authToken) async {
    final SharedPreferences prefs = await super.prefs;
    prefs.setString(_lmsAuthToken, authToken);
  }

  @override
  Future<String> getLmsId() async {
    final SharedPreferences prefs = await super.prefs;
    return prefs.getString(_lmsId) ?? "";
  }

  @override
  void setLmsId(String id) async {
    final SharedPreferences prefs = await super.prefs;
    prefs.setString(_lmsId, id);
  }
}
