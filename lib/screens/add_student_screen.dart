// lib/screens/add_student_screen.dart
//
// Pantalla para registrar un nuevo estudiante en el sistema.
// Implementa un formulario con validaciones de negocio y manejo
// correcto del ciclo de vida del widget.
//
// =============================================================
// CORRECCIÓN DEL BUG #3
// Tipo: Error de ciclo de vida (Lifecycle)
// Solución: Implementar correctamente dispose() para liberar
// los TextEditingController y evitar fugas de memoria.
// =============================================================

import 'package:flutter/material.dart';
import 'package:go_router/go_router.dart';
import '../models/student.dart';
import '../services/student_store.dart';

class AddStudentScreen extends StatefulWidget {
  const AddStudentScreen({super.key});

  @override
  State<AddStudentScreen> createState() => _AddStudentScreenState();
}

class _AddStudentScreenState extends State<AddStudentScreen> {

  // Declaración de los controllers
  late TextEditingController _nameController;
  late TextEditingController _idController;
  late TextEditingController _emailController;
  late TextEditingController _cycleController;

  final _formKey = GlobalKey<FormState>();

  bool _isSubmitting = false;

  // ============================================================
  // initState()
  // ============================================================
  // Se ejecuta cuando el widget se crea por primera vez.
  // Aquí inicializamos los TextEditingController.
  @override
  void initState() {
    super.initState();

    _nameController = TextEditingController();
    _idController = TextEditingController();
    _emailController = TextEditingController();
    _cycleController = TextEditingController();
  }

  // ============================================================
  // dispose()
  // ============================================================
  // Se ejecuta cuando el widget se elimina del árbol.
  // Aquí liberamos los controllers para evitar memory leaks.
  @override
  void dispose() {
    _nameController.dispose();
    _idController.dispose();
    _emailController.dispose();
    _cycleController.dispose();
    super.dispose();
  }

// ============================================================
// MÉTODO: _submitForm()
// ============================================================
// Controla todo el flujo de registro del estudiante:
//
// - Valida el formulario
// -Si es válido:
//      - Guarda el estado
//      - Construye el objeto Student
//      - Lo agrega a la lista de estudiantes
//      - Limpia los campos
//      - Navega a Home
// -Si NO es válido:
//      - No se realiza ninguna acción
// ============================================================

void _submitForm() {

  // 1️ VALIDAR FORMULARIO
  // Si alguna regla de validación falla,
  // el método retorna y NO continúa el flujo.
  if (!_formKey.currentState!.validate()) return;

  // 2️ GUARDAR ESTADO DEL FORMULARIO
  _formKey.currentState!.save();

  // Mostrar estado de carga
  setState(() => _isSubmitting = true);

  // 3️ CONSTRUIR OBJETO STUDENT
  final newStudent = Student(
    id: _idController.text.trim(),
    fullName: _nameController.text.trim(),
    email: _emailController.text.trim(),
    cycle: int.parse(_cycleController.text.trim()),
  );

  // 4️ AGREGAR ESTUDIANTE A LA LISTA LOCAL
  // (o almacenamiento simulado)
  StudentStore.instance.addStudent(newStudent);

  // 5️ LIMPIAR CAMPOS DEL FORMULARIO
  _nameController.clear();
  _idController.clear();
  _emailController.clear();
  _cycleController.clear();

  setState(() => _isSubmitting = false);

  // 6️ MOSTRAR MENSAJE DE CONFIRMACIÓN
  ScaffoldMessenger.of(context).showSnackBar(
    SnackBar(
      content: Text('✅ ${newStudent.fullName} registrado correctamente.'),
      backgroundColor: const Color(0xFF1A3A5C),
      behavior: SnackBarBehavior.floating,
    ),
  );

// Navegar a Home después de registrar
context.go('/home');
}

