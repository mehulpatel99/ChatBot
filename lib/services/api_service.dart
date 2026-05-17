import 'dart:convert';
import 'dart:io';
import 'package:flutter/foundation.dart';
import 'package:flutter/material.dart';
import 'package:http/http.dart';
import 'package:meta/meta.dart';
import 'package:http/http.dart' as http;
import '../../utils/LogHelper.dart';
import '../resources/global_context.dart';
import '../utils/CommonMethods.dart';
import '../utils/SessionManager.dart';
import 'app_exception.dart';
import 'server_config.dart';

class ApiService extends ServerConfig {

  String apiToken = "Token a4b36ddce3d6583:2ddf928346e61ec";

  @override
  Future get({required String requestCode, String? baseUrl, bool isHeader = false}) async {
    // baseUrl = await CommonMethods.getDynamicBaseUrl(portion);
    // var jsonUrl = await CommonMethods.getDynamicBaseUrl(portion);
    // baseUrl = "http://192.168.1.131:" + jsonUrl;
    baseUrl ??= ServerConfig.BASE_URL;

    dynamic responseJson;
    String apiToken =
        "Token a4b36ddce3d6583:8f5fd06ae168175"; //await SessionManager.getStringData(SessionManager.API_TOKEN);
    String sessionId = await SessionManager.getStringData(SessionManager.COOKIE);
    // apiToken = "eyJhbGciOiJIUzI1NiIsInR5cCI6IkpXVCJ9.eyJ1aWQiOiIyIiwidW9pZCI6IjUwIiwidXNlcm5hbWUiOiJzdXBlcmFkbWluQHJlc3Bvcy5jb20iLCJyb2xlaWQiOiIxIiwiaWF0IjoxNzM3MTE1MzQ5LCJleHAiOjE3MzcyMDE3NDl9.-ds8XQf4gByG1sztwxQGKZJfQ477WV9HQWajWerUa28";
    Map<String, String> header = isHeader
        ? {
            "Content-Type": "application/json",
            HttpHeaders.authorizationHeader: "$apiToken",
          }
        // : {"Content-Type": "application/json"};
        : {"Cookie": "sid=${sessionId ?? ''}", "Content-Type": "application/json", "Accept": "application/json"};
    try {
      var apiUrl = baseUrl + requestCode;
      // var apiUrl = baseUrl.isNotEmpty ? baseUrl + requestCode : BASE_URL + requestCode;
      // var apiUrl = "http://192.168.1.135:5000/api/" + url;
      final response = await http.get(
            Uri.parse(apiUrl),
            headers: header,
          )
          .timeout(const Duration(seconds: 60));
      LogHelper("get apiUrl : $apiUrl");
      int i = 0;
      header.forEach((key, value) {
        i++;
        LogHelper("header $i => $key : $value");
      });
      responseJson = returnResponse(response);
    } on SocketException {
      throw FetchDataException('No Internet Connection');
    }
    LogHelper("responseJson : ${jsonEncode(responseJson)}");
    return responseJson;
  }

  Future post({
    required String requestCode,
    required Map<String, dynamic> params,
    String baseUrl = '',
    bool isHeader = false,
    bool isLogin = false,
  }) async {
    // baseUrl = ServerConfig.BASE_URL;
    baseUrl = ServerConfig.GEMINI_URL;

    LogHelper("Url ${baseUrl}");
    dynamic responseJson;
    bool isInternet = await CommonMethods.isInternetConnected();
    // String apiToken = "Token a4b36ddce3d6583:8f5fd06ae168175";//await SessionManager.getStringData(SessionManager.API_TOKEN);
   String sessionId = await SessionManager.getStringData(SessionManager.COOKIE);
    Map<String, String> header =   {"Content-Type": "application/json"};
    // isHeader ? {"Content-Type": "application/json", HttpHeaders.authorizationHeader: apiToken}
        // : {"Cookie": "sid=${sessionId ?? ''}", "Content-Type": "application/json", "Accept": "application/json"};

    if (isInternet) {
      try {
        var apiUrl = baseUrl + requestCode;
        // var apiUrl = baseUrl.isNotEmpty ? baseUrl + requestCode : BASE_URL + requestCode;
        final response = await http.post(
              Uri.parse(apiUrl), headers: header,
              body: jsonEncode(params),
              // body: jsonEncode({"title": title, "body": body}),
            )
            .timeout(const Duration(seconds: 60));
        LogHelper("post apiUrl : $apiUrl");
        int i = 0;
        header.forEach((key, value) {
          i++;
          LogHelper("header $i => $key : $value");
        });
        LogHelper("params : ${jsonEncode(params)}");
        responseJson = returnResponse(response, isLogin: isLogin);
        LogHelper("response : ${jsonEncode(responseJson)}");
      } on SocketException {
        throw FetchDataException('SocketException : No Internet Connection');
      }
    } else {
      LogHelper("No internet");
    }
    return responseJson;
  }

