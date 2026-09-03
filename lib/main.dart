import 'package:flutter/material.dart';

void main() {
  runApp(const MyApp());
}

class MyApp extends StatefulWidget {
  const MyApp({super.key});

  @override
  State<MyApp> createState() => _MyAppState();
}

class _MyAppState extends State<MyApp> {
  TextEditingController taskController = TextEditingController();

  List<String> tasks = [];
  List<bool> taskCompleted = [];

  @override
  Widget build(BuildContext context) {
    return MaterialApp(
      home: Scaffold(
        appBar: AppBar(
          title: Text(
            'My Task Manager',
          ),
        ),
        body: Column(
          children: [
            SizedBox(
              height: 20,
            ),

            Text(
              'My Tasks',
              style: TextStyle(
                fontSize: 24,
                fontWeight: FontWeight.bold,
              ),
            ),

            SizedBox(
              height: 20,
            ),

            Padding(
              padding: EdgeInsets.all(16),
              child: TextField(
                controller: taskController,
                decoration: InputDecoration(
                  hintText: 'Enter a new task',
                  border: OutlineInputBorder(),
                ),
              ),
            ),

            ElevatedButton(
              onPressed: () {
                setState(() {
                  tasks.add(taskController.text);
                  taskCompleted.add(false);
                  taskController.clear();
                });
              },
              child: Text(
                'Add Task',
              ),
            ),

            SizedBox(
              height: 20,
            ),

            Expanded(
              child: ListView.builder(
                itemCount: tasks.length,
                itemBuilder: (context, index) {
                  return Row(
                    children: [
                      Checkbox(
                        value: taskCompleted[index],
                        onChanged: (value) {
                          setState(() {
                            taskCompleted[index] = value ?? false;
                          });
                        },
                      ),

                      Expanded(
                        child: Text(
                          tasks[index],
                          style: TextStyle(
                            decoration: taskCompleted[index]
                                ? TextDecoration.lineThrough
                                : TextDecoration.none,
                          ),
                        ),
                      ),

                      IconButton(
                        onPressed: () {
                          setState(() {
                            tasks.removeAt(index);
                            taskCompleted.removeAt(index);
                          });
                        },
                        icon: Icon(
                          Icons.delete,
                        ),
                      ),
                    ],
                  );
                },
              ),
            ),
          ],
        ),
      ),
    );
  }
}