  // ============================================================
  // MÉTODO BUILD
  // ============================================================
  @override
  Widget build(BuildContext context) {
    return Scaffold(

      // Color de fondo de la pantalla
      backgroundColor: const Color(0xFFF5F7FA),

      // ========================================================
      // APPBAR
      // ========================================================
      appBar: AppBar(
        title: const Text(
          'Registrar Estudiante',
          style: TextStyle(fontWeight: FontWeight.bold, color: Colors.white),
        ),
        backgroundColor: const Color(0xFF1A3A5C),
        iconTheme: const IconThemeData(color: Colors.white),

        // Botón para regresar
        leading: IconButton(
          icon: const Icon(Icons.arrow_back),
          onPressed: () => context.go('/home'),
        ),
      ),

      // ========================================================
      // BODY
      // ========================================================
      body: SafeArea(
        child: SingleChildScrollView(

          // Padding general del formulario
          padding: const EdgeInsets.all(24),

          child: Form(
            key: _formKey,

            // Valida automáticamente cuando el usuario escribe
            autovalidateMode: AutovalidateMode.onUserInteraction,

            child: Column(
              crossAxisAlignment: CrossAxisAlignment.stretch,
              children: [

                // Encabezado visual del formulario
                const _FormHeader(),

                const SizedBox(height: 24),

                // ==================================================
                // CAMPO NOMBRE
                // ==================================================
                _buildLabel('Nombre Completo', Icons.person),

                const SizedBox(height: 8),

                TextFormField(
                  controller: _nameController,

                  textCapitalization: TextCapitalization.words,

                  decoration: _inputDecoration(
                    hint: 'Ej. María José Quispe Condori',
                  ),

                validator: (value) {
                  if (value == null || value.trim().isEmpty) {
                    return 'El nombre no puede estar vacío';
                  }
                  if (value.trim().length < 5) {
                    return 'El nombre debe tener al menos 5 caracteres';
                  }
                  return null;
                },
              ),

                const SizedBox(height: 20),

                // ==================================================
                // CAMPO CÓDIGO UAC
                // ==================================================
                _buildLabel('Código UAC', Icons.badge),

                const SizedBox(height: 8),

                TextFormField(
                  controller: _idController,

                  textCapitalization: TextCapitalization.characters,

                  decoration: _inputDecoration(
                    hint: 'Ej. UAC-0042',
                  ),

                  validator: (value) {

                    if (value == null || value.trim().isEmpty) {
                      return 'El código no puede estar vacío';
                    }

                    final regex = RegExp(r'^UAC-\d{4}$');

                    if (!regex.hasMatch(value.trim())) {
                      return 'Formato inválido. Use UAC-XXXX (4 dígitos)';
                    }

                    return null;
                  },
                ),

                const SizedBox(height: 20),

                // ==================================================
                // CAMPO EMAIL
                // ==================================================
                _buildLabel('Correo Institucional', Icons.email),

                const SizedBox(height: 8),

                TextFormField(
                  controller: _emailController,

                  keyboardType: TextInputType.emailAddress,

                  decoration: _inputDecoration(
                    hint: 'Ej. m.quispe@uandina.edu.pe',
                  ),

                  validator: (value) {

                    if (value == null || value.trim().isEmpty) {
                      return 'El correo no puede estar vacío';
                    }

                    final regex = RegExp(
                      r'^[\w\.\-]+@uandina\.edu\.pe$',
                      caseSensitive: false,
                    );

                    if (!regex.hasMatch(value.trim())) {
                      return 'Solo se aceptan correos @uandina.edu.pe';
                    }

                    return null;
                  },
                ),

                const SizedBox(height: 20),

                // ==================================================
                // CAMPO CICLO
                // ==================================================
                _buildLabel('Ciclo de Estudios', Icons.school),

                const SizedBox(height: 8),

                TextFormField(
                  controller: _cycleController,

                  keyboardType: TextInputType.number,

                  decoration: _inputDecoration(
                    hint: 'Número del 1 al 10',
                  ),

                  validator: (value) {

                    if (value == null || value.trim().isEmpty) {
                      return 'El ciclo no puede estar vacío';
                    }

                    final cycleNum = int.tryParse(value.trim());

                    if (cycleNum == null) {
                      return 'Ingrese un número válido';
                    }

                    if (cycleNum < 1 || cycleNum > 10) {
                      return 'El ciclo debe estar entre 1 y 10';
                    }

                    return null;
                  },
                ),

                const SizedBox(height: 32),

                // ==================================================
                // BOTÓN REGISTRAR
                // ==================================================
                SizedBox(
                  height: 52,
                  child: ElevatedButton.icon(

                    onPressed: _isSubmitting ? null : _submitForm,

                    style: ElevatedButton.styleFrom(
                      backgroundColor: const Color(0xFF1A3A5C),
                      foregroundColor: Colors.white,
                      shape: RoundedRectangleBorder(
                        borderRadius: BorderRadius.circular(12),
                      ),
                    ),

                    icon: _isSubmitting
                        ? const SizedBox(
                            width: 20,
                            height: 20,
                            child: CircularProgressIndicator(
                              strokeWidth: 2,
                              color: Colors.white,
                            ),
                          )
                        : const Icon(Icons.save),

                    label: Text(
                      _isSubmitting ? 'Registrando...' : 'Registrar Estudiante',
                      style: const TextStyle(
                        fontSize: 16,
                        fontWeight: FontWeight.bold,
                      ),
                    ),
                  ),
                ),

                const SizedBox(height: 16),

                // ==================================================
                // BOTÓN CANCELAR
                // ==================================================
                TextButton(
                  onPressed: () => context.go('/home'),
                  child: const Text(
                    'Cancelar',
                    style: TextStyle(color: Colors.grey),
                  ),
                ),
              ],
            ),
          ),
        ),
      ),
    );
  }

