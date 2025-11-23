import 'dart:async';
import 'package:flutter/material.dart';
import 'package:intl/intl.dart';
import '../models/enums/tipo_documento.dart';
import '../models/enums/sexo.dart';
import '../models/estudiante_request.dart';
import '../services/api_service.dart';

class EstudianteForm extends StatefulWidget {
  final ApiService api;
  const EstudianteForm({super.key, required this.api});

  @override
  State<EstudianteForm> createState() => _EstudianteFormState();
}

class _EstudianteFormState extends State<EstudianteForm> {
  final _formKey = GlobalKey<FormState>();

  // Controllers
  final _nombreCtrl = TextEditingController();
  final _documentoCtrl = TextEditingController();
  final _correoCtrl = TextEditingController();
  final _celularCtrl = TextEditingController();
  final _semestreCtrl = TextEditingController();
  final _direccionCtrl = TextEditingController();
  final _barrioCtrl = TextEditingController();
  final _lugarNacimientoCtrl = TextEditingController();
  final _nivelEduCtrl = TextEditingController();
  final _colegioCtrl = TextEditingController();
  final _estSupCtrl = TextEditingController();
  final _tituloCtrl = TextEditingController();

  // Otros campos
  TipoDocumento _tipoDocumento = TipoDocumento.CC;
  Sexo _sexo = Sexo.MASCULINO;
  DateTime? _fechaNacimiento;
  int? _programaId;
  List<Map<String, dynamic>> _programas = [];
  bool _loading = false;

  // Paso actual del Stepper
  int _currentStep = 0;

  @override
  void initState() {
    super.initState();
    _loadProgramas();
  }

  Future<void> _loadProgramas() async {
    final data = await widget.api.fetchProgramas();
    setState(() => _programas = data);
  }

  @override
  void dispose() {
    _nombreCtrl.dispose();
    _documentoCtrl.dispose();
    _correoCtrl.dispose();
    _celularCtrl.dispose();
    _semestreCtrl.dispose();
    _direccionCtrl.dispose();
    _barrioCtrl.dispose();
    _lugarNacimientoCtrl.dispose();
    _nivelEduCtrl.dispose();
    _colegioCtrl.dispose();
    _estSupCtrl.dispose();
    _tituloCtrl.dispose();
    super.dispose();
  }

  Future<void> _pickDate() async {
    final picked = await showDatePicker(
      context: context,
      initialDate: DateTime(DateTime.now().year - 18),
      firstDate: DateTime(1900),
      lastDate: DateTime.now(),
    );
    if (picked != null) setState(() => _fechaNacimiento = picked);
  }

  String? _validateEmail(String? v) {
    if (v == null || v.isEmpty) return null;
    final re = RegExp(r'^[^@]+@[^@]+\.[^@]+');
    return re.hasMatch(v) ? null : 'Correo inválido';
  }

  String? _validateNumeric(String? v) {
    if (v == null || v.isEmpty) return 'Campo obligatorio';
    return RegExp(r'^[0-9]+$').hasMatch(v) ? null : 'Solo números';
  }

