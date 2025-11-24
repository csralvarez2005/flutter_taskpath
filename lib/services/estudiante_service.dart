import 'dart:io';

import 'package:dio/dio.dart';
import 'package:flutter_taskpath/model/api_response.dart';
import 'package:flutter_taskpath/model/estudiante_model.dart';


class ApiService {
  final Dio _dio = Dio();

  // Método para validar si el documento o correo ya existen en el backend
  Future<bool> validarDocumentoCorreo(String documento, String correo) async {
    try {
      // Realiza la solicitud GET para validar los duplicados
      final response = await _dio.get(
        'https://taskpathbackend.onrender.com/estudiantes/validar',  // Cambia la URL según el endpoint de tu backend
        queryParameters: {
          'documento': documento,
          'correo': correo,
        },
      );

      // Asumiendo que la respuesta devuelve un objeto con un campo 'success' que indica si el documento o correo existen
      if (response.statusCode == 200) {
        return response.data['existe'] == true;
      } else {
        return false; // Si la respuesta no es exitosa, asumimos que no hay duplicados
      }
    } catch (e) {
      print("Error al validar documento/correo: $e");
      return false;  // En caso de error, asumimos que no hay duplicados
    }
  }

  // Método para crear estudiante
  // Método para crear estudiante y enviar datos al backend
// Actualización del método en ApiService
Future<ApiResponse> crearEstudiante(
  EstudianteModel estudiante,
  File? imagen, 
  File? curriculo,
) async {
  try {
    // Crear el FormData para enviar los datos como multipart/form-data
    FormData formData = FormData.fromMap({
      'estudiante': await MultipartFile.fromString(
        estudiante.toJson().toString(),
        filename: 'estudiante.json',
      ),
      if (imagen != null) 'imagen': await MultipartFile.fromFile(imagen.path),
      if (curriculo != null) 'curriculo': await MultipartFile.fromFile(curriculo.path),
    });

    final response = await _dio.post(
      'https://taskpathbackend.onrender.com/estudiantes', // La URL del backend
      data: formData,
    );

    if (response.statusCode == 201) {
      return ApiResponse(success: true, message: 'Estudiante creado con éxito');
    } else {
      return ApiResponse(success: false, message: 'Error al crear estudiante');
    }
  } catch (e) {
    return ApiResponse(success: false, message: 'Error al crear estudiante: $e');
  }
}
}
