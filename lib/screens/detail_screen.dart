// lib/screens/detail_screen.dart
//
// Pantalla de detalle: muestra el perfil completo de un estudiante.
// Recibe el ID del estudiante via go_router pathParameters.

/*
===============================================================================
DETAIL SCREEN
===============================================================================

Este archivo define la pantalla que muestra la información completa de un
estudiante dentro de la aplicación Flutter.

Su función principal es:
• Recibir el ID del estudiante desde el sistema de navegación (go_router).
• Buscar la información del estudiante en el almacenamiento local
  (StudentStore).
• Mostrar todos los datos del estudiante en una interfaz clara y organizada.

Componentes principales del archivo:

1. DetailScreen
   Pantalla principal que recibe el ID del estudiante y obtiene sus datos.

2. _StudentProfile
   Widget que construye la interfaz visual con la información del estudiante.

3. _InfoCard
   Widget reutilizable para mostrar cada dato del estudiante en formato de
   tarjeta.

Este diseño permite mantener el código modular, limpio y fácil de mantener.
===============================================================================
*/

import 'package:flutter/material.dart';
import 'package:go_router/go_router.dart';
import '../models/student.dart';
import '../services/student_store.dart';

/*
===============================================================================
CLASE DETAILSCREEN
===============================================================================

Esta clase representa la pantalla principal del detalle del estudiante.

Características:
• Es un StatelessWidget porque no necesita manejar estado interno.
• Recibe el ID del estudiante desde la navegación.
• Busca al estudiante en StudentStore.
• Muestra el perfil completo si existe.
• Si el estudiante no existe, muestra un mensaje de error.
===============================================================================
*/

class DetailScreen extends StatelessWidget {
  const DetailScreen({super.key, required this.studentId});

  /*
  ---------------------------------------------------------------------------
  ID DEL ESTUDIANTE
  ---------------------------------------------------------------------------

  Este valor llega desde el sistema de navegación (go_router) mediante
  los pathParameters definidos en las rutas de la aplicación.

  Ejemplo de ruta:
  /detail/UAC-0001
  */
  final String studentId;

  @override
  Widget build(BuildContext context) {

    /*
    -------------------------------------------------------------------------
    BÚSQUEDA DEL ESTUDIANTE
    -------------------------------------------------------------------------

    Se utiliza el método findById() del StudentStore para localizar
    al estudiante dentro del almacenamiento de la aplicación.
    */
    final student = StudentStore.instance.findById(studentId);

    return Scaffold(
      backgroundColor: const Color(0xFFF5F7FA),

      /*
      -----------------------------------------------------------------------
      APPBAR
      -----------------------------------------------------------------------

      Barra superior de la pantalla que muestra el título y un botón de
      edición si el estudiante existe.
      */
      appBar: AppBar(
        title: const Text(
          'Perfil del Estudiante',
          style: TextStyle(fontWeight: FontWeight.bold, color: Colors.white),
        ),
        backgroundColor: const Color(0xFF1A3A5C),
        iconTheme: const IconThemeData(color: Colors.white),

        /*
        ---------------------------------------------------------------------
        ACCIONES DE LA APPBAR
        ---------------------------------------------------------------------

        Si el estudiante existe, se muestra un botón de edición que
        permite navegar a la pantalla EditScreen.
        */
        actions: [
          if (student != null)
            IconButton(
              icon: const Icon(Icons.edit),
              tooltip: 'Editar',

              /*
              Navegación hacia la pantalla de edición utilizando go_router.
              Se utiliza context.push() para permitir regresar a esta
              pantalla mediante el botón Back.
              */
              onPressed: () => context.push('/edit/$studentId'),
            ),
        ],
      ),

      /*
      -----------------------------------------------------------------------
      CUERPO DE LA PANTALLA
      -----------------------------------------------------------------------

      Si el estudiante no existe se muestra un mensaje informativo.
      Si existe se muestra su perfil completo.
      */
      body: student == null
          ? const Center(
              child: Column(
                mainAxisAlignment: MainAxisAlignment.center,
                children: [

                  // Icono que indica que el estudiante no existe
                  Icon(Icons.person_off, size: 80, color: Colors.grey),

                  SizedBox(height: 16),

                  // Mensaje informativo
                  Text(
                    'Estudiante no encontrado.',
                    style: TextStyle(color: Colors.grey, fontSize: 16),
                  ),
                ],
              ),
            )

          // Si existe el estudiante se muestra su perfil
          : _StudentProfile(student: student),
    );
  }
}

/*
===============================================================================
WIDGET STUDENT PROFILE
===============================================================================

Este widget se encarga de mostrar todos los datos del estudiante
en una interfaz visual organizada.

Elementos mostrados:
• Avatar del estudiante
• Nombre completo
• Código institucional
• Correo institucional
• Ciclo de estudios
• URL de foto (si existe)
• Botón para editar estudiante
===============================================================================
*/

