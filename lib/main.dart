import 'package:flutter/material.dart';
import 'package:flutter_taskpath/screens/estudiante_form_screen.dart';


void main() {
  runApp(const MyApp());
}

class MyApp extends StatelessWidget {
  const MyApp({super.key});

  @override
  Widget build(BuildContext context) {
    return MaterialApp(
      title: 'Flutter TaskPath',
      theme: ThemeData(
        colorScheme: ColorScheme.fromSeed(seedColor: Colors.deepPurple),
        useMaterial3: true,
      ),
      home: const EstudianteFormScreen(), // 🔥 pantalla inicial
    );
  }
}
