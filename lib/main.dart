import 'package:flutter/material.dart';
import 'package:hive_flutter/hive_flutter.dart';
import 'package:qurinom_solutions_task/app.dart';
import 'package:shared_preferences/shared_preferences.dart';

void main() async {
  WidgetsFlutterBinding.ensureInitialized();
  await Hive.initFlutter();
  SharedPreferences pref = await SharedPreferences.getInstance();
  runApp(MyApp(
    isLoggedIn: pref.getString('userData') != null,
  ));
}
