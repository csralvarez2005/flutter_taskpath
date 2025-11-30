class ProgramaDto {
  final int id;
  final String nombre;

  ProgramaDto({required this.id, required this.nombre});

  factory ProgramaDto.fromJson(Map<String, dynamic> json) {
    return ProgramaDto(
      id: json["id"],
      nombre: json["nombre"],
    );
  }
}