class _StudentProfile extends StatelessWidget {
  const _StudentProfile({required this.student});

  /*
  Objeto Student que contiene toda la información del estudiante.
  */
  final Student student;

  @override
  Widget build(BuildContext context) {

    /*
    SingleChildScrollView permite que la pantalla pueda desplazarse
    verticalmente si el contenido es más grande que la pantalla.
    */
    return SingleChildScrollView(
      padding: const EdgeInsets.all(24),
      child: Column(
        children: [

          /*
          -------------------------------------------------------------------
          AVATAR DEL ESTUDIANTE
          -------------------------------------------------------------------

          Muestra la inicial del nombre del estudiante dentro de un
          CircleAvatar.
          */
          CircleAvatar(
            radius: 56,
            backgroundColor: const Color(0xFF1A3A5C),
            child: Text(
              student.fullName.isNotEmpty
                  ? student.fullName[0].toUpperCase()
                  : '?',
              style: const TextStyle(
                fontSize: 48,
                color: Colors.white,
                fontWeight: FontWeight.bold,
              ),
            ),
          ),

          const SizedBox(height: 16),

          /*
          Nombre completo del estudiante
          */
          Text(
            student.fullName,
            style: const TextStyle(
              fontSize: 22,
              fontWeight: FontWeight.bold,
              color: Color(0xFF1A3A5C),
            ),
            textAlign: TextAlign.center,
          ),

          const SizedBox(height: 4),

          /*
          Código institucional del estudiante
          */
          Container(
            padding: const EdgeInsets.symmetric(horizontal: 12, vertical: 4),
            decoration: BoxDecoration(
              color: const Color(0xFF2E75B6),
              borderRadius: BorderRadius.circular(20),
            ),
            child: Text(
              student.id,
              style: const TextStyle(color: Colors.white, fontSize: 14),
            ),
          ),

          const SizedBox(height: 32),

          /*
          Tarjeta que muestra el correo institucional.
          */
          _InfoCard(
            icon: Icons.email,
            label: 'Correo Institucional',
            value: student.email,
          ),

          const SizedBox(height: 12),

          /*
          Tarjeta que muestra el ciclo académico.
          */
          _InfoCard(
            icon: Icons.school,
            label: 'Ciclo de Estudios',
            value: 'Ciclo ${student.cycle}',
          ),

          /*
          Si el estudiante tiene una URL de foto se muestra otra tarjeta.
          */
          if (student.photoUrl != null) ...[
            const SizedBox(height: 12),
            _InfoCard(
              icon: Icons.image,
              label: 'Foto',
              value: student.photoUrl!,
            ),
          ],

          const SizedBox(height: 32),

          /*
          -------------------------------------------------------------------
          BOTÓN EDITAR
          -------------------------------------------------------------------

          Permite navegar a la pantalla de edición del estudiante.
          */
          SizedBox(
            width: double.infinity,
            child: ElevatedButton.icon(
              onPressed: () => context.push('/edit/${student.id}'),
              style: ElevatedButton.styleFrom(
                backgroundColor: const Color(0xFF2E75B6),
                foregroundColor: Colors.white,
                padding: const EdgeInsets.symmetric(vertical: 14),
                shape: RoundedRectangleBorder(
                  borderRadius: BorderRadius.circular(12),
                ),
              ),
              icon: const Icon(Icons.edit),
              label: const Text(
                'Editar Estudiante',
                style: TextStyle(fontSize: 16, fontWeight: FontWeight.bold),
              ),
            ),
          ),
        ],
      ),
    );
  }
}

/*
===============================================================================
WIDGET INFOCARD
===============================================================================

Widget reutilizable que muestra información del estudiante en formato
de tarjeta (Card).

Cada tarjeta incluye:
• Un icono representativo
• Una etiqueta (label)
• El valor del dato

Este diseño permite reutilizar el mismo estilo para distintos campos.
===============================================================================
*/

class _InfoCard extends StatelessWidget {
  const _InfoCard({
    required this.icon,
    required this.label,
    required this.value,
  });

  /*
  Icono que representa el tipo de información.
  */
  final IconData icon;

  /*
  Nombre del campo mostrado.
  */
  final String label;

  /*
  Valor del campo mostrado.
  */
  final String value;

  @override
  Widget build(BuildContext context) {
    return Card(
      elevation: 1,
      shape: RoundedRectangleBorder(borderRadius: BorderRadius.circular(12)),

      /*
      ListTile permite organizar icono, título y subtítulo
      de forma limpia dentro de la tarjeta.
      */
      child: ListTile(
        leading: Icon(icon, color: const Color(0xFF2E75B6)),

        title: Text(
          label,
          style: const TextStyle(fontSize: 12, color: Colors.grey),
        ),

        subtitle: Text(
          value,
          style: const TextStyle(
            fontSize: 16,
            fontWeight: FontWeight.w600,
            color: Color(0xFF1A3A5C),
          ),
        ),
      ),
    );
  }
}