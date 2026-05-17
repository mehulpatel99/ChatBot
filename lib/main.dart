import 'package:chatbot/resources/global_context.dart';
import 'package:chatbot/utils/LogHelper.dart';
import 'package:chatbot/values/Color.dart';
import 'package:chatbot/values/ConstantLabels.dart';
import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';

import 'ChatModule/chat_bloc.dart';
import 'ChatModule/chat_view.dart';

void main() {
  runApp(
    BlocProvider(
      create: (_) => ChatBloc(),
      child: const MyApp(),
    ),
  );
}
class MyApp extends StatefulWidget {
  const MyApp({super.key});

  @override
  State<MyApp> createState() => _MyAppState();
}

class _MyAppState extends State<MyApp> {
  // This widget is the root of your application.
  var screenWidth;
  var screenHeight;
  @override
  void initState() {
    // TODO: implement initState
    super.initState();
  }


  @override
  Widget build(BuildContext context) {
    /// For Global Context -----------------------
    ContextService().setContext(context);

    screenWidth = MediaQuery.of(context).size.width;
    screenHeight = MediaQuery.of(context).size.height;

    LogHelper("screenWidth : $screenWidth");
    LogHelper("screenHeight : $screenHeight");

    return ScreenUtilInit(
      // designSize: Size(screenWidth, screenHeight), // Base design dimensions
        designSize: const Size(360, 690), // Base design dimensions
        builder: (context, child) {
          return MaterialApp(
            title: ConstantLabels.appName,
            navigatorKey: ContextService.navigatorKey,
            // initialRoute: userId.isNotEmpty ? RoutesName.dashboard : RoutesName.login,
            debugShowCheckedModeBanner: false,//kDebugMode,
            theme: ThemeData(
              progressIndicatorTheme: ProgressIndicatorThemeData(color: primaryColor1),
              colorScheme: ColorScheme.fromSeed(seedColor: Colors.deepPurple),
              useMaterial3: true,
              textTheme: TextTheme(
                bodyLarge: TextStyle(
                  fontSize: (screenWidth > 500) ? 16.sp : 14.sp, // Example of tablet vs mobile logic
                ),
              ),
            ),
            home: ChatScreen(),
            // home:  const OpeningClosingFormScreen(),
          );
        });
  }
}



