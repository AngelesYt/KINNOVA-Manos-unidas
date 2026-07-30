import 'package:flutter/material.dart';

// --- COLORES OFICIALES MANTENIDOS ---
const Color colorVerde = Color(0xff0F8B8D);
const Color colorMarron = Color(0xff5C3A21);
const Color colorDorado = Color(0xffD4A017);
const Color colorCrema = Color(0xffF8F5F0);

class PerfilUsuarioScreen extends StatelessWidget {
  final String nombreUsuario;
  final String reputacion;
  final String ubicacion;

  const PerfilUsuarioScreen({
    super.key,
    required this.nombreUsuario,
    this.reputacion = "⭐ 4.9 (45 trueques exitosos)",
    this.ubicacion = "Managua, Nicaragua",
  });

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: colorCrema,
      appBar: AppBar(
        backgroundColor: colorVerde,
        elevation: 0,
        leading: IconButton(
          icon: const Icon(Icons.arrow_back_ios_new_rounded, color: colorCrema),
          onPressed: () => Navigator.pop(context),
        ),
        title: const Text(
          'Perfil de Usuaria',
          style: TextStyle(
            fontFamily: 'Arial',
            fontWeight: FontWeight.bold,
            color: colorCrema,
          ),
        ),
        centerTitle: true,
        actions: [
          // BOTÓN DE REPORTE DIRECTO EN LA BARRA SUPERIOR
          IconButton(
            icon: const Icon(Icons.report_problem_outlined, color: Colors.white),
            tooltip: 'Reportar perfil',
            onPressed: () => _mostrarDialogoReporte(context),
          ),
        ],
      ),
      body: SingleChildScrollView(
        child: Column(
          children: [
            // 1. Cabecera del Perfil (Sin fotos de personas de fondo)
            Container(
              width: double.infinity,
              decoration: const BoxDecoration(
                color: Colors.white,
                borderRadius: BorderRadius.only(
                  bottomLeft: Radius.circular(32),
                  bottomRight: Radius.circular(32),
                ),
              ),
              padding: const EdgeInsets.symmetric(vertical: 30, horizontal: 20),
              child: Column(
                children: [
                  CircleAvatar(
                    radius: 45,
                    backgroundColor:Color(0xffD4A017),
                    child: Text(
                      nombreUsuario.substring(0, 2).toUpperCase(),
                      style: const TextStyle(
                        color: colorDorado,
                        fontSize: 28,
                        fontWeight: FontWeight.bold,
                      ),
                    ),
                  ),
                  const SizedBox(height: 15),
                  Text(
                    nombreUsuario,
                    style: const TextStyle(
                      fontSize: 22,
                      fontWeight: FontWeight.bold,
                      color: colorMarron,
                      fontFamily: 'Arial',
                    ),
                  ),
                  const SizedBox(height: 6),
                  Text(
                    reputacion,
                    style: const TextStyle(
                      fontSize: 14,
                      color: Colors.black54,
                    ),
                  ),
                  const SizedBox(height: 4),
                  Row(
                    mainAxisAlignment: MainAxisAlignment.center,
                    children: [
                      const Icon(Icons.location_on_outlined, size: 16, color: colorVerde),
                      const SizedBox(width: 4),
                      Text(
                        ubicacion,
                        style: const TextStyle(fontSize: 13, color: Colors.black45),
                      ),
                    ],
                  ),
                ],
              ),
            ),

            // 2. Bloque de Acciones Principales
            Padding(
              padding: const EdgeInsets.all(20.0),
              child: Row(
                children: [
                  // Botón para iniciar el chat
                  Expanded(
                    child: ElevatedButton.icon(
                      style: ElevatedButton.styleFrom(
                        backgroundColor: colorVerde,
                        foregroundColor: colorCrema,
                        padding: const EdgeInsets.symmetric(vertical: 14),
                        shape: RoundedRectangleBorder(borderRadius: BorderRadius.circular(12)),
                        elevation: 0,
                      ),
                      icon: const Icon(Icons.chat_bubble_outline_rounded),
                      label: const Text(
                        "Enviar Mensaje",
                        style: TextStyle(fontWeight: FontWeight.bold, fontSize: 15),
                      ),
                      onPressed: () {
                        // Navegación directa a tu pantalla de Chat
                      },
                    ),
                  ),
                ],
              ),
            ),

            // 3. Sección de Alerta de Seguridad visible dentro del perfil
            Padding(
              padding: const EdgeInsets.symmetric(horizontal: 20),
              child: Card(
                color: Colors.red.shade50,
                elevation: 0,
                shape: RoundedRectangleBorder(
                  borderRadius: BorderRadius.circular(12),
                  side: BorderSide(color: Colors.red.shade100),
                ),
                child: ListTile(
                  leading: Icon(Icons.shield_outlined, color: Colors.red.shade700),
                  title: Text(
                    "¿Algo no va bien?",
                    style: TextStyle(
                      color: Colors.red.shade900,
                      fontWeight: FontWeight.bold,
                      fontSize: 14,
                    ),
                  ),
                  subtitle: const Text(
                    "Si detectas actividad sospechosa o comportamiento inadecuado, infórmanos de inmediato.",
                    style: TextStyle(fontSize: 12, color: Colors.black87),
                  ),
                  trailing: TextButton(
                    onPressed: () => _mostrarDialogoReporte(context),
                    child: Text(
                      "Reportar",
                      style: TextStyle(
                        color: Colors.red.shade700,
                        fontWeight: FontWeight.bold,
                      ),
                    ),
                  ),
                ),
              ),
            ),

            // 4. Espacio para el catálogo de productos de esta usuaria
            const Padding(
              padding: EdgeInsets.all(20.0),
              child: Align(
                alignment: Alignment.centerLeft,
                child: Text(
                  "Artículos de esta usuaria",
                  style: TextStyle(
                    fontSize: 16,
                    fontWeight: FontWeight.bold,
                    color: colorMarron,
                  ),
                ),
              ),
            ),
          ],
        ),
      ),
    );
  }

  // --- FUNCIÓN DEL DIÁLOGO DE REPORTE ---
  void _mostrarDialogoReporte(BuildContext context) {
    showDialog(
      context: context,
      builder: (context) => AlertDialog(
        title: const Text('¿Reportar a esta usuaria?'),
        content: Text(
          'Si confirmas, nuestro equipo revisará el comportamiento de "$nombreUsuario" en El Trueque para garantizar la seguridad de la comunidad.',
        ),
        actions: [
          TextButton(
            onPressed: () => Navigator.pop(context),
            child: const Text('Cancelar', style: TextStyle(color: colorMarron)),
          ),
          TextButton(
            onPressed: () {
              Navigator.pop(context);
              ScaffoldMessenger.of(context).showSnackBar(
                const SnackBar(
                  content: Text('Gracias por tu reporte. Lo revisaremos a la brevedad.'),
                  backgroundColor: Colors.black,
                ),
              );
            },
            child: const Text('Confirmar Reporte', style: TextStyle(color: Colors.red)),
          ),
        ],
      ),
    );
  }
}