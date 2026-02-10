import 'package:creating_first_project_alhamdulillah/Pages_or_Scareens/Home_page.dart';
import 'package:creating_first_project_alhamdulillah/Pages_or_Scareens/login_page.dart';
import 'package:creating_first_project_alhamdulillah/utills/routes.dart';
import 'package:creating_first_project_alhamdulillah/widgets/themes.dart';
import 'package:flutter/material.dart';

void main() {
  runApp(const MyApp());
}

class MyApp extends StatelessWidget {
  const MyApp({super.key});

  @override
  Widget build(BuildContext context) {
    return MaterialApp(
      themeMode: ThemeMode.light,
      theme: MyTheme.lightTheme(context),
      darkTheme: ThemeData(brightness: .dark),
      initialRoute: MyRoutes.homeRoute,
      routes: {
        "/": (context) => LoginPage(),
        MyRoutes.homeRoute: (context) => HomePage(),
        MyRoutes.loginRoute: (context) => LoginPage(),
      },
    );
  }
}
