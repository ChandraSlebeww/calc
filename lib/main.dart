import 'dart:io';
import 'package:sqflite_common_ffi/sqflite_ffi.dart';
import 'package:flutter/material.dart';
import 'package:flutter/foundation.dart' show kIsWeb;
import 'core/app_theme.dart';
import 'pages/splash_screen.dart';
import 'state/app_state.dart';

void main() {
  WidgetsFlutterBinding.ensureInitialized();
  
  // 1. MUST RUN APP FIRST to prevent white screen
  runApp(const MyApp());
  
  // 2. Do initialization safely in background
  _initAppBackground();
}

Future<void> _initAppBackground() async {
  try {
    // kIsWeb prevents crash on Chrome browser. Platform.isWindows causes error on Web.
    if (!kIsWeb && (Platform.isWindows || Platform.isLinux || Platform.isMacOS)) {
      sqfliteFfiInit();
      databaseFactory = databaseFactoryFfi;
    }
  } catch (e) {
    debugPrint("Database init error: $e");
  }
  
  try {
    await AppState.instance.loadHistory();
  } catch (e) {
    debugPrint("History load error: $e");
  }
}

class MyApp extends StatelessWidget {
  const MyApp({super.key});

  @override
  Widget build(BuildContext context) {
    return MaterialApp(
      debugShowCheckedModeBanner: false,
      title: 'Aqua Calculator',
      theme: AppTheme.darkTheme,
      home: const SplashScreen(),
    );
  }
}