enum Sexo { MASCULINO, FEMENINO }

extension SexoExtension on Sexo {
  // Convertir el valor del enum en un String
  String get value {
    switch (this) {
      case Sexo.MASCULINO:
        return "MASCULINO";
      case Sexo.FEMENINO:
        return "FEMENINO";
    }
  }

  // Convertir un String en el valor del enum
  static Sexo fromString(String value) {
    switch (value.toUpperCase()) {
      case 'MASCULINO':
        return Sexo.MASCULINO;
      case 'FEMENINO':
        return Sexo.FEMENINO;
      default:
        throw ArgumentError("Sexo no válido: $value");
    }
  }
}