  // ============================================================
  // WIDGET PARA ETIQUETAS DEL FORMULARIO
  // ============================================================
  Widget _buildLabel(String text, IconData icon) {
    return Row(
      children: [
        Icon(icon, size: 18, color: const Color(0xFF2E75B6)),
        const SizedBox(width: 8),
        Text(
          text,
          style: const TextStyle(
            fontWeight: FontWeight.w600,
            fontSize: 14,
            color: Color(0xFF1A3A5C),
          ),
        ),
      ],
    );
  }

  // ============================================================
  // DECORACIÓN DE LOS INPUTS
  // ============================================================
  InputDecoration _inputDecoration({required String hint}) {
    return InputDecoration(
      hintText: hint,
      hintStyle: const TextStyle(color: Colors.grey),
      filled: true,
      fillColor: Colors.white,
      border: OutlineInputBorder(
        borderRadius: BorderRadius.circular(10),
        borderSide: const BorderSide(color: Color(0xFFCCCCCC)),
      ),
      contentPadding: const EdgeInsets.symmetric(horizontal: 16, vertical: 14),
    );
  }
}


// ============================================================
// WIDGET: ENCABEZADO DEL FORMULARIO
// ============================================================
class _FormHeader extends StatelessWidget {
  const _FormHeader();

  @override
  Widget build(BuildContext context) {
    return Container(
      padding: const EdgeInsets.all(20),

      decoration: BoxDecoration(
        color: const Color(0xFF1A3A5C),
        borderRadius: BorderRadius.circular(16),
      ),

      child: const Row(
        children: [
          Icon(Icons.person_add_alt_1, color: Colors.white, size: 36),

          SizedBox(width: 16),

          Expanded(
            child: Column(
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                Text(
                  'Nuevo Estudiante',
                  style: TextStyle(
                    color: Colors.white,
                    fontSize: 18,
                    fontWeight: FontWeight.bold,
                  ),
                ),

                SizedBox(height: 4),

                Text(
                  'Complete todos los campos con información válida.',
                  style: TextStyle(color: Color(0xAAFFFFFF), fontSize: 12),
                ),
              ],
            ),
          ),
        ],
      ),
    );
  }
}