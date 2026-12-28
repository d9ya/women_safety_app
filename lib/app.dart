// import 'package:flutter/cupertino.dart';
import 'package:material_ui/material_ui.dart';
// import 'package:womens_safety_app/pages/contact_page.dart';
// import 'package:womens_safety_app/pages/login_page.dart';
// import 'package:womens_safety_app/pages/otp_page.dart';
// import 'package:womens_safety_app/pages/permission_page.dart';
// import 'package:womens_safety_app/pages/signup_page.dart';
import 'package:womens_safety_app/pages/splashscreen_page.dart';
import 'package:womens_safety_app/theme/theme_data.dart';
// import 'package:womens_safety_app/pages/welcome_page.dart';

class MyApp extends StatelessWidget {
  const new({super.key});

  @override
  Widget build(BuildContext context) {
    return MaterialApp(
      debugShowCheckedModeBanner: false,
      theme: getApplicationTheme(),
      home: SplashscreenPage(),
    );
  }
}