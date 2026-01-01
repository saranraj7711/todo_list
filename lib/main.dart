import 'package:flutter/material.dart';
import 'package:provider/provider.dart';
import 'package:shared_preferences/shared_preferences.dart';
import 'package:todo_sqflite/provider/provider_module.dart';
import 'package:todo_sqflite/screens/db_helper.dart';
import 'package:todo_sqflite/screens/register.dart';
import 'package:todo_sqflite/screens/todoApp_screens/todoMainPage.dart';
import 'package:go_router/go_router.dart';
import 'navigation_apps/app_router.dart';

void main() {
  runApp(ChangeNotifierProvider(
    create: (context) => TodoProvider(),
    child: MyApp(),
  ));
}

class MyApp extends StatelessWidget {
  const MyApp({Key? key}) : super(key: key);

  @override
  Widget build(BuildContext context) {
    return MaterialApp.router(
      routerConfig: appRouter,
      debugShowCheckedModeBanner: false,
    );
  }
}
