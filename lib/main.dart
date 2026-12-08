import 'package:flutter/material.dart';
import 'package:flutter/services.dart';

import 'app.dart';
import 'data/demo_data.dart';

Future<void> main() async {
  WidgetsFlutterBinding.ensureInitialized();
  final data = await DemoData.load(rootBundle);
  runApp(CampusActivityApp(data: data));
}
