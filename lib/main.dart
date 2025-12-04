import 'package:educheck_web/src/app/app.dart';
import 'package:educheck_web/src/setup_locator.dart';
import 'package:flutter/material.dart';

void main() async {
  WidgetsFlutterBinding.ensureInitialized();
  await setupLocator();
  runApp(const MyApp());
}
