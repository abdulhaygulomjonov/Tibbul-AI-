import 'package:flutter/material.dart';
import 'screens/home_screen.dart';

void main() {
  WidgetsFlutterBinding.ensureInitialized();
  runApp(const MedicalAiApp());
}

class MedicalAiApp extends StatelessWidget {
  const MedicalAiApp({super.key});

  @override
  Widget build(BuildContext context) {
    const seed = Color(0xFF54CDB7);
    return MaterialApp(
      title: 'Medical AI',
      debugShowCheckedModeBanner: false,
      theme: ThemeData(
        colorScheme: ColorScheme.fromSeed(
          seedColor: seed,
          brightness: Brightness.dark,
          surface: const Color(0xFF0D1B2C),
        ),
        scaffoldBackgroundColor: const Color(0xFF07111F),
        useMaterial3: true,
      ),
      home: const HomeScreen(),
    );
  }
}
