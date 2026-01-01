import 'package:flutter/material.dart';
import 'package:go_router/go_router.dart';
import 'package:shared_preferences/shared_preferences.dart';

import '../../main.dart';
import '../login.dart';
import 'addPage.dart';
import 'completedPage.dart';
import 'homePage.dart';

class ToDoHomePage extends StatefulWidget {
  final Widget? child;
  const ToDoHomePage({super.key, this.child});

  @override
  State<ToDoHomePage> createState() => _ToDoHomePageState();
}

class _ToDoHomePageState extends State<ToDoHomePage> {
  // final List<Widget> _pages = [ToDoHome(), ToDoAdd(), ToDoComplete()];
  @override
  Widget build(BuildContext context) {
    final currentPath = GoRouterState.of(context).uri.toString();
    int _currentState = 0;
    if (currentPath == '/home') _currentState = 0;
    if (currentPath == '/add') _currentState = 1;
    if (currentPath == '/complete') _currentState = 2;

    return Scaffold(
      appBar: AppBar(
        title: Text('ToDo '),
        actions: [
          IconButton(
              onPressed: () async {
                final prefs = await SharedPreferences.getInstance();
                await prefs.clear();

                context.go('/login');
              },
              icon: Icon(
                Icons.logout,
              )),
        ],
      ),
      body: widget.child,
      bottomNavigationBar: BottomNavigationBar(
        currentIndex: _currentState,
        onTap: (value) {
          if (value == 0) context.go('/home');
          if (value == 1) context.go('/add');
          if (value == 2) context.go('/complete');
        },
        items: [
          BottomNavigationBarItem(icon: Icon(Icons.home), label: 'Home'),
          BottomNavigationBarItem(
              icon: Icon(Icons.add_circle_outline_sharp), label: 'Add'),
          BottomNavigationBarItem(
              icon: Icon(Icons.edit_calendar), label: 'Completed'),
        ],
      ),
    );
  }
}
