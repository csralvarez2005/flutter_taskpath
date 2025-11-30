import 'dart:convert';

class EstudianteRequestDto {
  String nombre;
  String tipoDocumento;
  String documento;
  String sexo;
  int semestre;
  int programaId;
  String celular;
  String correo;
  String direccion;
  String barrio;
  String lugarNacimiento;
  String fechaNacimiento; // Se enviará como string YYYY-MM-DD
  String licenciaConduccion;
  String libretaMilitar;
  String estadoCivil;
  int numeroHijos;
  String eps;
  String tipoEps;
  String nivelEducativo;
  String colegio;
  String estudiosSuperiores;
  String tituloObtenido;
  bool activo;

  // Agregar el campo password como atributo
  String password;

  // Constructor
  EstudianteRequestDto({
    required this.nombre,
    required this.tipoDocumento,
    required this.documento,
    required this.sexo,
    required this.semestre,
    required this.programaId,
    required this.celular,
    required this.correo,
    required this.direccion,
    required this.barrio,
    required this.lugarNacimiento,
    required this.fechaNacimiento,
    required this.licenciaConduccion,
    required this.libretaMilitar,
    required this.estadoCivil,
    required this.numeroHijos,
    required this.eps,
    required this.tipoEps,
    required this.nivelEducativo,
    required this.colegio,
    required this.estudiosSuperiores,
    required this.tituloObtenido,
    this.activo = true,
    required this.password, // Campo password ahora es un atributo
  });

  // Método para convertir la clase a un mapa (JSON)
  Map<String, dynamic> toJson() {
    return {
      "nombre": nombre,
      "tipoDocumento": tipoDocumento,
      "documento": documento,
      "sexo": sexo,
      "semestre": semestre,
      "programaId": programaId,
      "celular": celular,
      "correo": correo,
      "direccion": direccion,
      "barrio": barrio,
      "lugarNacimiento": lugarNacimiento,
      "fechaNacimiento": fechaNacimiento, // String "2025-01-10"
      "licenciaConduccion": licenciaConduccion,
      "libretaMilitar": libretaMilitar,
      "estadoCivil": estadoCivil,
      "numeroHijos": numeroHijos,
      "eps": eps,
      "tipoEps": tipoEps,
      "nivelEducativo": nivelEducativo,
      "colegio": colegio,
      "estudiosSuperiores": estudiosSuperiores,
      "tituloObtenido": tituloObtenido,
      "activo": activo,
      "password": password, // Aseguramos que password esté incluido
    };
  }

  // Método para convertir la clase a un JSON String
  String toJsonString() => jsonEncode(toJson());
}