  Future<void> _submit() async {
    if (!_formKey.currentState!.validate()) return;

    if (_programas.isNotEmpty && _programaId == null) {
      ScaffoldMessenger.of(context).showSnackBar(const SnackBar(
        content: Text('Selecciona un programa'),
      ));
      return;
    }

    setState(() => _loading = true);

    final req = EstudianteRequest(
      nombre: _nombreCtrl.text.trim(),
      documento: _documentoCtrl.text.trim(),

      // PASSWORD IGUAL AL DOCUMENTO
      password: _documentoCtrl.text.trim(),

      correo: _correoCtrl.text.trim().isEmpty ? null : _correoCtrl.text.trim(),
      celular: _celularCtrl.text.trim().isEmpty ? null : _celularCtrl.text.trim(),
      semestre: _semestreCtrl.text.isEmpty ? null : int.tryParse(_semestreCtrl.text),
      tipoDocumento: _tipoDocumento.value,
      sexo: _sexo.value,
      programaId: _programaId,
      lugarNacimiento: _lugarNacimientoCtrl.text.isEmpty ? null : _lugarNacimientoCtrl.text,
      fechaNacimiento: _fechaNacimiento == null
          ? null
          : DateFormat('yyyy-MM-dd').format(_fechaNacimiento!),
      direccion: _direccionCtrl.text.isEmpty ? null : _direccionCtrl.text,
      barrio: _barrioCtrl.text.isEmpty ? null : _barrioCtrl.text,
      licenciaConduccion: null,
      libretaMilitar: null,
      estadoCivil: null,
      numeroHijos: null,
      eps: null,
      tipoEps: null,
      nivelEducativo: _nivelEduCtrl.text.isEmpty ? null : _nivelEduCtrl.text,
      colegio: _colegioCtrl.text.isEmpty ? null : _colegioCtrl.text,
      estudiosSuperiores: _estSupCtrl.text.isEmpty ? null : _estSupCtrl.text,
      tituloObtenido: _tituloCtrl.text.isEmpty ? null : _tituloCtrl.text,
    );

    try {
      final resp = await widget.api.crearEstudiante(req);

      if (resp.statusCode == 200 || resp.statusCode == 201) {
        ScaffoldMessenger.of(context).showSnackBar(
          const SnackBar(content: Text('Estudiante creado correctamente')),
        );
      } else {
        ScaffoldMessenger.of(context)
            .showSnackBar(SnackBar(content: Text('Error: ${resp.statusCode}')));
      }
    } catch (e) {
      ScaffoldMessenger.of(context).showSnackBar(
        SnackBar(content: Text('Error: $e')),
      );
    } finally {
      setState(() => _loading = false);
    }
  }

  // ------- WIDGETS DE ESTILO -------
  InputDecoration _inputDecoration(String label) {
    return InputDecoration(
      labelText: label,
      filled: true,
      fillColor: Colors.white,
      contentPadding: const EdgeInsets.symmetric(horizontal: 14, vertical: 12),
      border: OutlineInputBorder(
        borderRadius: BorderRadius.circular(14),
        borderSide: BorderSide.none,
      ),
    );
  }

