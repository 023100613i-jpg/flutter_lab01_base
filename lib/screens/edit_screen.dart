// lib/screens/edit_screen.dart
//Esta pantalla permite modificar los datos de un estudiante ya
// registrado en la aplicación.
//
// FUNCIONAMIENTO GENERAL:
//
// 1. La pantalla recibe el ID del estudiante mediante la ruta
//    dinámica definida en go_router: /edit/:id.
//
// 2. Con ese ID se busca el estudiante en el almacenamiento
//    local utilizando la clase StudentStore.
//
// 3. Los datos recuperados se cargan automáticamente en los
//    TextEditingController para mostrar la información actual
//    en el formulario.
//
// 4. El usuario puede modificar los campos del formulario.
//
// 5. Al presionar el botón "Guardar Cambios":
//      - Se valida el formulario.
//      - Se construye un nuevo objeto Student con los datos
//        actualizados.
//      - Se actualiza el estudiante en StudentStore.
//      - Se muestra un mensaje de confirmación.
//      - Se navega nuevamente a la pantalla principal.
//
// Además, se implementa correctamente el ciclo de vida del
// widget liberando los TextEditingController en dispose()
// para evitar memory leaks.
// ---------------------------------------------------------------

import 'package:flutter/material.dart';
import 'package:go_router/go_router.dart';
import '../models/student.dart';
import '../services/student_store.dart';

/// ---------------------------------------------------------------
/// CLASE PRINCIPAL: EditScreen
/// ---------------------------------------------------------------
///
/// Widget Stateful que representa la pantalla de edición.
///
/// Recibe como parámetro el ID del estudiante que será editado.
/// Este ID proviene de la ruta dinámica configurada en GoRouter.
///
/// Ejemplo de ruta:
/// /edit/UAC-0001
///
/// En ese caso:
/// studentId = "UAC-0001"
class EditScreen extends StatefulWidget {
  const EditScreen({super.key, required this.studentId});

  /// ID del estudiante recibido desde la navegación
  /// mediante go_router (pathParameters).
  final String studentId;

  @override
  State<EditScreen> createState() => _EditScreenState();
}

/// ---------------------------------------------------------------
/// ESTADO DEL WIDGET
/// ---------------------------------------------------------------
///
/// Esta clase contiene toda la lógica de la pantalla:
///
/// - Inicialización de datos
/// - Controladores del formulario
/// - Validaciones
/// - Guardado de cambios
/// - Navegación
class _EditScreenState extends State<EditScreen> {

  /// -----------------------------------------------------------
  /// GlobalKey del formulario
  /// -----------------------------------------------------------
  ///
  /// Permite acceder al estado del formulario para:
  /// - Validar los campos
  /// - Guardar los valores
  ///
  /// Es obligatorio cuando se utilizan formularios en Flutter.
  final _formKey = GlobalKey<FormState>();

  /// -----------------------------------------------------------
  /// CONTROLADORES DE TEXTO
  /// -----------------------------------------------------------
  ///
  /// Los TextEditingController permiten:
  ///
  /// - Controlar el contenido de los TextFormField
  /// - Leer los valores ingresados por el usuario
  /// - Pre-cargar datos existentes
  ///
  /// Se inicializan en initState() y se liberan en dispose().
  late final TextEditingController _nameController;
  late final TextEditingController _idController;
  late final TextEditingController _emailController;
  late final TextEditingController _cycleController;

  /// -----------------------------------------------------------
  /// ESTUDIANTE ORIGINAL
  /// -----------------------------------------------------------
  ///
  /// Contiene la información original del estudiante antes
  /// de realizar modificaciones.
  ///
  /// Se obtiene desde StudentStore utilizando el ID recibido
  /// desde la navegación.
  Student? _originalStudent;

  /// -----------------------------------------------------------
  /// MÉTODO initState()
  /// -----------------------------------------------------------
  ///
  /// Método del ciclo de vida que se ejecuta una sola vez
  /// cuando el widget es creado.
  ///
  /// Aquí se realizan las siguientes acciones:
  ///
  /// 1. Buscar el estudiante en StudentStore
  /// 2. Inicializar los TextEditingController
  /// 3. Pre-cargar los valores actuales en el formulario
  @override
  void initState() {
    super.initState();

    // Buscar el estudiante en el almacenamiento
    // utilizando el ID recibido desde la ruta.
    _originalStudent = StudentStore.instance.findById(widget.studentId);

    // ---------------------------------------------------------
    // Inicialización de los controladores con datos actuales
    // ---------------------------------------------------------

    _nameController = TextEditingController(
      text: _originalStudent?.fullName ?? '',
    );

    _idController = TextEditingController(
      text: _originalStudent?.id ?? '',
    );

    _emailController = TextEditingController(
      text: _originalStudent?.email ?? '',
    );

    _cycleController = TextEditingController(
      text: _originalStudent?.cycle.toString() ?? '',
    );
  }

