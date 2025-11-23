// lib/models/cargo_dto.dart

class CargoDto {
  final int? id;
  final String nombre;
  final String? descripcion;

  CargoDto({
    this.id,
    required this.nombre,
    this.descripcion,
  });

  factory CargoDto.fromJson(Map<String, dynamic> json) {
    // el id puede venir como int o String desde el backend; lo normalizamos a int?
    int? parseId(dynamic value) {
      if (value == null) return null;
      if (value is int) return value;
      if (value is String) {
        return int.tryParse(value);
      }
      return null;
    }

    return CargoDto(
      id: parseId(json['id']),
      nombre: json['nombre'] ?? '',
      descripcion: json['descripcion'],
    );
  }

  Map<String, dynamic> toJson() {
    return {
      if (id != null) 'id': id,
      'nombre': nombre,
      'descripcion': descripcion,
    };
  }
}