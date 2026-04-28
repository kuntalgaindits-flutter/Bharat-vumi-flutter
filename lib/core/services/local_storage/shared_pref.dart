import 'package:shared_preferences/shared_preferences.dart';

abstract class SharedPref {
  final Future<SharedPreferences> prefs = SharedPreferences.getInstance();

  // write local storage methods here
  // for login or not
  void setLoginStatus(bool status);
  Future<bool> getLoginStatus();

  // for authentication token
  void setUserAuthToken(String authToken);
  Future<String> getUserAuthToken();

  void setLmsAuthToken(String authToken);
  Future<String> getLmsAuthToken();

  void setId(String id);
  Future<String> getId();

  // for userType(teacher/student/parent)
  void setUserType(String userType);
  Future<String> getUserType();

  // for default session id
  void setUserDefaultSession(String defaultSession);
  Future<String> getUserDefaultSession();

  //stores the userId for eg: SA-ST-0001
  void setUserId(String rollId);
  Future<String> getUserId();

  // stores mongodb _id for eg: 68f9f75006f439a2c13f47d1
  void setLmsId(String id);
  Future<String> getLmsId();

  // stores library card id _id for eg: 68f9f75006f439a2c13f47d1
  void setLibraryCardId(String id);
  Future<String> getLibraryCardId();

  // stores common items of permissionList and SAParmission list sent from backend
  void setPermissionList(List<String> data);
  Future<List<String>> getPermissionList();

  // for dark mode
  Future<void> setDarkMode(bool isDark);
  Future<bool> getDarkMode();

  //clears all the entries from the sharedpref
  void clearOnLogout();
}
