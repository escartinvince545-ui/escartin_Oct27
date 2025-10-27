import 'dart:math';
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
  final List<String> activities = [
    'Play Basketball',
    'Training',
    'Watch Anime',
    'Sleeping',
  ];

  final List<String> hobbyPool = [
    'Swimming',
    'Running',
    'Reading Books',
    'Cycling',
    'Cooking',
    'Painting',
    'Gardening',
    'Dancing',
    'Hiking',
    'Photography',
    'Playing Guitar',
    'Playing Chess',
  ];

  final Random _random = Random();

  void removeActivity(String activity) {
    setState(() {
      activities.remove(activity);
    });
  }

  void addActivity() {
    setState(() {
      // Pick a random hobby from the list
      String newActivity = hobbyPool[_random.nextInt(hobbyPool.length)];
      activities.add(newActivity);
    });
  }

  @override
  Widget build(BuildContext context) {
    return MaterialApp(
      debugShowCheckedModeBanner: false,
      home: Scaffold(
        appBar: AppBar(
          title: const Text('List Cycle Example'),
          backgroundColor: Colors.deepPurple,
        ),
        body: ListView(
          children: activities
              .map(
                (item) => ActivityItem(
                  activityName: item,
                  deleteFunction: removeActivity,
                ),
              )
              .toList(),
        ),
        floatingActionButton: FloatingActionButton(
          backgroundColor: Colors.deepPurple,
          onPressed: addActivity,
          child: const Icon(Icons.add),
        ),
      ),
    );
  }
}

class ActivityItem extends StatelessWidget {
  final String activityName;
  final Function(String) deleteFunction;

  const ActivityItem({
    super.key,
    required this.activityName,
    required this.deleteFunction,
  });

  @override
  Widget build(BuildContext context) {
    return Card(
      margin: const EdgeInsets.symmetric(vertical: 6, horizontal: 10),
      child: ListTile(
        title: Text(activityName),
        trailing: IconButton(
          icon: const Icon(Icons.delete, color: Colors.red),
          onPressed: () => deleteFunction(activityName),
        ),
      ),
    );
  }
}
