import 'dart:io';
import 'package:flutter/material.dart';
import 'package:flutter_taskpath/model/estudiante_model.dart';
import 'package:flutter_taskpath/services/estudiante_service.dart';
import 'package:flutter_taskpath/providers/estudiante_provider.dart'; // Asegúrate de tener el proveedor importado
import 'package:provider/provider.dart';


class EstudianteForm extends StatefulWidget {
  @override
  _EstudianteFormState createState() => _EstudianteFormState();
}

class _EstudianteFormState extends State<EstudianteForm> {
  final _formKey = GlobalKey<FormState>();

  // Controladores de los campos de texto
  final TextEditingController _nombreController = TextEditingController();
  final TextEditingController _documentoController = TextEditingController();
  final TextEditingController _correoController = TextEditingController();
  final TextEditingController _celularController = TextEditingController();
  final TextEditingController _direccionController = TextEditingController();
  final TextEditingController _barrioController = TextEditingController();
  final TextEditingController _estadoCivilController = TextEditingController();
  final TextEditingController _numeroHijosController = TextEditingController();
  final TextEditingController _epsController = TextEditingController();
  final TextEditingController _tipoEpsController = TextEditingController();
  final TextEditingController _semestreController = TextEditingController();
  final TextEditingController _programaIdController = TextEditingController();
  final TextEditingController _nivelEducativoController = TextEditingController();
  final TextEditingController _colegioController = TextEditingController();
  final TextEditingController _estudiosSuperioresController = TextEditingController();
  final TextEditingController _tituloObtenidoController = TextEditingController();
  final TextEditingController _passwordController = TextEditingController();

  // Variables para almacenar los archivos
  File? _imagen;
  File? _curriculo;

  // Controladores de los dropdowns
  String? _tipoDocumento;
  String? _sexo;

