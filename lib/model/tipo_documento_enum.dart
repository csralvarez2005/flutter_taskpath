enum TipoDocumento { CC, TI, PASAPORTE, CE }

extension TipoDocumentoExtension on TipoDocumento {
  // Convertir el valor del enum en un String
  String get value {
    switch (this) {
      case TipoDocumento.CC:
        return "CC";
      case TipoDocumento.TI:
        return "TI";
      case TipoDocumento.PASAPORTE:
        return "PASAPORTE";
      case TipoDocumento.CE:
        return "CE";
    }
  }

  // Convertir un String en el valor del enum
  static TipoDocumento fromString(String value) {
    switch (value.toUpperCase()) {
      case 'CC':
        return TipoDocumento.CC;
      case 'TI':
        return TipoDocumento.TI;
      case 'PASAPORTE':
        return TipoDocumento.PASAPORTE;
      case 'CE':
        return TipoDocumento.CE;
      default:
        throw ArgumentError("Tipo de documento no válido: $value");
    }
  }
}