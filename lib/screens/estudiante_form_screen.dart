import 'dart:convert';

import 'package:flutter/material.dart';
import 'package:flutter_taskpath/estudiante_service.dart/estudiante_service.dart';
import 'package:flutter_taskpath/estudiante_service.dart/programa_service.dart';
import 'package:flutter_taskpath/models/programa_dto.dart';
import '../models/estudiante_request_dto.dart';

class EstudianteFormScreen extends StatefulWidget {
  const EstudianteFormScreen({super.key});

  @override
  State<EstudianteFormScreen> createState() => _EstudianteFormScreenState();
}

class _EstudianteFormScreenState extends State<EstudianteFormScreen> {
  final _formKey = GlobalKey<FormState>();

  // Controladores (todos los que tenías)
  final nombreCtrl = TextEditingController();
  final documentoCtrl = TextEditingController();
  final lugarNacimientoCtrl = TextEditingController();
  final fechaNacimientoCtrl = TextEditingController(); // yyyy-MM-dd
  final correoCtrl = TextEditingController();
  final celularCtrl = TextEditingController();
  final direccionCtrl = TextEditingController();
  final barrioCtrl = TextEditingController();
  final licenciaCtrl = TextEditingController();
  final libretaCtrl = TextEditingController();
  final estadoCivilCtrl = TextEditingController();
  final numHijosCtrl = TextEditingController();
  final epsCtrl = TextEditingController();
  final tipoEpsCtrl = TextEditingController();
  final nivelEducativoCtrl = TextEditingController();
  final colegioCtrl = TextEditingController();
  final estudiosSupCtrl = TextEditingController();
  final tituloCtrl = TextEditingController();
  final passwordCtrl = TextEditingController(); // opcional, si vacío usare documento como password

  // Dropdowns
  String? tipoDocumento;
  String? sexo;
  int? semestre;
  int? programaId;

  final estudianteService = EstudianteService();
  final programaService = ProgramaService();

  // Programas
  List<ProgramaDto> programas = [];
  bool loadingProgramas = true;
  String? programasError;

  bool submitting = false;

  // PageView controller / pasos
  final PageController _pageController = PageController();
  int _currentStep = 0;
  final int _totalSteps = 5;

  @override
  void initState() {
    super.initState();
    _cargarProgramas();
  }

  Future<void> _cargarProgramas() async {
    setState(() {
      loadingProgramas = true;
      programasError = null;
    });

    try {
      programas = await programaService.obtenerProgramasActivos();
    } catch (e) {
      programasError = e.toString();
    } finally {
      setState(() {
        loadingProgramas = false;
      });
    }
  }

  @override
  void dispose() {
    // Dispose controllers
    nombreCtrl.dispose();
    documentoCtrl.dispose();
    lugarNacimientoCtrl.dispose();
    fechaNacimientoCtrl.dispose();
    correoCtrl.dispose();
    celularCtrl.dispose();
    direccionCtrl.dispose();
    barrioCtrl.dispose();
    licenciaCtrl.dispose();
    libretaCtrl.dispose();
    estadoCivilCtrl.dispose();
    numHijosCtrl.dispose();
    epsCtrl.dispose();
    tipoEpsCtrl.dispose();
    nivelEducativoCtrl.dispose();
    colegioCtrl.dispose();
    estudiosSupCtrl.dispose();
    tituloCtrl.dispose();
    passwordCtrl.dispose();
    _pageController.dispose();
    super.dispose();
  }

  // Decoración reutilizable con bordes visibles y colores
  InputDecoration _fieldDecoration({required String hint, required IconData icon}) {
    return InputDecoration(
      hintText: hint,
      prefixIcon: Icon(icon, color: const Color(0xFF0A2A66)),
      filled: true,
      fillColor: Colors.white,
      contentPadding: const EdgeInsets.symmetric(vertical: 16, horizontal: 16),

      // Borde cuando está habilitado (no enfocado)
      enabledBorder: OutlineInputBorder(
        borderRadius: BorderRadius.circular(14),
        borderSide: BorderSide(color: Colors.grey.shade300, width: 1.2),
      ),

      // Borde cuando está enfocado
      focusedBorder: OutlineInputBorder(
        borderRadius: BorderRadius.circular(14),
        borderSide: const BorderSide(color: Color(0xFF0A2A66), width: 1.8),
      ),

      // Borde en error
      errorBorder: OutlineInputBorder(
        borderRadius: BorderRadius.circular(14),
        borderSide: BorderSide(color: Colors.red.shade400, width: 1.2),
      ),

      // Borde cuando está enfocado y hay error
      focusedErrorBorder: OutlineInputBorder(
        borderRadius: BorderRadius.circular(14),
        borderSide: BorderSide(color: Colors.red.shade700, width: 1.8),
      ),
    );
  }

