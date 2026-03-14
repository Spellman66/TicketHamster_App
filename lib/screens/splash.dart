import 'package:flutter/material.dart';
import 'dart:async';
import 'dashboard_screen.dart'; // Importamos solo el dashboard

class SplashScreen extends StatefulWidget {
  const SplashScreen({super.key});

  @override
  State<SplashScreen> createState() => _SplashScreenState();
}

class _SplashScreenState extends State<SplashScreen> {
  @override
  void initState() {
    super.initState();
    _navigateToDashboard();
  }

  Future<void> _navigateToDashboard() async {
    // 3 segundos para presumir al cuyo
    await Future.delayed(const Duration(seconds: 5));

    if (!mounted) return;

    Navigator.pushReplacement(
      context,
      MaterialPageRoute(
        builder: (context) => const DashboardScreen(),
      ),
    );
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: const Color(0xFF121212),
      body: Center(
        child: Column(
          mainAxisAlignment: MainAxisAlignment.center,
          children: [
            Container(
              width: 180,
              height: 180,
              decoration: const BoxDecoration(
                image: DecorationImage(
                  image: AssetImage('assets/logo_cuyo.png'),
                  fit: BoxFit.contain,
                ),
              ),
            ),
            const SizedBox(height: 40),
            const Text(
              "TicketHamster",
              style: TextStyle(
                color: Colors.white,
                fontSize: 36,
                fontWeight: FontWeight.bold,
                fontStyle: FontStyle.italic,
              ),
            ),
            const SizedBox(height: 30),
          // El indicador de carga con puntas redondeadas
          const SizedBox(
            width: 40, // Le damos un tamaño fijo para que no se deforme
            height: 40,
            child: CircularProgressIndicator(
              color: Color.fromARGB(255, 79, 23, 169), // Tu color morado
              strokeWidth: 10, // Un poquito más grueso para que se note el redondeo
              strokeCap: StrokeCap.round, // ESTA ES LA MAGIA: hace las puntas redondas
            ),
          ),
          ],
        ),
      ),
    );
  }
}