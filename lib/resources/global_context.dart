import 'package:flutter/cupertino.dart';

class ContextService {
  static final ContextService _instance = ContextService._internal();
  factory ContextService() => _instance;

  ContextService._internal();

  late BuildContext context;

  void setContext(BuildContext ctx) {
    context = ctx;
  }

/// For navigation ----------------------------------------------------------------
  static final GlobalKey<NavigatorState> navigatorKey = GlobalKey<NavigatorState>();
  // static BuildContext get navigatorContext => navigatorKey.currentContext!;
  static BuildContext get navigatorContext => navigatorKey.currentState!.overlay!.context;

}