  /// -----------------------------------------------------------
  /// MÉTODO dispose()
  /// -----------------------------------------------------------
  ///
  /// Método del ciclo de vida que se ejecuta cuando el widget
  /// se elimina del árbol de widgets.
  ///
  /// Es extremadamente importante liberar los controladores
  /// para evitar fugas de memoria (memory leaks).
  @override
  void dispose() {

    _nameController.dispose();
    _idController.dispose();
    _emailController.dispose();
    _cycleController.dispose();

    super.dispose();
  }

  /// -----------------------------------------------------------
  /// MÉTODO _submitEdit()
  /// -----------------------------------------------------------
  ///
  /// Se ejecuta cuando el usuario presiona el botón
  /// "Guardar Cambios".
  ///
  /// Flujo de ejecución:
  ///
  /// 1. Validar el formulario
  /// 2. Construir el objeto actualizado
  /// 3. Actualizar el estudiante en StudentStore
  /// 4. Mostrar mensaje de confirmación
  /// 5. Navegar a la pantalla principal
  void _submitEdit() {

    // Si el formulario no pasa la validación
    // se cancela el proceso.
    if (!_formKey.currentState!.validate()) return;

    // Guarda el estado actual del formulario
    _formKey.currentState!.save();

    // Crear un nuevo objeto Student con los datos editados
    final updatedStudent = Student(
      id: _idController.text.trim(),
      fullName: _nameController.text.trim(),
      email: _emailController.text.trim(),
      cycle: int.parse(_cycleController.text.trim()),
      photoUrl: _originalStudent?.photoUrl,
    );

    // Actualizar el estudiante en el almacenamiento local
    StudentStore.instance.updateStudent(updatedStudent);

    // Mostrar notificación visual al usuario
    ScaffoldMessenger.of(context).showSnackBar(
      const SnackBar(
        content: Text('✅ Datos actualizados correctamente.'),
        backgroundColor: Color(0xFF1A3A5C),
        behavior: SnackBarBehavior.floating,
      ),
    );

    // Navegar nuevamente a la pantalla principal
    // utilizando go_router.
    context.go('/home');
  }

