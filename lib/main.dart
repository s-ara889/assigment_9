import 'package:flutter/material.dart';
import 'package:assigment_9/screens/home_screen.dart';
import 'package:assigment_9/screens/add_screen.dart';
import 'package:assigment_9/screens/profile_screen.dart';
import 'package:assigment_9/widgets/Task_manager_bar.dart';
import 'package:assigment_9/models/task.dart';

void main() {
  runApp(const TaskApp());
}

class TaskApp extends StatelessWidget {
  const TaskApp({super.key});

  @override
  Widget build(BuildContext context) {
    return const MaterialApp(
      debugShowCheckedModeBanner: false,
      home: HomePage(),
    );
  }
}

class HomePage extends StatefulWidget {
  const HomePage({super.key});

  @override
  State<HomePage> createState() => _HomePageState();
}

class _HomePageState extends State<HomePage> {
  int currentIndex = 0;

  List<Task> tasks = [];

  void addTask(Task task) {
    setState(() {
      tasks.add(task);
    });
  }

  void toggleTask(String id) {
    setState(() {
      final task = tasks.firstWhere((t) => t.id == id);
      task.isCompleted = !task.isCompleted;
    });
  }

  void uncompleteTask(String id) {
    setState(() {
      final task = tasks.firstWhere((t) => t.id == id);
      task.isCompleted = false;
    });
  }

  @override
  Widget build(BuildContext context) {
    final screens = [
      HomeScreen(
        tasks: tasks,
        onToggle: toggleTask,
        onUncomplete: uncompleteTask,
      ),
      const SizedBox(),
      const ProfileScreen(),
    ];

    return Scaffold(
      appBar: AppBar(
        title: const TaskManagerBar(),
        centerTitle: true,
      ),

      body: screens[currentIndex],

      bottomNavigationBar: BottomNavigationBar(
        currentIndex: currentIndex,
        onTap: (index) async {
          if (index == 1) {

            final result = await Navigator.push(
              context,
              MaterialPageRoute(
                builder: (context) => AddScreen(
                  onTaskAdded: addTask,
                ),
              ),
            );
            return;
          }

          setState(() {
            currentIndex = index;
          });
        },
        selectedItemColor: Colors.red,
        items: const [
          BottomNavigationBarItem(
            icon: Icon(Icons.home),
            label: 'Home',
          ),
          BottomNavigationBarItem(
            icon: Icon(Icons.add),
            label: 'Add',
          ),
          BottomNavigationBarItem(
            icon: Icon(Icons.person),
            label: 'Profile',
          ),
        ],
      ),
    );
  }
}