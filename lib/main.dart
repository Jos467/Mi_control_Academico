import 'package:flutter/material.dart';
import 'package:google_fonts/google_fonts.dart';
import 'views/home_view.dart'; // Importar la vista de inicio

void main() {
  runApp(const MyApp());
}

class MyApp extends StatelessWidget {
  const MyApp({super.key});

  @override
  Widget build(BuildContext context) {
    return MaterialApp(
      title: 'Mi Control Académico',
      debugShowCheckedModeBanner: false,
      theme: ThemeData(
        // Aplicar Google Fonts a todo el tema
        textTheme: GoogleFonts.openSansTextTheme(
          Theme.of(context).textTheme,
        ),
        colorScheme: ColorScheme.fromSeed(seedColor: Colors.teal),
        useMaterial3: true,
      ),
      // Usar HomeView como la pantalla de inicio
      home: const HomeView(),
    );
  }
}