  // Helper que envuelve cada campo con sombra suave para efecto 'despegado'
  Widget _wrapField(Widget child) {
    return Container(
      margin: const EdgeInsets.symmetric(vertical: 6),
      decoration: BoxDecoration(
        borderRadius: BorderRadius.circular(16),
        // shadow ligero
        boxShadow: [
          BoxShadow(
            color: Colors.black.withOpacity(0.06),
            blurRadius: 10,
            offset: const Offset(0, 4),
          ),
        ],
      ),
      child: child,
    );
  }

  // Valida solo los campos del paso actual (retorna true si ok)
  bool _validateStep(int step) {
    switch (step) {
      case 0:
        // Datos personales: nombre, documento, tipoDocumento, sexo
        if (nombreCtrl.text.trim().isEmpty) return _showStepError('Ingrese el nombre');
        if (documentoCtrl.text.trim().isEmpty) return _showStepError('Ingrese el documento');
        if (tipoDocumento == null) return _showStepError('Seleccione el tipo de documento');
        if (sexo == null) return _showStepError('Seleccione el sexo');
        return true;
      case 1:
        // Contacto: correo, celular, direccion
        if (correoCtrl.text.trim().isEmpty) return _showStepError('Ingrese el correo');
        if (celularCtrl.text.trim().isEmpty) return _showStepError('Ingrese el celular');
        if (direccionCtrl.text.trim().isEmpty) return _showStepError('Ingrese la dirección');
        return true;
      case 2:
        // Documentos / Familia: licenciaLibre, libreta, estadoCivil, numHijos (numHijos optional but must be numeric if provided)
        if (numHijosCtrl.text.trim().isNotEmpty) {
          final n = int.tryParse(numHijosCtrl.text.trim());
          if (n == null) return _showStepError('Número de hijos debe ser numérico');
        }
        return true;
      case 3:
        // Salud: eps (optional), tipoEps (optional) -> no strict validation
        return true;
      case 4:
        // Académico: semestre, programaId (required)
        if (semestre == null) return _showStepError('Seleccione el semestre');
        if (programaId == null) return _showStepError('Seleccione un programa');
        return true;
      default:
        return true;
    }
  }

  // Muestra snackbar con error y retorna false para facilitar uso en _validateStep
  bool _showStepError(String message) {
    ScaffoldMessenger.of(context).showSnackBar(SnackBar(content: Text(message)));
    return false;
  }

  void _nextStep() {
    if (!_validateStep(_currentStep)) return;
    if (_currentStep < _totalSteps - 1) {
      setState(() => _currentStep += 1);
      _pageController.animateToPage(_currentStep, duration: const Duration(milliseconds: 300), curve: Curves.easeInOut);
    }
  }

  void _prevStep() {
    if (_currentStep > 0) {
      setState(() => _currentStep -= 1);
      _pageController.animateToPage(_currentStep, duration: const Duration(milliseconds: 300), curve: Curves.easeInOut);
    }
  }

