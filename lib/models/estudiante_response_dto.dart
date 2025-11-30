

import 'package:flutter_taskpath/models/cargo.dart';
import 'package:flutter_taskpath/models/programa.dart';

class EstudianteResponseDto {
  final int id;
  final String documento;
  final String nombres;
  final String apellidos;
  final String telefono;
  final String correo;
  final String direccion;
  final String tipoDocumento;
  final bool activo;
  final String? fotoUrl;
  final String? curriculoUrl;
  final Programa programa;
  final Cargo cargo;

  EstudianteResponseDto({
    required this.id,
    required this.documento,
    required this.nombres,
    required this.apellidos,
    required this.telefono,
    required this.correo,
    required this.direccion,
    required this.tipoDocumento,
    required this.activo,
    this.fotoUrl,
    this.curriculoUrl,
    required this.programa,
    required this.cargo,
  });

  factory EstudianteResponseDto.fromJson(Map<String, dynamic> json) {
    return EstudianteResponseDto(
      id: json["id"],
      documento: json["documento"],
      nombres: json["nombres"],
      apellidos: json["apellidos"],
      telefono: json["telefono"],
      correo: json["correo"],
      direccion: json["direccion"],
      tipoDocumento: json["tipoDocumento"],
      activo: json["activo"],
      fotoUrl: json["fotoUrl"],
      curriculoUrl: json["curriculoUrl"],
      programa: Programa.fromJson(json["programa"]),
      cargo: Cargo.fromJson(json["cargo"]),
    );
  }
}