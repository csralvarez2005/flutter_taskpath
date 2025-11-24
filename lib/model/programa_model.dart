class ProgramaModel {
  final int id;
  final String codigoPrograma;
  final String estado;
  final int idFacultad;
  final int idJornada;
  final String nombre;
  final int idNivelFormacion;
  final int idUniversidad;
  final String tipoPrograma;

  ProgramaModel({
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

  // Convertir de JSON a ProgramaModel
  factory ProgramaModel.fromJson(Map<String, dynamic> json) {
    return ProgramaModel(
      id: json['id'],
      codigoPrograma: json['codigoPrograma'],
      estado: json['estado'],
      idFacultad: json['idFacultad'],
      idJornada: json['idJornada'],
      nombre: json['nombre'],
      idNivelFormacion: json['idNivelFormacion'],
      idUniversidad: json['idUniversidad'],
      tipoPrograma: json['tipoPrograma'],
    );
  }

  // Convertir de ProgramaModel a JSON
  Map<String, dynamic> toJson() {
    return {
      'id': id,
      'codigoPrograma': codigoPrograma,
      'estado': estado,
      'idFacultad': idFacultad,
      'idJornada': idJornada,
      'nombre': nombre,
      'idNivelFormacion': idNivelFormacion,
      'idUniversidad': idUniversidad,
      'tipoPrograma': tipoPrograma,
    };
  }
}