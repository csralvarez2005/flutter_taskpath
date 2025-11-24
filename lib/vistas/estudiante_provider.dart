import 'dart:io';
import 'package:flutter/material.dart';
import 'package:flutter_taskpath/model/estudiante_model.dart';
import 'package:flutter_taskpath/services/estudiante_service.dart' as estudianteService; // Solo esta importación
// No necesitas la importación de api_response.dart

class EstudianteProvider extends ChangeNotifier {
  final estudianteService.ApiService apiService;

  EstudianteProvider({required this.apiService});

  // Método para crear estudiante
  Future<void> crearEstudiante(
    EstudianteModel estudiante,
    File? imagen,
    File? curriculo,
  ) async {
    try {
      // Validar duplicados: Documento y Correo
      if (await _validarDuplicados(estudiante.documento ?? '', estudiante.correo ?? '')) {
        throw Exception('El documento o correo ya están registrados');
      }

      // Crear estudiante enviando los datos al backend
      var response = await apiService.crearEstudiante(
        estudiante,
        imagen,
        curriculo,
      );

      if (response.success) {
        // Procesar la respuesta si el estudiante fue creado exitosamente
        notifyListeners(); // Notificar a la UI para actualizar
      } else {
        throw Exception('Error al crear el estudiante: ${response.message}');
      }
    } catch (e) {
      throw Exception('Error al crear estudiante: $e');
    }
  }

  // Método privado para validar duplicados
  Future<bool> _validarDuplicados(String documento, String correo) async {
    try {
      bool existe = await apiService.validarDocumentoCorreo(documento, correo);
      return existe;
    } catch (e) {
      print("Error al verificar duplicados: $e");
      return false; // Si la validación falla, asumimos que no está duplicado
    }
  }
}

