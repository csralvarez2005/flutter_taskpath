import 'package:flutter/material.dart';
import 'package:flutter_taskpath/services/estudiante_service.dart'; // Importa el servicio

import 'package:flutter_taskpath/vistas/estudiante_provider.dart'; // Importa el EstudianteProvider
import 'package:provider/provider.dart'; // Para el manejo del estado

void main() {
  runApp(const MyApp());
}

class MyApp extends StatelessWidget {
  const MyApp({super.key});

  @override
  Widget build(BuildContext context) {
    return MultiProvider(
      providers: [
        // Proveedor para gestionar el estado del Estudiante
        ChangeNotifierProvider(
          create: (_) => EstudianteProvider(apiService: ApiService()), // Pasamos el ApiService al proveedor
        ),
      ],
      child: MaterialApp(
        title: 'Flutter TaskPath',
        theme: ThemeData(
          colorScheme: ColorScheme.fromSeed(seedColor: Colors.deepPurple),
          useMaterial3: true,
        ),
        home: EstudianteForm(), // Aquí se inicializa el formulario
      ),
    );
  }
}
