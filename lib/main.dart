import 'package:flutter/material.dart';
import 'screens/splash.dart';

void main() {
  // Necesario para que Flutter inicialice correctamente los widgets
  WidgetsFlutterBinding.ensureInitialized();
  
  runApp(const MyApp());
}

class MyApp extends StatelessWidget {
  const MyApp({super.key});

  @override
  Widget build(BuildContext context) {
    return MaterialApp(
      debugShowCheckedModeBanner: false,
      title: 'TicketHamster',
      // Aplicamos el tema oscuro global para que todo combine con el Dashboard
      theme: ThemeData(
        brightness: Brightness.dark,
        primaryColor: Colors.cyanAccent,
        scaffoldBackgroundColor: const Color(0xFF121212),
      ),
      // Siempre arrancamos en el Splash. 
      // La lógica de a dónde ir después ya la tienes en splash.dart
      home: const SplashScreen(),
    );
  }
}