  Widget _card(Widget child) {
    return Container(
      padding: const EdgeInsets.all(18),
      decoration: BoxDecoration(
        color: Colors.white,
        borderRadius: BorderRadius.circular(18),
        boxShadow: [
          BoxShadow(
            color: Colors.black.withOpacity(0.07),
            blurRadius: 12,
            offset: const Offset(0, 4),
          )
        ],
      ),
      child: child,
    );
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: const Color(0xFFF5F7FA),
      appBar: AppBar(
        elevation: 0,
        backgroundColor: const Color(0xFFF5F7FA),
        title: const Text(
          "Crear Estudiante",
          style: TextStyle(color: Colors.black87),
        ),
      ),

      body: Form(
        key: _formKey,
        child: Stepper(
          type: StepperType.vertical,
          currentStep: _currentStep,
          onStepContinue: () {
            if (_currentStep < 2) {
              setState(() => _currentStep++);
            } else {
              _submit();
            }
          },
          onStepCancel: () {
            if (_currentStep > 0) {
              setState(() => _currentStep--);
            }
          },

          controlsBuilder: (context, details) {
            return Padding(
              padding: const EdgeInsets.only(top: 18),
              child: ElevatedButton(
                style: ElevatedButton.styleFrom(
                  backgroundColor: const Color(0xFF5AB4F8),
                  padding: const EdgeInsets.symmetric(horizontal: 26, vertical: 12),
                  shape: RoundedRectangleBorder(
                    borderRadius: BorderRadius.circular(14),
                  ),
                ),
                onPressed: details.onStepContinue,
                child: Text(_currentStep == 2 ? "Enviar" : "Siguiente"),
              ),
            );
          },

          steps: [
            Step(
              title: const Text("Datos personales"),
              isActive: _currentStep >= 0,
              content: _card(Column(
                children: [
                  TextFormField(
                    controller: _nombreCtrl,
                    decoration: _inputDecoration("Nombre"),
                    validator: (v) => v == null || v.isEmpty ? "Requerido" : null,
                  ),
                  const SizedBox(height: 10),

                  TextFormField(
                    controller: _documentoCtrl,
                    decoration: _inputDecoration("Documento"),
                    validator: _validateNumeric,
                  ),
                  const SizedBox(height: 10),

                  DropdownButtonFormField<TipoDocumento>(
                    value: _tipoDocumento,
                    decoration: _inputDecoration("Tipo de documento"),
                    items: TipoDocumento.values
                        .map((e) =>
                        DropdownMenuItem(value: e, child: Text(e.value)))
                        .toList(),
                    onChanged: (v) => setState(() => _tipoDocumento = v!),
                  ),
                  const SizedBox(height: 10),

                  DropdownButtonFormField<Sexo>(
                    value: _sexo,
                    decoration: _inputDecoration("Sexo"),
                    items: Sexo.values
                        .map((e) =>
                        DropdownMenuItem(value: e, child: Text(e.value)))
                        .toList(),
                    onChanged: (v) => setState(() => _sexo = v!),
                  ),
                ],
              )),
            ),

            Step(
              title: const Text("Contacto y ubicación"),
              isActive: _currentStep >= 1,
              content: _card(Column(
                children: [
                  TextFormField(
                    controller: _correoCtrl,
                    decoration: _inputDecoration("Correo"),
                    validator: _validateEmail,
                  ),
                  const SizedBox(height: 10),

                  TextFormField(
                    controller: _celularCtrl,
                    decoration: _inputDecoration("Celular"),
                  ),
                  const SizedBox(height: 10),

                  TextFormField(
                    controller: _direccionCtrl,
                    decoration: _inputDecoration("Dirección"),
                  ),
                  const SizedBox(height: 10),

                  TextFormField(
                    controller: _barrioCtrl,
                    decoration: _inputDecoration("Barrio"),
                  ),
                  const SizedBox(height: 10),

                  Row(
                    children: [
                      Expanded(
                        child: Text(
                          _fechaNacimiento == null
                              ? "Fecha de nacimiento"
                              : DateFormat("yyyy-MM-dd")
                              .format(_fechaNacimiento!),
                        ),
                      ),
                      TextButton(
                        onPressed: _pickDate,
                        child: const Text("Seleccionar fecha"),
                      )
                    ],
                  ),
                ],
              )),
            ),

            Step(
              title: const Text("Datos académicos"),
              isActive: _currentStep >= 2,
              content: _card(Column(
                children: [
                  TextFormField(
                    controller: _semestreCtrl,
                    decoration: _inputDecoration("Semestre"),
                    validator: (v) {
                      if (v == null || v.isEmpty) return null;
                      final n = int.tryParse(v);
                      if (n == null) return "Número inválido";
                      if (n < 1 || n > 12) return "Debe ser entre 1 y 12";
                      return null;
                    },
                  ),
                  const SizedBox(height: 10),

                  _programas.isEmpty
                      ? TextFormField(
                    decoration: _inputDecoration("Programa ID (manual)"),
                    onChanged: (v) => _programaId = int.tryParse(v),
                  )
                      : DropdownButtonFormField<int>(
                    value: _programaId,
                    decoration: _inputDecoration("Programa"),
                    items: _programas
                        .map((p) => DropdownMenuItem(
                      value: (p["id"] as num).toInt(),
                      child: Text(p["nombre"] ?? "Programa"),
                    ))
                        .toList(),
                    onChanged: (v) => setState(() => _programaId = v),
                  ),
                  const SizedBox(height: 10),

                  TextFormField(
                    controller: _nivelEduCtrl,
                    decoration: _inputDecoration("Nivel educativo"),
                  ),
                  const SizedBox(height: 10),

                  TextFormField(
                    controller: _colegioCtrl,
                    decoration: _inputDecoration("Colegio"),
                  ),
                  const SizedBox(height: 10),

                  TextFormField(
                    controller: _estSupCtrl,
                    decoration: _inputDecoration("Estudios superiores"),
                  ),
                  const SizedBox(height: 10),

                  TextFormField(
                    controller: _tituloCtrl,
                    decoration: _inputDecoration("Título obtenido"),
                  ),
                ],
              )),
            ),
          ],
        ),
      ),
    );
  }
}