  Future put(
      {required String requestCode,
      required Map<String, dynamic> params,
      String baseUrl = '',
      bool isHeader = false}) async {
    baseUrl = ServerConfig.BASE_URL;
    String sessionId = await SessionManager.getStringData(SessionManager.COOKIE);

    dynamic responseJson;
    bool isInternet = await CommonMethods.isInternetConnected();
    String apiToken =
        "Token a4b36ddce3d6583:8f5fd06ae168175"; //await SessionManager.getStringData(SessionManager.API_TOKEN);
    Map<String, String> header = isHeader
        ? {"Content-Type": "application/json", HttpHeaders.authorizationHeader: apiToken}
        // : {"Content-Type": "application/json"};
        : {"Cookie": "sid=${sessionId ?? ''}", "Content-Type": "application/json", "Accept": "application/json"};
    if (isInternet) {
      try {
        var apiUrl = baseUrl + requestCode;
        // var apiUrl = baseUrl.isNotEmpty ? baseUrl + requestCode : BASE_URL + requestCode;
        final response = await http.put(
              Uri.parse(apiUrl),
              headers: header,
              body: jsonEncode(params),
              // body: jsonEncode({"title": title, "body": body}),
            )
            .timeout(const Duration(seconds: 60));
        LogHelper("put apiUrl : $apiUrl");
        int i = 0;
        header.forEach((key, value) {
          i++;
          LogHelper("header $i => $key : $value");
        });
        LogHelper("params : ${jsonEncode(params)}");
        responseJson = returnResponse(response);
        LogHelper("response : ${jsonEncode(responseJson)}");
      } on SocketException {
        throw FetchDataException('SocketException : No Internet Connection');
      }
    }
    return responseJson;
  }

  Future patch({
    required String requestCode,
    required Map<String, dynamic> params,
    String baseUrl = '',
    bool isHeader = false,
  }) async {
    baseUrl = ServerConfig.BASE_URL;
    String sessionId = await SessionManager.getStringData(SessionManager.COOKIE);

    dynamic responseJson;
    bool isInternet = await CommonMethods.isInternetConnected();
    String apiToken =
        "Token a4b36ddce3d6583:8f5fd06ae168175"; // await SessionManager.getStringData(SessionManager.API_TOKEN);

    Map<String, String> header = isHeader
        ? {"Content-Type": "application/json", HttpHeaders.authorizationHeader: apiToken}
        : {"Cookie": "sid=${sessionId ?? ''}", "Content-Type": "application/json", "Accept": "application/json"};

    if (isInternet) {
      try {
        var apiUrl = baseUrl + requestCode;
        final response = await http.patch(
              Uri.parse(apiUrl),
              headers: header,
              body: jsonEncode(params),
            )
            .timeout(const Duration(seconds: 60));

        LogHelper("patch apiUrl : $apiUrl");
        int i = 0;
        header.forEach((key, value) {
          i++;
          LogHelper("header $i => $key : $value");
        });
        LogHelper("params : ${jsonEncode(params)}");

        responseJson = returnResponse(response);
        LogHelper("response : ${jsonEncode(responseJson)}");
      } on SocketException {
        throw FetchDataException('SocketException : No Internet Connection');
      }
    }

    return responseJson;
  }

