import 'dart:convert';
import 'package:http/http.dart' as http;
import '../models/programa_dto.dart';

class ProgramaService {
  final String baseUrl = "https://taskpathbackend.onrender.com/programas";

  Future<List<ProgramaDto>> obtenerProgramasActivos() async {
    final url = Uri.parse("$baseUrl/activos");
    final response = await http.get(url);

    if (response.statusCode == 200) {
      final List data = jsonDecode(response.body);
      return data.map((e) => ProgramaDto.fromJson(e)).toList();
    } else {
      throw Exception("Error al cargar programas");
    }
  }
}