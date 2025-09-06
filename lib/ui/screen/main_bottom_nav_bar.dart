import 'package:flutter/material.dart';
import 'package:hive/hive.dart';
import 'package:taskmanagerapp/ui/model/user_data.dart';
import 'package:taskmanagerapp/ui/screen/new_task_screen.dart';
import 'package:taskmanagerapp/ui/screen/progress_screen.dart';

import 'add_new_task_screen.dart';
import 'cancled_task_screen.dart';
import 'completed_task_screen.dart';
import 'login_screen.dart';

class BottomNavScreen extends StatefulWidget {
  const BottomNavScreen({super.key});

  @override
  State<BottomNavScreen> createState() => _BottomNavScreenState();
}

class _BottomNavScreenState extends State<BottomNavScreen> {
  int _selectedIndex = 0;

  final List<Widget> _screens = [
    NewTaskScreen(),
    ProgressScreen(),
    CompletedTaskScreen(),
    CancledTaskScreen(),
  ];

  void _onItemTapped(int index) {
    setState(() {
      _selectedIndex = index;
    });
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        backgroundColor: Theme.of(context).colorScheme.inversePrimary,
        title: Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            Text('Bappy Guria'),
            Text(
              'ranaguria12@gmail.com',
              style: TextStyle(fontSize: 14, letterSpacing: 0.8),
            ),
          ],
        ),
        actions: [
          IconButton(
            onPressed: () {
              var loginBox = Hive.box('loginData');
              loginBox.clear();
              Navigator.pushAndRemoveUntil(
                context,
                MaterialPageRoute(builder: (context) => LoginScreen()),
                (route) => false,
              );
            },
            icon: Icon(Icons.logout),
          ),
        ],
      ),
      floatingActionButton: FloatingActionButton(
        onPressed: () {
          Navigator.push(
            context,
            MaterialPageRoute(builder: (context) => AddNewTaskScreen()),
          );
        },
        child: Icon(Icons.add),
      ),
      body: _screens[_selectedIndex],
      bottomNavigationBar: BottomNavigationBar(
        type: BottomNavigationBarType.fixed,
        currentIndex: _selectedIndex,
        onTap: _onItemTapped,
        items: const [
          BottomNavigationBarItem(icon: Icon(Icons.task), label: "New"),
          BottomNavigationBarItem(icon: Icon(Icons.pending), label: "Progress"),
          BottomNavigationBarItem(
            icon: Icon(Icons.incomplete_circle),
            label: "Completed",
          ),
          BottomNavigationBarItem(icon: Icon(Icons.cancel), label: "Cancel"),
        ],
      ),
    );
  }
}
