import 'package:flutter_taskpath/model/sexo_enum.dart';
import 'package:flutter_taskpath/model/tipo_documento_enum.dart';

class EstudianteModel {
  final String nombre;
  final String documento;
  final TipoDocumento tipoDocumento;  // Enum
  final Sexo sexo;  // Enum
  final String lugarNacimiento;
  final DateTime? fechaNacimiento;
  final String? correo;  // Optional
  final String? celular;  // Optional
  final String? direccion;  // Optional
  final String? barrio;  // Optional
  final String? licenciaConduccion;  // Optional
  final String? libretaMilitar;  // Optional
  final String? estadoCivil;  // Optional
  final int? numeroHijos;  // Optional
  final String? eps;  // Optional
  final String? tipoEps;  // Optional
  final int? semestre;  // Optional
  final int? programaId;  // Optional
  final String? nivelEducativo;  // Optional
  final String? colegio;  // Optional
  final String? estudiosSuperiores;  // Optional
  final String? tituloObtenido;  // Optional
  final String password;
  final bool activo;

  EstudianteModel({
    required this.nombre,
    required this.documento,
    required this.tipoDocumento,
    required this.sexo,
    required this.lugarNacimiento,
    this.fechaNacimiento,
    this.correo,
    this.celular,
    this.direccion,
    this.barrio,
    this.licenciaConduccion,
    this.libretaMilitar,
    this.estadoCivil,
    this.numeroHijos,
    this.eps,
    this.tipoEps,
    this.semestre,
    this.programaId,
    this.nivelEducativo,
    this.colegio,
    this.estudiosSuperiores,
    this.tituloObtenido,
    required this.password,
    this.activo = true,
  });

  // Convertir el objeto a JSON
  Map<String, dynamic> toJson() {
    return {
      'nombre': nombre,
      'documento': documento,
      'tipoDocumento': tipoDocumento.value,  // Convertir Enum a String
      'sexo': sexo.value,  // Convertir Enum a String
      'lugarNacimiento': lugarNacimiento,
      'fechaNacimiento': fechaNacimiento?.toIso8601String(),
      'correo': correo ?? '',  // Si es nulo, asignamos un string vacío
      'celular': celular ?? '',  // Si es nulo, asignamos un string vacío
      'direccion': direccion ?? '',  // Si es nulo, asignamos un string vacío
      'barrio': barrio ?? '',  // Si es nulo, asignamos un string vacío
      'licenciaConduccion': licenciaConduccion ?? '',  // Si es nulo, asignamos un string vacío
      'libretaMilitar': libretaMilitar ?? '',  // Si es nulo, asignamos un string vacío
      'estadoCivil': estadoCivil ?? '',  // Si es nulo, asignamos un string vacío
      'numeroHijos': numeroHijos,
      'eps': eps ?? '',  // Si es nulo, asignamos un string vacío
      'tipoEps': tipoEps ?? '',  // Si es nulo, asignamos un string vacío
      'semestre': semestre,
      'programaId': programaId,
      'nivelEducativo': nivelEducativo ?? '',  // Si es nulo, asignamos un string vacío
      'colegio': colegio ?? '',  // Si es nulo, asignamos un string vacío
      'estudiosSuperiores': estudiosSuperiores ?? '',  // Si es nulo, asignamos un string vacío
      'tituloObtenido': tituloObtenido ?? '',  // Si es nulo, asignamos un string vacío
      'password': password,
      'activo': activo,
    };
  }

  // Convertir de JSON a EstudianteModel
  factory EstudianteModel.fromJson(Map<String, dynamic> json) {
    return EstudianteModel(
      nombre: json['nombre'],
      documento: json['documento'],
      tipoDocumento: TipoDocumentoExtension.fromString(json['tipoDocumento']),  // Convertir String a Enum
      sexo: SexoExtension.fromString(json['sexo']),  // Convertir String a Enum
      lugarNacimiento: json['lugarNacimiento'],
      fechaNacimiento: json['fechaNacimiento'] != null ? DateTime.parse(json['fechaNacimiento']) : null,
      correo: json['correo'] ?? '',  // Si es nulo, asignamos un string vacío
      celular: json['celular'] ?? '',  // Si es nulo, asignamos un string vacío
      direccion: json['direccion'] ?? '',  // Si es nulo, asignamos un string vacío
      barrio: json['barrio'] ?? '',  // Si es nulo, asignamos un string vacío
      licenciaConduccion: json['licenciaConduccion'] ?? '',  // Si es nulo, asignamos un string vacío
      libretaMilitar: json['libretaMilitar'] ?? '',  // Si es nulo, asignamos un string vacío
      estadoCivil: json['estadoCivil'] ?? '',  // Si es nulo, asignamos un string vacío
      numeroHijos: json['numeroHijos'],
      eps: json['eps'] ?? '',  // Si es nulo, asignamos un string vacío
      tipoEps: json['tipoEps'] ?? '',  // Si es nulo, asignamos un string vacío
      semestre: json['semestre'],
      programaId: json['programaId'],
      nivelEducativo: json['nivelEducativo'] ?? '',  // Si es nulo, asignamos un string vacío
      colegio: json['colegio'] ?? '',  // Si es nulo, asignamos un string vacío
      estudiosSuperiores: json['estudiosSuperiores'] ?? '',  // Si es nulo, asignamos un string vacío
      tituloObtenido: json['tituloObtenido'] ?? '',  // Si es nulo, asignamos un string vacío
      password: json['password'],
      activo: json['activo'] ?? true,  // Default a true si no está presente
    );
  }
}