// lib/models/programa.dart

class Programa {
  final int id;
  final String codigoPrograma;
  final String estado;
  final int idFacultad;
  final int idJornada;
  final String nombre;
  final int idNivelFormacion;
  final int idUniversidad;
  final String tipoPrograma;

  Programa({
    required this.id,
    required this.codigoPrograma,
    required this.estado,
    required this.idFacultad,
    required this.idJornada,
    required this.nombre,
    required this.idNivelFormacion,
    required this.idUniversidad,
    required this.tipoPrograma,
  });

  factory Programa.fromJson(Map<String, dynamic> json) {
    return Programa(
      id: json["id"],
      codigoPrograma: json["codigoPrograma"],
      estado: json["estado"],
      idFacultad: json["idFacultad"],
      idJornada: json["idJornada"],
      nombre: json["nombre"],
      idNivelFormacion: json["idNivelFormacion"],
      idUniversidad: json["idUniversidad"],
      tipoPrograma: json["tipoPrograma"],
    );
  }
}