  Future delete({required String requestCode, String baseUrl = '', bool isHeader = false}) async {
    baseUrl = ServerConfig.BASE_URL;
    String sessionId = await SessionManager.getStringData(SessionManager.COOKIE);

    dynamic responseJson;
    String apiToken =
        "Token a4b36ddce3d6583:8f5fd06ae168175"; //await SessionManager.getStringData(SessionManager.API_TOKEN);
    // apiToken = "eyJhbGciOiJIUzI1NiIsInR5cCI6IkpXVCJ9.eyJ1aWQiOiIyIiwidW9pZCI6IjUwIiwidXNlcm5hbWUiOiJzdXBlcmFkbWluQHJlc3Bvcy5jb20iLCJyb2xlaWQiOiIxIiwiaWF0IjoxNzM3MTE1MzQ5LCJleHAiOjE3MzcyMDE3NDl9.-ds8XQf4gByG1sztwxQGKZJfQ477WV9HQWajWerUa28";
    Map<String, String> header = isHeader
        ? {
            "Content-Type": "application/json",
            HttpHeaders.authorizationHeader: "$apiToken",
          }
        // : {"Content-Type": "application/json"};
        : {"Cookie": "sid=${sessionId ?? ''}", "Content-Type": "application/json", "Accept": "application/json"};
    try {
      var apiUrl = baseUrl + requestCode;
      // var apiUrl = baseUrl.isNotEmpty ? baseUrl + requestCode : BASE_URL + requestCode;
      // var apiUrl = "http://192.168.1.135:5000/api/" + url;
      final response = await http.delete(
            Uri.parse(apiUrl),
            headers: header,
          )
          .timeout(const Duration(seconds: 60));
      LogHelper("delete apiUrl : $apiUrl");
      int i = 0;
      header.forEach((key, value) {
        i++;
        LogHelper("header $i => $key : $value");
      });
      responseJson = returnResponse(response);
      LogHelper("responseJson : ${jsonEncode(responseJson)}");
    } on SocketException {
      throw FetchDataException('No Internet Connection');
    }
    return responseJson;
  }

  Future uploadFile({
    required String filePath,
  }) async {
    String baseUrl = ServerConfig.BASE_URL;
    String apiUrl = "${baseUrl}method/upload_file";

    String apiToken = "Token a4b36ddce3d6583:2ddf928346e61ec";
    String sessionId = await SessionManager.getStringData(SessionManager.COOKIE);

    var headers = {
      "Cookie": "sid=${sessionId ?? ''}",
      HttpHeaders.authorizationHeader: apiToken,
      "Accept": "application/json",
    };

    var request = http.MultipartRequest("POST", Uri.parse(apiUrl));
    request.headers.addAll(headers);

    // ------ Add file ------
    request.files.add(
      await http.MultipartFile.fromPath(
        'file',
        filePath,
        filename: filePath.split('/').last,
      ),
    );

    // ------ Add fields ------
    request.fields['is_private'] = "0"; // "0"
    request.fields['folder'] = "Home";        // "Home"

    LogHelper("Uploading => $filePath");
    LogHelper("URL => $apiUrl");

    http.StreamedResponse res = await request.send();
    String responseBody = await res.stream.bytesToString();

    LogHelper("Upload Response => $responseBody");

    if (res.statusCode == 200) {
      return jsonDecode(responseBody);
    } else {
      throw Exception("File upload failed: ${res.statusCode}");
    }
  }



  @visibleForTesting
  dynamic returnResponse(http.Response response, {bool isLogin = false}) {
    LogHelper("response : ${response.body}");
    LogHelper("response.statusCode : ${response.statusCode}");
    dynamic responseJson = jsonDecode(response.body);
    switch (response.statusCode) {
      case 200 || 201 || 202:
        LogHelper("response.Cookies ${response.headers['cookie']}");
        if (isLogin) {
          getCookie(response);
        }
        return responseJson;
      case 301 || 302:
        var url = response.headers['location'].toString();
        http.get(Uri.parse(url), headers: {}).then((resp) {
          dynamic responseJson = jsonDecode(resp.body);
          return responseJson;
        });
      case 400:
        showError(responseJson, 400);
        throw BadRequestException(response.body.toString());
      case 401:
        showError(responseJson, 401);
        throw FetchDataException(jsonDecode(response.body)['message'] ?? 'Invalid Token');
      case 403:
        showError(responseJson, 403);
        throw UnauthorisedException(response.body.toString());
      case 404:
        showError(responseJson, 404);
        throw UnauthorisedException(response.body.toString());
      case 500:
      default:
        showError(responseJson, 500);
        throw FetchDataException(
            'Error occured while communication with server with status code : ${response.statusCode}');
    }
  }