  // Picker para seleccionar imagen o curriculo
  final ImagePicker _picker = ImagePicker();

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        title: const Text('Formulario Estudiante'),
      ),
      body: Padding(
        padding: const EdgeInsets.all(16.0),
        child: Form(
          key: _formKey,
          child: ListView(
            children: [
              // Nombre
              _buildTextField("Nombre", _nombreController),
              
              // Documento
              _buildTextField("Documento", _documentoController),
              
              // Correo
              _buildTextField("Correo", _correoController),
              
              // Celular
              _buildTextField("Celular", _celularController),
              
              // Dirección
              _buildTextField("Dirección", _direccionController),
              
              // Barrio
              _buildTextField("Barrio", _barrioController),
              
              // Estado Civil
              _buildTextField("Estado Civil", _estadoCivilController),
              
              // Número de Hijos
              _buildTextField("Número de Hijos", _numeroHijosController),
              
              // EPS
              _buildTextField("EPS", _epsController),
              
              // Tipo de EPS
              _buildTextField("Tipo de EPS", _tipoEpsController),
              
              // Semestre
              _buildTextField("Semestre", _semestreController),
              
              // Programa ID
              _buildTextField("Programa ID", _programaIdController),
              
              // Nivel Educativo
              _buildTextField("Nivel Educativo", _nivelEducativoController),
              
              // Colegio
              _buildTextField("Colegio", _colegioController),
              
              // Estudios Superiores
              _buildTextField("Estudios Superiores", _estudiosSuperioresController),
              
              // Título Obtenido
              _buildTextField("Título Obtenido", _tituloObtenidoController),
              
              // Contraseña
              _buildTextField("Contraseña", _passwordController),
              
              // Dropdown Tipo Documento
              _buildDropdownField("Tipo de Documento", ['CC', 'TI', 'PASAPORTE'], (value) {
                setState(() {
                  _tipoDocumento = value;
                });
              }),

              // Dropdown Sexo
              _buildDropdownField("Sexo", ['Masculino', 'Femenino'], (value) {
                setState(() {
                  _sexo = value;
                });
              }),

              // Botón para seleccionar imagen
              _buildFilePickerButton("Seleccionar Imagen", () async {
                final XFile? pickedFile = await _picker.pickImage(source: ImageSource.gallery);
                if (pickedFile != null) {
                  setState(() {
                    _imagen = File(pickedFile.path);
                  });
                }
              }),

              // Botón para seleccionar curriculo
              _buildFilePickerButton("Seleccionar Currículo", () async {
                final XFile? pickedFile = await _picker.pickImage(source: ImageSource.gallery);
                if (pickedFile != null) {
                  setState(() {
                    _curriculo = File(pickedFile.path);
                  });
                }
              }),

              // Botón para enviar el formulario
              Padding(
                padding: const EdgeInsets.symmetric(vertical: 20),
                child: ElevatedButton(
                  onPressed: _submit,
                  child: const Text('Registrar Estudiante'),
                ),
              ),
            ],
          ),
        ),
      ),
    );
  }

  Widget _buildTextField(String label, TextEditingController controller) {
    return Padding(
      padding: const EdgeInsets.symmetric(vertical: 8.0),
      child: TextFormField(
        controller: controller,
        decoration: InputDecoration(
          labelText: label,
          border: OutlineInputBorder(),
        ),
        validator: (value) {
          if (value == null || value.isEmpty) {
            return 'Este campo es obligatorio';
          }
          return null;
        },
      ),
    );
  }

  Widget _buildDropdownField(String label, List<String> items, Function(String?) onChanged) {
    return Padding(
      padding: const EdgeInsets.symmetric(vertical: 8.0),
      child: DropdownButtonFormField<String>(
        decoration: InputDecoration(
          labelText: label,
          border: OutlineInputBorder(),
        ),
        items: items.map((item) {
          return DropdownMenuItem<String>(
            value: item,
            child: Text(item),
          );
        }).toList(),
        onChanged: onChanged,
        validator: (value) {
          if (value == null) {
            return 'Este campo es obligatorio';
          }
          return null;
        },
      ),
    );
  }

  Widget _buildFilePickerButton(String label, Function() onPressed) {
    return Padding(
      padding: const EdgeInsets.symmetric(vertical: 8.0),
      child: ElevatedButton(
        onPressed: onPressed,
        child: Text(label),
      ),
    );
  }

  // Método para manejar el envío del formulario
  Future<void> _submit() async {
    if (_formKey.currentState!.validate()) {
      final estudiante = EstudianteModel(
        nombre: _nombreController.text,
        documento: _documentoController.text,
        tipoDocumento: TipoDocumentoExtension.fromString(_tipoDocumento ?? 'CC'),
        sexo: SexoExtension.fromString(_sexo ?? 'Masculino'),
        lugarNacimiento: '',  // Llenar según necesidad
        correo: _correoController.text,
        celular: _celularController.text,
        direccion: _direccionController.text,
        barrio: _barrioController.text,
        licenciaConduccion: '',
        libretaMilitar: '',
        estadoCivil: _estadoCivilController.text,
        numeroHijos: int.tryParse(_numeroHijosController.text),
        eps: _epsController.text,
        tipoEps: _tipoEpsController.text,
        semestre: int.tryParse(_semestreController.text),
        programaId: int.tryParse(_programaIdController.text),
        nivelEducativo: _nivelEducativoController.text,
        colegio: _colegioController.text,
        estudiosSuperiores: _estudiosSuperioresController.text,
        tituloObtenido: _tituloObtenidoController.text,
        password: _passwordController.text,
        activo: true,
      );

      try {
        // Llama al proveedor para crear el estudiante
        await Provider.of<EstudianteProvider>(context, listen: false).crearEstudiante(
          estudiante,
          _imagen,
          _curriculo,
        );
        ScaffoldMessenger.of(context).showSnackBar(SnackBar(content: Text('Estudiante creado exitosamente')));
      } catch (e) {
        ScaffoldMessenger.of(context).showSnackBar(SnackBar(content: Text('Error: $e')));
      }
    }
  }
}
