// lib/router/app_router.dart
//
// ============================================================
// CONFIGURACIÓN DEL ROUTER DE LA APLICACIÓN
// ============================================================
// Se utiliza go_router para manejar la navegación declarativa.
// Aquí se definen las 4 rutas principales del sistema:
//
// /home        → Pantalla principal con la lista de estudiantes
// /add         → Formulario para registrar un nuevo estudiante
// /detail/:id  → Pantalla de detalle de un estudiante
// /edit/:id    → Pantalla para editar un estudiante
//
// Las rutas /detail/:id y /edit/:id utilizan parámetros
// dinámicos para identificar al estudiante seleccionado.
// ============================================================

import 'package:go_router/go_router.dart';
import '../screens/home_screen.dart';
import '../screens/add_student_screen.dart';
import '../screens/detail_screen.dart';
import '../screens/edit_screen.dart';

// ============================================================
// INSTANCIA GLOBAL DEL ROUTER
// ============================================================
// GoRouter controla toda la navegación de la aplicación.
final appRouter = GoRouter(

  // Ruta inicial cuando inicia la app
  initialLocation: '/home',

  // Activa logs útiles para depuración
  debugLogDiagnostics: true,

  routes: [

    // ========================================================
    // RUTA: HOME
    // ========================================================
    // Pantalla principal donde se muestra la lista
    // de estudiantes registrados.
    GoRoute(
      path: '/home',
      builder: (context, state) => const HomeScreen(),
    ),

    // ========================================================
    // RUTA: AGREGAR ESTUDIANTE
    // ========================================================
    // Navega al formulario para registrar un nuevo estudiante.
    GoRoute(
      path: '/add',
      builder: (context, state) => const AddStudentScreen(),
    ),

    // ========================================================
    // RUTA: DETALLE DEL ESTUDIANTE
    // ========================================================
    // Ruta dinámica que recibe un parámetro :id.
    // Ejemplo de URL:
    // /detail/UAC-0042
    //
    // El parámetro se obtiene mediante:
    // state.pathParameters['id']
    GoRoute(
      path: '/detail/:id',
      builder: (context, state) {

        // Obtener el id del estudiante desde la URL
        final studentId = state.pathParameters['id']!;

        // Enviar el id a la pantalla de detalle
        return DetailScreen(studentId: studentId);
      },
    ),

    // ========================================================
    // RUTA: EDITAR ESTUDIANTE
    // ========================================================
    // Ruta dinámica que permite editar un estudiante.
    // Recibe el id del estudiante a editar.
    GoRoute(
      path: '/edit/:id',
      builder: (context, state) {

        // Obtener el id desde la URL
        final studentId = state.pathParameters['id']!;

        // Navegar a la pantalla de edición
        return EditScreen(studentId: studentId);
      },
    ),
  ],
);