  void getCookie(Response response) {
    if (response.statusCode == 200 || response.statusCode == 201) {
      // Extract session ID from the response headers
      String? rawCookie = response.headers['set-cookie'];
      String? sessionId;

      if (rawCookie != null) {
        List<String> cookies = rawCookie.split(';');
        for (var cookie in cookies) {
          if (cookie.startsWith('sid=')) {
            sessionId = cookie.split('=')[1];
            break;
          }
        }
      }

      if (sessionId != null) {
        SessionManager.setStringData(SessionManager.COOKIE, sessionId);
        // SharedPreferences prefs = await SharedPreferences.getInstance();
        // await prefs.setString('session_id', sessionId);
        LogHelper("Login Successful! Session ID: $sessionId");
      } else {
        LogHelper("Failed to get session ID.");
      }
    } else {
      LogHelper("Login Failed: ${response.body}");
    }
  }

  showError(dynamic responseJson, int statusCode) {
    WidgetsBinding.instance.addPostFrameCallback((_) {
      var error = getErrorMessage(responseJson, statusCode);
      // var error = (responseJson?['message'] ?? responseJson?['exception'].toString().replaceAll("frappe.exceptions.ValidationError: ", "").replaceAll("frappe.exceptions.DataError: ", "")) ?? ((statusCode == 401) ? "Invalid Token" : "Something went wrong");
      // var error = (responseJson?['exception'].toString().split(":").last) ??
          ((statusCode == 401) ? "Invalid Token" : "Something went wrong");
      LogHelper("Api Error ::: $error");
      if (ContextService.navigatorContext.mounted) {
        // CommonMethods.showError(context, error);

        if(((responseJson?['session_expired'] ?? 0) == 1) || (error == "Invalid Token")){
          CommonMethods.logOut(ContextService.navigatorContext);
          CommonMethods.showFlushBar(ContextService.navigatorContext, msg_: "Session expired! login again", status_: false, icon_: Icons.error);

        }else {
          CommonMethods.showFlushBar(ContextService.navigatorContext, msg_: error, status_: false, icon_: Icons.error);
        }
      } else {
        LogHelper("Context is no available so message not show");
      }

    });
  }

  String getErrorMessage(Map<String, dynamic>? responseJson, int statusCode) {
    if (responseJson == null) {
      return statusCode == 401 ? "Invalid Token" : "Something went wrong";
    }

    // Check for direct message
    if (responseJson['message'] != null) {
      return responseJson['message'].toString();
    }

    // Parse _server_messages
    if (responseJson['_server_messages'] != null) {
      try {
        // First decode: string to list
        var serverMessages = jsonDecode(responseJson['_server_messages']);

        if (serverMessages is String) {
          // Second decode: string to object
          var messageObj = jsonDecode(serverMessages);
          if (messageObj['message'] != null) {
            return messageObj['message'].toString();
          }
        } else if (serverMessages is List && serverMessages.isNotEmpty) {
          // If it's already a list, decode the first item
          var messageObj = jsonDecode(serverMessages[0]);
          if (messageObj['message'] != null) {
            return messageObj['message'].toString();
          }
        }
      } catch (e) {
        LogHelper('Error parsing server messages: $e');
      }
    }

    // Check for exception
    if (responseJson['exception'] != null) {
      return responseJson['exception']
          .toString()
          .replaceAll("frappe.exceptions.ValidationError: ", "")
          .replaceAll("frappe.exceptions.DataError: ", "");
    }

    // Default fallback
    return statusCode == 401 ? "Invalid Token" : "Something went wrong";
  }

}
