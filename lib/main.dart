import 'package:flutter/material.dart';
import 'package:flutter_apps/categories.dart';
import 'package:flutter_apps/profile.dart';
import 'package:fluttertoast/fluttertoast.dart';
import 'package:flutter_apps/cart.dart';
import 'package:shared_preferences/shared_preferences.dart';

import 'home.dart';

void main() async {
  WidgetsFlutterBinding.ensureInitialized();

  final prefs = await SharedPreferences.getInstance();

  await loadCartFromStorage();
  runApp(const flutter_apps());
}


class flutter_apps extends StatefulWidget {
  const flutter_apps({super.key});

  @override
  State<flutter_apps> createState() => _flutter_appsState();
}

class _flutter_appsState extends State<flutter_apps> {
  @override
  Widget build(BuildContext context) {
    return MaterialApp(
      debugShowCheckedModeBanner: false,
      home: const HomePage(),
    );
  }
}


