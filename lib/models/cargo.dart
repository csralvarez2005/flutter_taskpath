// lib/models/cargo.dart

class Cargo {
  final int id;
  final String codigoCargo;
  final String nombreCargo;
  final String estado;

  Cargo({
    required this.id,
    required this.codigoCargo,
    required this.nombreCargo,
    required this.estado,
  });

  factory Cargo.fromJson(Map<String, dynamic> json) {
    return Cargo(
      id: json["id"],
      codigoCargo: json["codigoCargo"],
      nombreCargo: json["nombreCargo"],
      estado: json["estado"],
    );
  }
}