import 'package:flutter/material.dart';
import 'package:go_router/go_router.dart';
import '../models/student.dart';
import '../services/student_api_service.dart';
import '../services/student_store.dart';

/// ======================================================
/// HomeScreen
/// ------------------------------------------------------
/// Pantalla principal del Directorio de Estudiantes.
/// 
/// Responsabilidades:
/// 1. Obtener estudiantes desde la API.
/// 2. Combinar estudiantes remotos con estudiantes locales.
/// 3. Mostrar la lista de estudiantes.
/// 4. Adaptar el diseño según el tamaño de pantalla.
/// ======================================================

class HomeScreen extends StatefulWidget {
  const HomeScreen({super.key});

  @override
  State<HomeScreen> createState() => _HomeScreenState();
}

class _HomeScreenState extends State<HomeScreen> {

  /// Future que almacenará el resultado de la petición a la API
  /// para obtener los estudiantes.
  late Future<List<Student>> _futureStudents;

  /// Servicio que se encarga de consumir la API REST.
  final StudentApiService _apiService = StudentApiService();

  /// GlobalKey que permite acceder al estado interno del Scaffold.
  /// Se declara fuera del método build para evitar que se recree
  /// cada vez que Flutter redibuja la pantalla.
  final GlobalKey<ScaffoldState> _scaffoldKey = GlobalKey<ScaffoldState>();

  /// ======================================================
  /// initState
  /// ------------------------------------------------------
  /// Se ejecuta una sola vez cuando el widget es creado.
  /// Aquí se inicia la carga de estudiantes desde la API.
  /// ======================================================
  @override
  void initState() {
    super.initState();
    _futureStudents = _apiService.fetchStudents();
  }

  /// ======================================================
  /// _refreshList
  /// ------------------------------------------------------
  /// Método que vuelve a solicitar los estudiantes a la API.
  /// Se utiliza cuando el usuario presiona el botón de actualizar.
  /// ======================================================
  void _refreshList() {
    setState(() {
      _futureStudents = _apiService.fetchStudents();
    });
  }

