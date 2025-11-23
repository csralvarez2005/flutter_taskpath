enum TipoDocumento { CC, CE, TI, PASAPORTE, OTRO }

extension TipoDocumentoExt on TipoDocumento {
  String get value {
    switch (this) {
      case TipoDocumento.CC: return "CC";
      case TipoDocumento.CE: return "CE";
      case TipoDocumento.TI: return "TI";
      case TipoDocumento.PASAPORTE: return "PASAPORTE";
      case TipoDocumento.OTRO: return "OTRO";
    }
  }

  static TipoDocumento fromString(String s) {
    return TipoDocumento.values.firstWhere(
      (e) => e.value.toUpperCase() == s.toUpperCase(),
      orElse: () => TipoDocumento.OTRO,
    );
  }
}