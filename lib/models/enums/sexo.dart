enum Sexo { MASCULINO, FEMENINO, OTRO }

extension SexoExt on Sexo {
  String get value {
    switch (this) {
      case Sexo.MASCULINO: return "MASCULINO";
      case Sexo.FEMENINO: return "FEMENINO";
      case Sexo.OTRO: return "OTRO";
    }
  }

  static Sexo fromString(String s) {
    return Sexo.values.firstWhere(
      (e) => e.value.toUpperCase() == s.toUpperCase(),
      orElse: () => Sexo.OTRO,
    );
  }
}