  @override
  Widget build(BuildContext context) {

    return Scaffold(
      key: _scaffoldKey,
      backgroundColor: const Color(0xFFF5F7FA),

      /// ======================================================
      /// APPBAR
      /// ------------------------------------------------------
      /// Barra superior de la aplicación con botón para
      /// actualizar la lista de estudiantes.
      /// ======================================================
      appBar: AppBar(
        title: const Text(
          'Directorio UAC',
          style: TextStyle(
            fontWeight: FontWeight.bold,
            color: Colors.white,
          ),
        ),
        backgroundColor: const Color(0xFF1A3A5C),
        iconTheme: const IconThemeData(color: Colors.white),
        actions: [
          IconButton(
            icon: const Icon(Icons.refresh),
            tooltip: 'Actualizar lista',
            onPressed: _refreshList,
          ),
        ],
      ),

      /// ======================================================
      /// FUTUREBUILDER
      /// ------------------------------------------------------
      /// Permite construir la interfaz dependiendo del estado
      /// de la petición asincrónica a la API.
      ///
      /// Maneja tres estados principales:
      /// 1. Cargando (waiting)
      /// 2. Error (hasError)
      /// 3. Datos recibidos (data)
      /// ======================================================
      body: FutureBuilder<List<Student>>(
        future: _futureStudents,
        builder: (context, snapshot) {

          /// ==============================
          /// ESTADO: CARGANDO
          /// ==============================
          if (snapshot.connectionState == ConnectionState.waiting) {
            return const Center(
              child: Column(
                mainAxisAlignment: MainAxisAlignment.center,
                children: [
                  CircularProgressIndicator(color: Color(0xFF2E75B6)),
                  SizedBox(height: 16),
                  Text('Cargando directorio...'),
                ],
              ),
            );
          }

          /// ==============================
          /// ESTADO: ERROR
          /// ==============================
          if (snapshot.hasError) {
            return Center(
              child: Column(
                mainAxisAlignment: MainAxisAlignment.center,
                children: [
                  const Icon(Icons.wifi_off, size: 64, color: Colors.grey),
                  const SizedBox(height: 16),
                  Text(
                    'No se pudo conectar a la API.\n${snapshot.error}',
                    textAlign: TextAlign.center,
                    style: const TextStyle(color: Colors.grey),
                  ),
                  const SizedBox(height: 16),
                  ElevatedButton.icon(
                    onPressed: _refreshList,
                    icon: const Icon(Icons.refresh),
                    label: const Text('Reintentar'),
                  ),
                ],
              ),
            );
          }

          /// ==============================
          /// ESTADO: DATOS RECIBIDOS
          /// ==============================

          /// Estudiantes obtenidos desde la API
          final apiStudents = snapshot.data ?? [];

          /// Estudiantes almacenados localmente
          final localStudents = StudentStore.instance.localStudents;

          /// Se combinan ambas listas para mostrarlas juntas
          final allStudents = [...apiStudents, ...localStudents];

          /// ======================================================
          /// LAYOUT RESPONSIVO CON LayoutBuilder
          /// ------------------------------------------------------
          /// LayoutBuilder permite conocer las restricciones de
          /// tamaño disponibles para el widget.
          ///
          /// Se utiliza para adaptar el diseño de la interfaz:
          ///
          /// - Pantallas grandes (>= 600px) → Grid de 2 columnas
          /// - Pantallas pequeñas (< 600px) → Lista vertical
          ///
          /// Esto permite que la aplicación sea responsiva y se
          /// adapte a móviles, tablets o pantallas grandes.
          /// ======================================================

          return LayoutBuilder(
            builder: (context, constraints) {
               print("Ancho actual: ${constraints.maxWidth}");

              /// Si el ancho disponible es mayor o igual a 600px
              /// se muestra un Grid con dos columnas
              if (constraints.maxWidth >= 600) {

                return GridView.builder(
                  padding: const EdgeInsets.all(16),

                  gridDelegate:
                      const SliverGridDelegateWithFixedCrossAxisCount(
                    crossAxisCount: 2,
                    crossAxisSpacing: 12,
                    mainAxisSpacing: 12,
                    childAspectRatio: 3,
                  ),

                  itemCount: allStudents.length,

                  itemBuilder: (context, index) {
                    return _StudentCard(student: allStudents[index]);
                  },
                );
              }

              /// Si el ancho es menor a 600px se utiliza
              /// una lista vertical con ListView.builder
              else {

                return ListView.builder(
                  padding: const EdgeInsets.all(16),
                  itemCount: allStudents.length,

                  itemBuilder: (context, index) {
                    return _StudentCard(student: allStudents[index]);
                  },
                );
              }
            },
          );
        },
      ),

      /// ======================================================
      /// BOTÓN FLOTANTE
      /// ------------------------------------------------------
      /// Permite navegar a la pantalla de registro
      /// de un nuevo estudiante.
      /// ======================================================
      floatingActionButton: FloatingActionButton.extended(
        onPressed: () => context.push('/add'),
        backgroundColor: const Color(0xFF2E75B6),
        icon: const Icon(Icons.person_add, color: Colors.white),
        label: const Text('Nuevo', style: TextStyle(color: Colors.white)),
      ),
    );
  }
}

/// ======================================================
/// _StudentCard
/// ------------------------------------------------------
/// Widget reutilizable que representa la tarjeta
/// visual de un estudiante dentro de la lista.
/// ======================================================

class _StudentCard extends StatelessWidget {
  const _StudentCard({required this.student});

  final Student student;

  @override
  Widget build(BuildContext context) {

    return Card(
      elevation: 2,
      shape: RoundedRectangleBorder(
        borderRadius: BorderRadius.circular(12),
      ),

      child: ListTile(

        /// Navega a la pantalla de detalle del estudiante
        onTap: () => context.push('/detail/${student.id}'),

        /// Avatar con la inicial del estudiante
        leading: CircleAvatar(
          backgroundColor: const Color(0xFF1A3A5C),
          child: Text(
            student.fullName.isNotEmpty
                ? student.fullName[0].toUpperCase()
                : '?',
            style: const TextStyle(
              color: Colors.white,
              fontWeight: FontWeight.bold,
            ),
          ),
        ),

        /// Nombre del estudiante
        title: Text(
          student.fullName,
          style: const TextStyle(fontWeight: FontWeight.bold),
        ),

        /// Información secundaria
        subtitle: Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            Text(
              student.id,
              style: const TextStyle(color: Color(0xFF2E75B6)),
            ),
            Text('Ciclo ${student.cycle}'),
          ],
        ),

        /// Icono de navegación
        trailing: const Icon(Icons.chevron_right, color: Colors.grey),

        isThreeLine: true,
      ),
    );
  }
}