import 'package:flutter/material.dart';

/// สีหลักของแอปกิจกรรมนักศึกษา
const kBrandColor = Color(0xFF3949AB);

void main() {
  runApp(const CampusActivityApp());
}

class CampusActivityApp extends StatelessWidget {
  const CampusActivityApp({super.key});

  @override
  Widget build(BuildContext context) {
    return MaterialApp(
      title: 'Campus Activity',
      debugShowCheckedModeBanner: false,
      theme: ThemeData(colorScheme: .fromSeed(seedColor: kBrandColor)),
      home: const HomePage(title: 'กิจกรรมนักศึกษา'),
    );
  }
}

class HomePage extends StatefulWidget {
  const HomePage({super.key, required this.title});

  final String title;

  @override
  State<HomePage> createState() => _HomePageState();
}

class _HomePageState extends State<HomePage> {
  int _counter = 0;

  void _incrementCounter() {
    setState(() {
      _counter++;
    });
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        backgroundColor: Theme.of(context).colorScheme.inversePrimary,
        title: Text(widget.title),
      ),
      body: Center(
        child: Column(
          mainAxisAlignment: .center,
          children: [
            const Text('กิจกรรมที่สนใจ'),
            Text(
              '$_counter',
              style: Theme.of(context).textTheme.headlineMedium,
            ),
          ],
        ),
      ),
      floatingActionButton: FloatingActionButton(
        onPressed: _incrementCounter,
        tooltip: 'เพิ่มกิจกรรมที่สนใจ',
        child: const Icon(Icons.add),
      ),
    );
  }
}
