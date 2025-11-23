import 'package:flutter/material.dart';
import 'package:provider/provider.dart';

import 'package:flutter_taskpath/providers/estudiante_provider.dart';
import 'package:flutter_taskpath/services/api_service.dart';
import 'package:flutter_taskpath/ui/estudiante_form.dart';

void main() {
  runApp(const MyApp());
}

class MyApp extends StatelessWidget {
  const MyApp({super.key});

  @override
  Widget build(BuildContext context) {
    return MultiProvider(
      providers: [
        ChangeNotifierProvider(
          create: (_) => EstudianteProvider(),
        ),
      ],
      child: MaterialApp(
        title: 'Flutter TaskPath',
        theme: ThemeData(
          colorScheme: ColorScheme.fromSeed(seedColor: Colors.deepPurple),
          useMaterial3: true,
        ),
        home: EstudianteForm(
          api: ApiService(),   // ✅ AQUÍ ENVÍAS EL PARÁMETRO REQUERIDO
        ),
      ),
    );
  }
}