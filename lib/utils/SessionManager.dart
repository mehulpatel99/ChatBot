import 'dart:async';
import 'dart:convert';

import 'package:shared_preferences/shared_preferences.dart';

import '../ChatModule/chat_state.dart';

class SessionManager {
  /*--------------- StoreRoom -----------------*/


  static const String THEME_COLOR = 'themeColor';
  static const String IS_GRADIENT_ENABLED = 'GradientEnabled';
  static const String PRIMARY_THEME_COLOR = 'PrimaryThemeColor';
  static const String TOP_BAR_BACKGROUND_COLOR = 'TopBarBackgroundColor';
  static const String TOP_BAR_TEXT_COLOR = 'TopBarTextColor';
  static const String BOTTOM_BAR_BACKGROUND_COLOR = 'BottomBarBackgroundColor';
  static const String BOTTOM_BAR_ACTIVE_COLOR = 'BottomBarActiveColor';
  static const String BOTTOM_BAR_INACTIVE_COLOR = 'BottomBarInactiveColor';
  static const String GRADIENT_STARTING_COLOR = 'GradientStartingColor';
  static const String GRADIENT_MIDDLE_COLOR = 'GradientMiddleColor';
  static const String GRADIENT_ENDING_COLOR = 'GradientEndingColor';



  static const String DYNAMIC_SERVER_URL = 'dynamicBaseUrl';
  static const String DYNAMIC_SERVER_URL_JSON = 'dynamicBaseUrlJson';
  static const String STORE_NAME = 'storeName';
  static const String STORE_PINCODE = 'storePincode';

  static const String USER_TYPE = 'userType';
  static const String USER_ID = 'userId';
  static const String ORG_ID = 'orgId';
  static const String ROLE_ID = 'roleid';
  static String USER_ROLE = "user_role";
  static const String UL_ID = 'ulid';
  static const String UID = 'uid';
  static const String UAID = 'uaid';
  static const String FCM_TKN = 'fcmToken';
  static const String USER_NAME = 'username';
  static const String ORG_NAME = 'orgname';
  static const String USER_FULL_ADDRESS = 'userfulladdress';
  static const String USER_NUMBER = 'mobno';
  static const String GUEST_UID = 'guestId';
  static const String COOKIE = 'Cookie';


  static const String API_TOKEN = 'apiToken';
  static const String FULL_NAME = 'userName';
  static const String FIRST_NAME = 'firstName';
  static const String LAST_NAME = 'lastName';
  static const String EMAIL = 'email';
  static const String PROFILE = 'profile';
  static const String MOBILE = 'mobileNo';
  static const String CUSTOMER_AVATAR = 'customerAvatar';

  static const String ADDRESS = 'address';
  static const String CITY = 'city';
  static const String STATE = 'state';
  static const String COUNTRY = 'country';
  static const String ZIPCODE = 'zipcode';
  static const String LATITUDE = 'latitude';
  static const String LONGITUDE = 'longitude';
  static const String SAVED_LOCATION = 'savedLocation';
  static const String SAVED_LOCATION_ARRAY = 'savedLocationArray';
  static const String CURRENCY = 'currency';
  static const String CURRENCY_ID = 'currencyId';
  static const String LANGUAGE = 'language';
  static const String LANGUAGE_ID = 'languageId';

  static const String CART = 'cart';
  static const String CATEGORY_LIST = 'category';


  /// For cart-------------------
  static const String CART_LIST = 'cartList';
  static const String TABLE_CART_LIST = 'tableCartList';
  // static const String GUEST_UID = 'guestUid';
  static const String WAITER_UID = 'waiterUid';

  static String  CHAT_HISTORY = "chat_history";

  // static const String TABLE_ID = 'tableId';
  // static const String TABLE_BOOKING_ID = 'bookingId';

  static void setStringData(String key, String val) async {
    final prefs = await SharedPreferences.getInstance();
    prefs.setString(key, val);
  }

  static Future<String> getStringData(String key) async {
    final prefs = await SharedPreferences.getInstance();
    return prefs.getString(key) ?? "";
  }

  static void setIntData(String key, int val) async {
    final prefs = await SharedPreferences.getInstance();
    prefs.setInt(key, val);
  }

  static Future<int> getIntData(String key) async {
    final prefs = await SharedPreferences.getInstance();
    return prefs.getInt(key) ?? 0;
  }

  static void setBooleanData(String key, bool val) async {
    final prefs = await SharedPreferences.getInstance();
    prefs.setBool(key, val);
  }

  static Future<bool> getBooleanData(String key) async {
    final prefs = await SharedPreferences.getInstance();
    return prefs.getBool(key) ?? false;
  }

  static void setListDynamicData(String key, String val) async {
    // LogHelper("val : $val");
    final prefs = await SharedPreferences.getInstance();
    // LogHelper("beforeSaveShared..." + prefs.getStringList(key).length.toString());
    prefs.setString(key, json.encode(val));
    // LogHelper("afterSavedShared...${prefs.getStringList(key)!.length}");
  }

  static Future<String> getListDynamicData(String? key) async {
    final prefs = await SharedPreferences.getInstance();
    // LogHelper("getSavedShared...${json.decode(prefs.getString(key!)!)}");
    return json.decode(prefs.getString(key!)!);
  }

  static void setUserData(String key, String value) async {
    final prefs = await SharedPreferences.getInstance();
    prefs.setString(key, json.encode(value));
  }

  static Future<String> getUserData(String? key) async {
    final prefs = await SharedPreferences.getInstance();
    return json.decode(prefs.getString(key!)!);
  }

  static void setStringListData(String key, String stringList) async {
    final prefs = await SharedPreferences.getInstance();
    prefs.setString(key, json.encode(stringList));
  }

  static Future<String> getStringListData(String? key) async {
    final prefs = await SharedPreferences.getInstance();
    return json.decode(prefs.getString(key!)!);
  }

  static Future<bool> removeString(String? key) async {
    final prefs = await SharedPreferences.getInstance();
    return prefs.remove(key!); // ?? false;
  }

  static Future<bool> clearSession() async {
    var prefs = await SharedPreferences.getInstance();
    return prefs.clear();// ?? false;
  }

  static read(String? key) async {
    final prefs = await SharedPreferences.getInstance();
    return json.decode(prefs.getString(key!)!);
  }

  static save(String key, value) async {
    final prefs = await SharedPreferences.getInstance();
    prefs.setString(key, json.encode(value));
  }

  remove(String key) async {
    final prefs = await SharedPreferences.getInstance();
    prefs.remove(key);
  }

  static Future<void> saveChats(
      String key,
      List<ChatMessage> chats,
      ) async {

    final prefs =
    await SharedPreferences.getInstance();

    // Convert object list -> String list
    List<String> chatList = chats.map((chat) {
                return jsonEncode(chat.toJson());
              }).toList();

    await prefs.setStringList(key, chatList);
  }

  static Future<List<ChatMessage>> getChats(
      String key,
      ) async {

    final prefs =
    await SharedPreferences.getInstance();

    List<String> storedData =
        prefs.getStringList(key) ?? [];

    return storedData.map((chat) {

      return ChatMessage.fromJson(
        jsonDecode(chat),
      );

    }).toList();
  }

}
