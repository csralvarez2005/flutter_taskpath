import 'dart:convert';
import 'package:dio/dio.dart';
import 'package:http_parser/http_parser.dart';
import '../models/estudiante_request.dart';

class ApiService {
  final Dio _dio;
  final String baseUrl;

  ApiService({Dio? dio, this.baseUrl = "https://taskpathbackend.onrender.com"})
      : _dio = dio ?? Dio(BaseOptions(baseUrl: baseUrl, connectTimeout: const Duration(seconds: 20)));

  Future<List<Map<String, dynamic>>> fetchProgramas() async {
    try {
      final resp = await _dio.get('/programas');
      if (resp.statusCode == 200) {
        return List<Map<String, dynamic>>.from(resp.data);
      } else {
        return [];
      }
    } catch (e) {
      // Si no existe el endpoint o falla, devolvemos lista vacía
      return [];
    }
  }

  Future<Response> crearEstudiante(EstudianteRequest estudiante) async {
    final jsonString = jsonEncode(estudiante.toJson());

    // FormData con la parte "estudiante" como string JSON (contentType application/json)
    final formData = FormData.fromMap({
      "estudiante": MultipartFile.fromString(
        jsonString,
        contentType: MediaType("application", "json"),
      ),
      // imagen y curriculo se omiten por ahora
    });

    final resp = await _dio.post('/estudiantes', data: formData,
        options: Options(
          headers: {
            "Content-Type": "multipart/form-data",
          },
        ));
    return resp;
  }
}