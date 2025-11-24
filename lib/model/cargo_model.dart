class CargoModel {
  final int id;
  final String codigoCargo;
  final String nombreCargo;
  final String estado;

  CargoModel({
    required this.id,
    required this.codigoCargo,
    required this.nombreCargo,
    required this.estado,
  });

  // Convertir de JSON a CargoModel
  factory CargoModel.fromJson(Map<String, dynamic> json) {
    return CargoModel(
      id: json['id'],
      codigoCargo: json['codigoCargo'],
      nombreCargo: json['nombreCargo'],
      estado: json['estado'],
    );
  }

  // Convertir de CargoModel a JSON
  Map<String, dynamic> toJson() {
    return {
      'id': id,
      'codigoCargo': codigoCargo,
      'nombreCargo': nombreCargo,
      'estado': estado,
    };
  }
}