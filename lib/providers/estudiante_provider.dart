import 'dart:convert';
import 'package:flutter/material.dart';
import 'package:dio/dio.dart';
import 'package:flutter_taskpath/models/estudiante_request.dart';

class EstudianteProvider extends ChangeNotifier {
  final Dio _dio = Dio(
    BaseOptions(
      baseUrl: "http://192.168.1.15:4201", // tu backend
      connectTimeout: const Duration(seconds: 10),
      receiveTimeout: const Duration(seconds: 10),
    ),
  );

  bool _loading = false;
  bool get loading => _loading;

  /// 🔹 Crear estudiante (multipart)
  Future<Response> crearEstudiante(
    EstudianteRequest estudiante, {
    String? imagenPath,
    String? curriculoPath,
  }) async {
    try {
      _loading = true;
      notifyListeners();

      // Convertimos el DTO a JSON string
      final estudianteJson = jsonEncode(estudiante.toJson());

      final formData = FormData.fromMap({
        "estudiante": estudianteJson, // <- Spring lo recibe con @RequestPart

        if (imagenPath != null)
          "imagen": await MultipartFile.fromFile(imagenPath),

        if (curriculoPath != null)
          "curriculo": await MultipartFile.fromFile(curriculoPath),
      });

      final response = await _dio.post(
        "/estudiantes",
        data: formData,
        options: Options(
          contentType: "multipart/form-data",
        ),
      );

      return response;
    } on DioException catch (e) {
      // Pasamos el error a la UI
      throw e;
    } finally {
      _loading = false;
      notifyListeners();
    }
  }
}