  /// -----------------------------------------------------------
  /// MÉTODO build()
  /// -----------------------------------------------------------
  ///
  /// Construye toda la interfaz visual de la pantalla.
  @override
  Widget build(BuildContext context) {

    // Si el estudiante no existe se muestra un mensaje
    // indicando que no se encontró.
    if (_originalStudent == null) {
      return Scaffold(
        appBar: AppBar(
          title: const Text('Editar Estudiante',
              style: TextStyle(color: Colors.white)),
          backgroundColor: const Color(0xFF1A3A5C),
          iconTheme: const IconThemeData(color: Colors.white),
        ),
        body: const Center(child: Text('Estudiante no encontrado.')),
      );
    }

    /// ---------------------------------------------------------
    /// INTERFAZ PRINCIPAL
    /// ---------------------------------------------------------
    return Scaffold(
      backgroundColor: const Color(0xFFF5F7FA),

      appBar: AppBar(
        title: const Text(
          'Editar Estudiante',
          style: TextStyle(fontWeight: FontWeight.bold, color: Colors.white),
        ),
        backgroundColor: const Color(0xFF1A3A5C),
        iconTheme: const IconThemeData(color: Colors.white),
      ),

      body: SafeArea(
        child: SingleChildScrollView(
          padding: const EdgeInsets.all(24),

          /// ---------------------------------------------------
          /// FORMULARIO
          /// ---------------------------------------------------
          child: Form(
            key: _formKey,
            autovalidateMode: AutovalidateMode.onUserInteraction,

            child: Column(
              crossAxisAlignment: CrossAxisAlignment.stretch,
              children: [

                /// Tarjeta informativa que muestra el estudiante editado
                Container(
                  padding: const EdgeInsets.all(16),
                  decoration: BoxDecoration(
                    color: const Color(0xFF2E75B6).withOpacity(0.1),
                    borderRadius: BorderRadius.circular(12),
                    border: Border.all(color: const Color(0xFF2E75B6)),
                  ),
                  child: Row(
                    children: [
                      const Icon(Icons.info_outline, color: Color(0xFF2E75B6)),
                      const SizedBox(width: 12),
                      Expanded(
                        child: Text(
                          'Editando: ${_originalStudent!.id}',
                          style: const TextStyle(
                            color: Color(0xFF1A3A5C),
                            fontWeight: FontWeight.w600,
                          ),
                        ),
                      ),
                    ],
                  ),
                ),

                const SizedBox(height: 24),

                /// Campo: Nombre completo
                _buildField(
                  label: 'Nombre Completo',
                  icon: Icons.person,
                  controller: _nameController,
                  validator: (v) {
                    if (v == null || v.trim().length < 5) {
                      return 'El nombre debe tener al menos 5 caracteres';
                    }
                    return null;
                  },
                ),

                const SizedBox(height: 20),

                /// Campo: Código UAC
                _buildField(
                  label: 'Código UAC',
                  icon: Icons.badge,
                  controller: _idController,
                  validator: (v) {
                    if (!RegExp(r'^UAC-\d{4}$').hasMatch(v?.trim() ?? '')) {
                      return 'Formato inválido. Use UAC-XXXX (4 dígitos)';
                    }
                    return null;
                  },
                ),

                const SizedBox(height: 20),

                /// Campo: Correo institucional
                _buildField(
                  label: 'Correo Institucional',
                  icon: Icons.email,
                  controller: _emailController,
                  keyboardType: TextInputType.emailAddress,
                  validator: (v) {
                    if (!RegExp(r'^[\w\.\-]+@uandina\.edu\.pe$',
                            caseSensitive: false)
                        .hasMatch(v?.trim() ?? '')) {
                      return 'Solo se aceptan correos @uandina.edu.pe';
                    }
                    return null;
                  },
                ),

                const SizedBox(height: 20),

                /// Campo: Ciclo académico
                _buildField(
                  label: 'Ciclo',
                  icon: Icons.school,
                  controller: _cycleController,
                  keyboardType: TextInputType.number,
                  validator: (v) {
                    final n = int.tryParse(v?.trim() ?? '');
                    if (n == null || n < 1 || n > 10) {
                      return 'El ciclo debe estar entre 1 y 10';
                    }
                    return null;
                  },
                ),

                const SizedBox(height: 32),

                /// Botón que ejecuta el guardado
                SizedBox(
                  height: 52,
                  child: ElevatedButton.icon(
                    onPressed: _submitEdit,
                    style: ElevatedButton.styleFrom(
                      backgroundColor: const Color(0xFF1A3A5C),
                      foregroundColor: Colors.white,
                      shape: RoundedRectangleBorder(
                        borderRadius: BorderRadius.circular(12),
                      ),
                    ),
                    icon: const Icon(Icons.save),
                    label: const Text(
                      'Guardar Cambios',
                      style:
                          TextStyle(fontSize: 16, fontWeight: FontWeight.bold),
                    ),
                  ),
                ),
              ],
            ),
          ),
        ),
      ),
    );
  }

  /// -----------------------------------------------------------
  /// MÉTODO AUXILIAR: _buildField()
  /// -----------------------------------------------------------
  ///
  /// Función reutilizable para construir los campos del formulario.
  ///
  /// Beneficios:
  /// - Reduce repetición de código
  /// - Mejora la legibilidad
  /// - Permite reutilizar el mismo diseño para varios campos
  Widget _buildField({
    required String label,
    required IconData icon,
    required TextEditingController controller,
    TextInputType? keyboardType,
    String? Function(String?)? validator,
  }) {

    return Column(
      crossAxisAlignment: CrossAxisAlignment.start,
      children: [

        /// Etiqueta del campo
        Row(
          children: [
            Icon(icon, size: 18, color: const Color(0xFF2E75B6)),
            const SizedBox(width: 8),
            Text(
              label,
              style: const TextStyle(
                fontWeight: FontWeight.w600,
                fontSize: 14,
                color: Color(0xFF1A3A5C),
              ),
            ),
          ],
        ),

        const SizedBox(height: 8),

        /// Campo de texto editable
        TextFormField(
          controller: controller,
          keyboardType: keyboardType,
          validator: validator,

          decoration: InputDecoration(
            filled: true,
            fillColor: Colors.white,
            border: OutlineInputBorder(borderRadius: BorderRadius.circular(10)),

            enabledBorder: OutlineInputBorder(
              borderRadius: BorderRadius.circular(10),
              borderSide: const BorderSide(color: Color(0xFFCCCCCC)),
            ),

            focusedBorder: OutlineInputBorder(
              borderRadius: BorderRadius.circular(10),
              borderSide:
                  const BorderSide(color: Color(0xFF2E75B6), width: 2),
            ),

            contentPadding:
                const EdgeInsets.symmetric(horizontal: 16, vertical: 14),
          ),
        ),
      ],
    );
  }
}