  Future<void> _onSubmit() async {
    // Validar último paso también
    if (!_validateStep(_currentStep)) return;

    // Validar totalidad del formulario (si quieres validaciones adicionales globales)
    if (!_formKey.currentState!.validate()) {
      ScaffoldMessenger.of(context).showSnackBar(const SnackBar(content: Text('Complete los campos requeridos')));
      return;
    }

    if (programaId == null) {
      ScaffoldMessenger.of(context).showSnackBar(const SnackBar(content: Text('Seleccione un programa')));
      return;
    }

    setState(() => submitting = true);

    final dto = EstudianteRequestDto(
      nombre: nombreCtrl.text.trim(),
      documento: documentoCtrl.text.trim(),
      tipoDocumento: tipoDocumento ?? '',
      sexo: sexo ?? '',
      lugarNacimiento: lugarNacimientoCtrl.text.trim(),
      fechaNacimiento: fechaNacimientoCtrl.text.trim(),
      correo: correoCtrl.text.trim(),
      celular: celularCtrl.text.trim(),
      direccion: direccionCtrl.text.trim(),
      barrio: barrioCtrl.text.trim(),
      licenciaConduccion: licenciaCtrl.text.trim(),
      libretaMilitar: libretaCtrl.text.trim(),
      estadoCivil: estadoCivilCtrl.text.trim(),
      numeroHijos: numHijosCtrl.text.isEmpty ? 0 : int.parse(numHijosCtrl.text),
      eps: epsCtrl.text.trim(),
      tipoEps: tipoEpsCtrl.text.trim(),
      semestre: semestre ?? 1,
      programaId: programaId!,
      nivelEducativo: nivelEducativoCtrl.text.trim(),
      colegio: colegioCtrl.text.trim(),
      estudiosSuperiores: estudiosSupCtrl.text.trim(),
      tituloObtenido: tituloCtrl.text.trim(),
      password: passwordCtrl.text.trim().isEmpty ? documentoCtrl.text.trim() : passwordCtrl.text.trim(),
      activo: true,
    );

    print("Estudiante JSON a enviar: ${jsonEncode(dto.toJson())}");

    try {
      await estudianteService.crearEstudiante(dto);
      ScaffoldMessenger.of(context).showSnackBar(const SnackBar(content: Text('Estudiante creado correctamente')));
      Navigator.of(context).maybePop();
    } catch (e) {
      ScaffoldMessenger.of(context).showSnackBar(SnackBar(content: Text('Error al crear estudiante: $e')));
    } finally {
      setState(() => submitting = false);
    }
  }

  Widget _stepIndicator() {
    const labels = [
      'Personales',
      'Contacto',
      'Docs / Familia',
      'Salud',
      'Académico'
    ];
    return Row(
      mainAxisAlignment: MainAxisAlignment.spaceBetween,
      children: List.generate(_totalSteps, (i) {
        final isActive = i == _currentStep;
        return Expanded(
          child: Column(
            children: [
              Container(
                width: isActive ? 28 : 12,
                height: 12,
                decoration: BoxDecoration(
                  color: isActive ? const Color(0xFF0A2A66) : Colors.grey.shade300,
                  borderRadius: BorderRadius.circular(6),
                ),
              ),
              const SizedBox(height: 6),
              Text(
                labels[i],
                style: TextStyle(fontSize: 11, color: isActive ? const Color(0xFF0A2A66) : Colors.black54),
                textAlign: TextAlign.center,
              ),
            ],
          ),
        );
      }),
    );
  }

  Widget _buildDropdownPlaceholder<T>({
    required String label,
    required T? value,
    required String placeholderText,
    required List<DropdownMenuItem<T>> items,
    required void Function(T?) onChanged,
    String? Function(T?)? validator,
  }) {
    final allItems = <DropdownMenuItem<T>>[
      DropdownMenuItem<T>(
        value: null,
        enabled: false,
        child: Text(placeholderText, style: const TextStyle(color: Colors.grey)),
      ),
      ...items,
    ];
    return DropdownButtonFormField<T>(
      value: value,
      decoration: InputDecoration(
        labelText: label,
        filled: true,
        fillColor: Colors.white,
        contentPadding: const EdgeInsets.symmetric(vertical: 16, horizontal: 12),
        enabledBorder: OutlineInputBorder(
          borderRadius: BorderRadius.circular(14),
          borderSide: BorderSide(color: Colors.grey.shade300, width: 1.2),
        ),
        focusedBorder: const OutlineInputBorder(
          borderRadius: BorderRadius.all(Radius.circular(14)),
          borderSide: BorderSide(color: Color(0xFF0A2A66), width: 1.8),
        ),
      ),
      items: allItems,
      onChanged: onChanged,
      validator: validator ?? (v) => v == null ? 'Seleccione una opción' : null,
    );
  }

