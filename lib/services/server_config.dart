
abstract class ServerConfig {
  // static const String GeminiKey = "AIzaSyA_aSRfqTgDKcki9uvS8lRodJbyEzFness";
  static const String GeminiKey = "AIzaSyB0Vsw0v8jE0sg5IwM54rl1kLBDRG23A5E";
  static String SERVER_URL = '';

  static const String API = "/api/";
  static String BASE_URL = SERVER_URL + API;

  static String GEMINI_URL =
      'https://generativelanguage.googleapis.com/v1beta/models/gemini-2.5-flash:generateContent?key=$GeminiKey';


  Future<dynamic> get({required String requestCode, String baseUrl = '', bool isHeader = true}); // pass api endPoint

  Future<dynamic> delete  ({required String requestCode, String baseUrl = '', bool isHeader = true}); // pass api endPoint

  Future<dynamic> post(
      {required String requestCode,
      required Map<String, dynamic> params,
      String baseUrl = '',
      bool isHeader = true, bool isLogin = false}); // pass api endPoint & params

  Future<dynamic> put(
        {required String requestCode,
        required Map<String, dynamic> params,
        String baseUrl = '',
        bool isHeader = true}); // pass api endPoint & params

  Future<dynamic> patch(
      {required String requestCode,
        required Map<String, dynamic> params,
        String baseUrl = '',
        bool isHeader = true}); // pass api endPoint & params

  Future<dynamic>  uploadFile({
    required String filePath,
  });
// Future<dynamic> putResponse(String url, Map<String, dynamic> params);

// Future<dynamic> deleteResponse(String url, Map<String, dynamic> params);
}
