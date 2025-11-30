import 'dart:convert';
import 'package:flutter_taskpath/models/estudiante_request_dto.dart';
import 'package:flutter_taskpath/models/estudiante_response_dto.dart';
import 'package:http/http.dart' as http;
import 'package:http_parser/http_parser.dart';  // Importante para definir el tipo MIME

class EstudianteService {
  final String baseUrl = "https://taskpathbackend.onrender.com/estudiantes";

  /// Crear estudiante SIN imagen ni curriculo
  Future<EstudianteResponseDto?> crearEstudiante(
      EstudianteRequestDto estudiante) async {
    final uri = Uri.parse(baseUrl);

    final request = http.MultipartRequest("POST", uri);

    // Convertir el estudiante a JSON
    final estudianteJson = jsonEncode(estudiante.toJson());

    // Imprimir el JSON que vamos a enviar
    print("Estudiante JSON a enviar: $estudianteJson");

    // Aquí enviamos el JSON correctamente como 'application/json'
    request.files.add(
      http.MultipartFile.fromString(
        'estudiante',  // Nombre del campo que espera el backend
        estudianteJson,  // Convertimos el DTO a JSON
        contentType: MediaType("application", "json"),  // Especificamos que es JSON
      ),
    );

    try {
      final streamedResponse = await request.send();
      final response = await http.Response.fromStream(streamedResponse);

      if (response.statusCode == 201 || response.statusCode == 200) {
        final data = jsonDecode(response.body);
        return EstudianteResponseDto.fromJson(data);
      } else {
        print("Error al crear estudiante: ${response.body}");
        return null;
      }
    } catch (e) {
      print("Excepción en crearEstudiante: $e");
      return null;
    }
  }
}