  @override
  Widget build(BuildContext context) {
    final size = MediaQuery.of(context).size;
    // evitamos el error num→double usando toDouble y literales double
    final double cardWidth = size.width < 520 ? (size.width - 32.0) : 520.0;

    return Scaffold(
      backgroundColor: const Color(0xFFE8F1FC),
      appBar: AppBar(title: const Text('Registrar Estudiante'), backgroundColor: const Color(0xFF0A2A66)),
      body: loadingProgramas
    ? const Center(
        child: Column(
          mainAxisSize: MainAxisSize.min,
          children: [
            CircularProgressIndicator(),
            SizedBox(height: 16),
            Text(
              "Espera hasta que el servidor esté nuevamente en línea...",
              style: TextStyle(fontSize: 16, color: Colors.black54),
              textAlign: TextAlign.center,
            ),
          ],
        ),
      )
              : SafeArea(
                  child: SingleChildScrollView(
                    padding: const EdgeInsets.symmetric(vertical: 20, horizontal: 16),
                    child: Center(
                      child: Container(
                        width: cardWidth,
                        padding: const EdgeInsets.all(20),
                        decoration: BoxDecoration(
                          color: Colors.white,
                          borderRadius: BorderRadius.circular(20),
                          boxShadow: [BoxShadow(color: Colors.black.withOpacity(0.08), blurRadius: 14, offset: const Offset(0, 6))],
                        ),
                        child: Form(
                          key: _formKey,
                          child: Column(
                            children: [
                              // Header
                              const Text('Registro', style: TextStyle(fontSize: 28, fontWeight: FontWeight.bold, color: Color(0xFF0A2A66))),
                              const SizedBox(height: 6),
                              const Text('Ingresa tus datos', style: TextStyle(fontSize: 16, color: Colors.black54)),
                              const SizedBox(height: 18),

                              // Indicador de pasos
                              _stepIndicator(),
                              const SizedBox(height: 18),

                              // PageView con pasos
                              SizedBox(
                                height: 520, // altura razonable para los campos; adaptable si necesitas amortiguar
                                child: PageView(
                                  controller: _pageController,
                                  physics: const NeverScrollableScrollPhysics(),
                                  children: [
                                    // Paso 0 - Datos personales
                                    SingleChildScrollView(
                                      child: Column(
                                        crossAxisAlignment: CrossAxisAlignment.start,
                                        children: [
                                          _wrapField(
                                            TextFormField(
                                              controller: nombreCtrl,
                                              decoration: _fieldDecoration(hint: 'Nombre completo', icon: Icons.person),
                                              validator: (v) => v == null || v.isEmpty ? 'Requerido' : null,
                                            ),
                                          ),
                                          const SizedBox(height: 12),
                                          _wrapField(
                                            TextFormField(
                                              controller: documentoCtrl,
                                              decoration: _fieldDecoration(hint: 'Documento', icon: Icons.badge),
                                              validator: (v) => v == null || v.isEmpty ? 'Requerido' : null,
                                            ),
                                          ),
                                          const SizedBox(height: 12),
                                          _wrapField(
                                            _buildDropdownPlaceholder<String>(
                                              label: 'Tipo de documento',
                                              value: tipoDocumento,
                                              placeholderText: 'Seleccionar...',
                                              items: ['CC', 'TI', 'CE'].map((e) => DropdownMenuItem(value: e, child: Text(e))).toList(),
                                              onChanged: (v) => setState(() => tipoDocumento = v),
                                            ),
                                          ),
                                          const SizedBox(height: 12),
                                          _wrapField(
                                            _buildDropdownPlaceholder<String>(
                                              label: 'Sexo',
                                              value: sexo,
                                              placeholderText: 'Seleccionar...',
                                              items: [
                                                DropdownMenuItem(value: "MASCULINO", child: Text("Masculino")),
                                                DropdownMenuItem(value: "FEMENINO", child: Text("Femenino")),
                                              ],
                                              onChanged: (v) => setState(() => sexo = v),
                                            ),
                                          ),
                                          const SizedBox(height: 12),
                                          _wrapField(
                                            TextFormField(
                                              controller: lugarNacimientoCtrl,
                                              decoration: _fieldDecoration(hint: 'Lugar de nacimiento', icon: Icons.location_city),
                                            ),
                                          ),
                                          const SizedBox(height: 12),
                                          _wrapField(
                                            TextFormField(
                                              controller: fechaNacimientoCtrl,
                                              decoration: _fieldDecoration(hint: 'Fecha nacimiento (yyyy-MM-dd)', icon: Icons.calendar_today),
                                            ),
                                          ),
                                        ],
                                      ),
                                    ),

                                    // Paso 1 - Contacto
                                    SingleChildScrollView(
                                      child: Column(
                                        crossAxisAlignment: CrossAxisAlignment.start,
                                        children: [
                                          _wrapField(
                                            TextFormField(
                                              controller: correoCtrl,
                                              decoration: _fieldDecoration(hint: 'Correo electrónico', icon: Icons.email),
                                              keyboardType: TextInputType.emailAddress,
                                              validator: (v) => v == null || v.isEmpty ? 'Requerido' : null,
                                            ),
                                          ),
                                          const SizedBox(height: 12),
                                          _wrapField(
                                            TextFormField(
                                              controller: celularCtrl,
                                              decoration: _fieldDecoration(hint: 'Celular', icon: Icons.phone_android),
                                              keyboardType: TextInputType.phone,
                                              validator: (v) => v == null || v.isEmpty ? 'Requerido' : null,
                                            ),
                                          ),
                                          const SizedBox(height: 12),
                                          _wrapField(
                                            TextFormField(
                                              controller: direccionCtrl,
                                              decoration: _fieldDecoration(hint: 'Dirección', icon: Icons.home_rounded),
                                              validator: (v) => v == null || v.isEmpty ? 'Requerido' : null,
                                            ),
                                          ),
                                          const SizedBox(height: 12),
                                          _wrapField(
                                            TextFormField(
                                              controller: barrioCtrl,
                                              decoration: _fieldDecoration(hint: 'Barrio', icon: Icons.map),
                                            ),
                                          ),
                                        ],
                                      ),
                                    ),

                                    // Paso 2 - Documentos / Familia
                                    SingleChildScrollView(
                                      child: Column(
                                        crossAxisAlignment: CrossAxisAlignment.start,
                                        children: [
                                          _wrapField(
                                            TextFormField(
                                              controller: licenciaCtrl,
                                              decoration: _fieldDecoration(hint: 'Licencia de conducción', icon: Icons.drive_eta),
                                            ),
                                          ),
                                          const SizedBox(height: 12),
                                          _wrapField(
                                            TextFormField(
                                              controller: libretaCtrl,
                                              decoration: _fieldDecoration(hint: 'Libreta militar', icon: Icons.shield),
                                            ),
                                          ),
                                          const SizedBox(height: 12),
                                          _wrapField(
                                            TextFormField(
                                              controller: estadoCivilCtrl,
                                              decoration: _fieldDecoration(hint: 'Estado civil', icon: Icons.people),
                                            ),
                                          ),
                                          const SizedBox(height: 12),
                                          _wrapField(
                                            TextFormField(
                                              controller: numHijosCtrl,
                                              decoration: _fieldDecoration(hint: 'Número de hijos', icon: Icons.child_care),
                                              keyboardType: TextInputType.number,
                                            ),
                                          ),
                                        ],
                                      ),
                                    ),

                                    // Paso 3 - Salud
                                    SingleChildScrollView(
                                      child: Column(
                                        crossAxisAlignment: CrossAxisAlignment.start,
                                        children: [
                                          _wrapField(
                                            TextFormField(
                                              controller: epsCtrl,
                                              decoration: _fieldDecoration(hint: 'EPS', icon: Icons.local_hospital),
                                            ),
                                          ),
                                          const SizedBox(height: 12),
                                          _wrapField(
                                            TextFormField(
                                              controller: tipoEpsCtrl,
                                              decoration: _fieldDecoration(hint: 'Tipo EPS', icon: Icons.medical_services),
                                            ),
                                          ),
                                        ],
                                      ),
                                    ),

                                    // Paso 4 - Académico & Seguridad (final)
                                    SingleChildScrollView(
                                      child: Column(
                                        crossAxisAlignment: CrossAxisAlignment.start,
                                        children: [
                                          _wrapField(
                                            _buildDropdownPlaceholder<int>(
                                              label: 'Semestre',
                                              value: semestre,
                                              placeholderText: 'Seleccionar...',
                                              items: List.generate(12, (i) => DropdownMenuItem(value: i + 1, child: Text('Semestre ${i + 1}'))),
                                              onChanged: (v) => setState(() => semestre = v),
                                            ),
                                          ),
                                          const SizedBox(height: 12),
                                          _wrapField(
                                            _buildDropdownPlaceholder<int>(
                                              label: 'Programa',
                                              value: programaId,
                                              placeholderText: 'Seleccionar...',
                                              items: programas.map((p) => DropdownMenuItem(value: p.id, child: Text(p.nombre))).toList(),
                                              onChanged: (v) => setState(() => programaId = v),
                                              validator: (v) => v == null ? 'Seleccione un programa' : null,
                                            ),
                                          ),
                                          const SizedBox(height: 12),
                                          _wrapField(
                                            TextFormField(
                                              controller: nivelEducativoCtrl,
                                              decoration: _fieldDecoration(hint: 'Nivel educativo', icon: Icons.school),
                                            ),
                                          ),
                                          const SizedBox(height: 12),
                                          _wrapField(
                                            TextFormField(
                                              controller: colegioCtrl,
                                              decoration: _fieldDecoration(hint: 'Colegio', icon: Icons.apartment),
                                            ),
                                          ),
                                          const SizedBox(height: 12),
                                          _wrapField(
                                            TextFormField(
                                              controller: estudiosSupCtrl,
                                              decoration: _fieldDecoration(hint: 'Estudios superiores', icon: Icons.workspace_premium),
                                            ),
                                          ),
                                          const SizedBox(height: 12),
                                          _wrapField(
                                            TextFormField(
                                              controller: tituloCtrl,
                                              decoration: _fieldDecoration(hint: 'Título obtenido', icon: Icons.card_membership),
                                            ),
                                          ),
                                          
                                          ],
                                      ),
                                    ),
                                  ],
                                ),
                              ),

                              const SizedBox(height: 18),

                              // Botones Prev / Next / Submit
                              Row(
                                children: [
                                  if (_currentStep > 0)
                                    Expanded(
                                      child: OutlinedButton(
                                        onPressed: _prevStep,
                                        style: OutlinedButton.styleFrom(
                                          side: BorderSide(color: Colors.grey.shade300),
                                          shape: RoundedRectangleBorder(borderRadius: BorderRadius.circular(12)),
                                          padding: const EdgeInsets.symmetric(vertical: 14),
                                        ),
                                        child: const Text('Anterior', style: TextStyle(color: Colors.black87)),
                                      ),
                                    ),
                                  if (_currentStep > 0) const SizedBox(width: 12),
                                  Expanded(
                                    child: _currentStep == _totalSteps - 1
                                        ? ElevatedButton(
                                            onPressed: submitting ? null : _onSubmit,
                                            style: ElevatedButton.styleFrom(
                                              backgroundColor: const Color(0xFF0A2A66),
                                              padding: const EdgeInsets.symmetric(vertical: 14),
                                              shape: RoundedRectangleBorder(borderRadius: BorderRadius.circular(12)),
                                            ),
                                            child: submitting ? const SizedBox(height: 18, width: 18, child: CircularProgressIndicator(color: Colors.white, strokeWidth: 2)) : const Text('Registrar', style: TextStyle(color: Colors.white)),
                                          )
                                        : ElevatedButton(
                                            onPressed: _nextStep,
                                            style: ElevatedButton.styleFrom(
                                              backgroundColor: const Color(0xFF0A2A66),
                                              padding: const EdgeInsets.symmetric(vertical: 14),
                                              shape: RoundedRectangleBorder(borderRadius: BorderRadius.circular(12)),
                                            ),
                                            child: const Text('Siguiente', style: TextStyle(color: Colors.white)),
                                          ),
                                  ),
                                ],
                              ),
                            ],
                          ),
                        ),
                      ),
                    ),
                  ),
                ),
    );
  }
}



