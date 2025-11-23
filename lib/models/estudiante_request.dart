

class EstudianteRequest {
  final String nombre;
  final String documento;
  final String password;
  final String? correo;
  final String? celular;
  final int? semestre;
  final String tipoDocumento; // enviar como texto
  final String sexo; // enviar como texto
  final int? programaId;
  final String? lugarNacimiento;
  final String? fechaNacimiento; // yyyy-MM-dd
  final String? direccion;
  final String? barrio;
  final String? licenciaConduccion;
  final String? libretaMilitar;
  final String? estadoCivil;
  final int? numeroHijos;
  final String? eps;
  final String? tipoEps;
  final String? nivelEducativo;
  final String? colegio;
  final String? estudiosSuperiores;
  final String? tituloObtenido;

  EstudianteRequest({
    required this.nombre,
    required this.documento,
    required this.password,
    this.correo,
    this.celular,
    this.semestre,
    required this.tipoDocumento,
    required this.sexo,
    this.programaId,
    this.lugarNacimiento,
    this.fechaNacimiento,
    this.direccion,
    this.barrio,
    this.licenciaConduccion,
    this.libretaMilitar,
    this.estadoCivil,
    this.numeroHijos,
    this.eps,
    this.tipoEps,
    this.nivelEducativo,
    this.colegio,
    this.estudiosSuperiores,
    this.tituloObtenido,
  });

  Map<String, dynamic> toJson() => {
        "nombre": nombre,
        "documento": documento,
        "password": password,
        if (correo != null) "correo": correo,
        if (celular != null) "celular": celular,
        if (semestre != null) "semestre": semestre,
        "tipoDocumento": tipoDocumento,
        "sexo": sexo,
        if (programaId != null) "programaId": programaId,
        if (lugarNacimiento != null) "lugarNacimiento": lugarNacimiento,
        if (fechaNacimiento != null) "fechaNacimiento": fechaNacimiento,
        if (direccion != null) "direccion": direccion,
        if (barrio != null) "barrio": barrio,
        if (licenciaConduccion != null) "licenciaConduccion": licenciaConduccion,
        if (libretaMilitar != null) "libretaMilitar": libretaMilitar,
        if (estadoCivil != null) "estadoCivil": estadoCivil,
        if (numeroHijos != null) "numeroHijos": numeroHijos,
        if (eps != null) "eps": eps,
        if (tipoEps != null) "tipoEps": tipoEps,
        if (nivelEducativo != null) "nivelEducativo": nivelEducativo,
        if (colegio != null) "colegio": colegio,
        if (estudiosSuperiores != null) "estudiosSuperiores": estudiosSuperiores,
        if (tituloObtenido != null) "tituloObtenido": tituloObtenido,
      };
}