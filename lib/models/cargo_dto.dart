// lib/models/cargo_dto.dart

class CargoDto {
  final int id;
  final String? codigoCargo;
  final String? nombreCargo;
  final String? estado;

  CargoDto({
    required this.id,
    this.codigoCargo,
    this.nombreCargo,
    this.estado,
  });

  factory CargoDto.fromJson(Map<String, dynamic> json) {
    int parseInt(dynamic v) {
      if (v == null) return 0;
      if (v is int) return v;
      if (v is String) return int.tryParse(v) ?? 0;
      if (v is num) return v.toInt();
      return 0;
    }

    return CargoDto(
      id: parseInt(json['id']),
      codigoCargo: json['codigoCargo'] as String?,
      nombreCargo: json['nombreCargo'] as String?,
      estado: json['estado'] as String?,
    );
  }

  Map<String, dynamic> toJson() {
    return {
      'id': id,
      'codigoCargo': codigoCargo,
      'nombreCargo': nombreCargo,
      'estado': estado,
    };
  }
}