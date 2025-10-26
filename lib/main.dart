import 'package:flutter/material.dart';
import 'package:flutter_dotenv/flutter_dotenv.dart';
import 'core/constants/app_constants.dart';
import 'core/themes/app_theme.dart';
import 'features/home/presentation/pages/home_page.dart';

Future<void> main() async {
  WidgetsFlutterBinding.ensureInitialized();
  await dotenv.load(fileName: ".env");
  runApp(const VastuNestApp());
}

class VastuNestApp extends StatelessWidget {
  const VastuNestApp({super.key});

  @override
  Widget build(BuildContext context) {
    return MaterialApp(
      title: VastuNestConstants.appTitle,
      theme: VastuNestTheme.lightTheme,
      darkTheme: VastuNestTheme.darkTheme,
      themeMode: ThemeMode.system, // Automatically use light/dark theme based on system
      debugShowCheckedModeBanner: false,
      home: const HomePage(),
    );
  }
}