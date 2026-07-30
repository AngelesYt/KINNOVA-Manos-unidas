import 'package:flutter/material.dart';
// Asegúrate de importar tu pantalla de chat aquí para la navegación
// import 'package:flutter_application_1/chat_screen.dart';

// --- COLORES OFICIALES MANTENIDOS ---
const Color colorVerde = Color(0xff0F8B8D);
const Color colorMarron = Color(0xff5C3A21);
const Color colorDorado = Color(0xffD4A017);
const Color colorCrema = Color(0xffF8F5F0);

class DetalleProductoScreen extends StatelessWidget {
  // Datos que recibe la pantalla al hacer clic en un producto del Marketplace
  final String titulo;
  final String precioOTipo;
  final String descripcion;
  final String nombreVendedora;
  final String reputacionVendedora;

  const DetalleProductoScreen({
    super.key,
    required this.titulo,
    required this.precioOTipo,
    required this.descripcion,
    required this.nombreVendedora,
    this.reputacionVendedora = "⭐ 4.9 (45 trueques exitosos)",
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
          'Detalle del Artículo',
          style: TextStyle(
            fontFamily: 'Arial',
            fontWeight: FontWeight.bold,
            color: colorCrema,
          ),
        ),
        centerTitle: true,
      ),
      body: SingleChildScrollView(
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            // 1. Zona del contenedor de la Imagen (Manteniendo diseño limpio sin personas)
            Container(
              width: double.infinity,
              height: 280,
              color: Colors.white,
              child: Icon(
                Icons.image_outlined,
                size: 80,
                color: Color(0xff5C3A21),
              ),
            ),

            // 2. Información del Producto
            Padding(
              padding: const EdgeInsets.all(20.0),
              child: Column(
                crossAxisAlignment: CrossAxisAlignment.start,
                children: [
                  Row(
                    mainAxisAlignment: MainAxisAlignment.spaceBetween,
                    children: [
                      Expanded(
                        child: Text(
                          titulo,
                          style: const TextStyle(
                            fontSize: 24,
                            fontWeight: FontWeight.bold,
                            color: colorMarron,
                            fontFamily: 'Arial',
                          ),
                        ),
                      ),
                      Container(
                        padding: const EdgeInsets.symmetric(
                          horizontal: 12,
                          vertical: 6,
                        ),
                        decoration: BoxDecoration(
                          color: colorDorado,
                          borderRadius: BorderRadius.circular(12),
                        ),
                        child: Text(
                          precioOTipo,
                          style: const TextStyle(
                            color: colorCrema,
                            fontWeight: FontWeight.bold,
                            fontSize: 14,
                          ),
                        ),
                      ),
                    ],
                  ),
                  const SizedBox(height: 15),

                  const Text(
                    "Descripción del artículo",
                    style: TextStyle(
                      fontSize: 16,
                      fontWeight: FontWeight.bold,
                      color: colorMarron,
                    ),
                  ),
                  const SizedBox(height: 6),
                  Text(
                    descripcion,
                    style: const TextStyle(
                      fontSize: 15,
                      color: Colors.black,
                      height: 1.4,
                    ),
                  ),

                  const SizedBox(height: 25),
                  const Divider(color: Colors.black, height: 1),
                  const SizedBox(height: 20),

                  // 3. SECCIÓN: Perfil resumido de la Usuaria Vendedora
                  const Text(
                    "Publicado por",
                    style: TextStyle(
                      fontSize: 14,
                      color: Colors.black45,
                      fontWeight: FontWeight.w500,
                    ),
                  ),
                  const SizedBox(height: 10),

                  Container(
                    padding: const EdgeInsets.all(16),
                    decoration: BoxDecoration(
                      color: Colors.white,
                      borderRadius: BorderRadius.circular(16),
                      border: Border.all(color: Color(0xff5C3A21)),
                    ),
                    child: Column(
                      children: [
                        Row(
                          children: [
                            CircleAvatar(
                              radius: 24,
                              backgroundColor: Color(0xff5C3A21),
                              child: Text(
                                nombreVendedora.substring(0, 2).toUpperCase(),
                                style: const TextStyle(
                                  color: colorVerde,
                                  fontWeight: FontWeight.bold,
                                ),
                              ),
                            ),
                            const SizedBox(width: 14),
                            Expanded(
                              child: Column(
                                crossAxisAlignment: CrossAxisAlignment.start,
                                children: [
                                  Text(
                                    nombreVendedora,
                                    style: const TextStyle(
                                      fontSize: 16,
                                      fontWeight: FontWeight.bold,
                                      color: colorMarron,
                                    ),
                                  ),
                                  const SizedBox(height: 2),
                                  Text(
                                    reputacionVendedora,
                                    style: const TextStyle(
                                      fontSize: 12,
                                      color: Colors.black54,
                                    ),
                                  ),
                                ],
                              ),
                            ),
                          ],
                        ),
                        const SizedBox(height: 20),

                        // 4. BOTONES SOLICITADOS: Chat, Perfil y Reporte
                        Row(
                          children: [
                            // Botón de Chat (Principal/Destacado)
                            Expanded(
                              flex: 2,
                              child: ElevatedButton.icon(
                                style: ElevatedButton.styleFrom(
                                  backgroundColor: colorVerde,
                                  foregroundColor: colorCrema,
                                  padding: const EdgeInsets.symmetric(
                                    vertical: 12,
                                  ),
                                  shape: RoundedRectangleBorder(
                                    borderRadius: BorderRadius.circular(12),
                                  ),
                                  elevation: 0,
                                ),
                                icon: const Icon(
                                  Icons.chat_bubble_outline_rounded,
                                  size: 20,
                                ),
                                label: const Text(
                                  "Contactar",
                                  style: TextStyle(fontWeight: FontWeight.bold),
                                ),
                                onPressed: () {
                                  // CONEXIÓN DIRECTA AL CHAT:
                                  // Aquí rediriges a la pantalla de conversación individual pasándole el nombre
                                  /*
                                  Navigator.push(
                                    context,
                                    MaterialPageRoute(
                                      builder: (context) => ChatDetailScreen(nombreUsuario: nombreVendedora),
                                    ),
                                  );
                                  */
                                },
                              ),
                            ),
                            const SizedBox(width: 10),

                            // Botón para ir al Perfil de Usuario completo
                            Expanded(
                              flex: 2,
                              child: OutlinedButton.icon(
                                style: OutlinedButton.styleFrom(
                                  side: const BorderSide(
                                    color: colorMarron,
                                    width: 1.2,
                                  ),
                                  foregroundColor: colorMarron,
                                  padding: const EdgeInsets.symmetric(
                                    vertical: 12,
                                  ),
                                  shape: RoundedRectangleBorder(
                                    borderRadius: BorderRadius.circular(12),
                                  ),
                                ),
                                icon: const Icon(
                                  Icons.person_outline_rounded,
                                  size: 20,
                                ),
                                label: const Text("Ver Perfil"),
                                onPressed: () {
                                  // Navegar al perfil de la otra usuaria
                                },
                              ),
                            ),
                            const SizedBox(width: 10),

                            // Botón de Reportar (Formato icono/alerta compacto)
                            IconButton(
                              style: IconButton.styleFrom(
                                backgroundColor: Colors.red.shade50,
                                foregroundColor: Colors.red.shade700,
                                padding: const EdgeInsets.all(12),
                                shape: RoundedRectangleBorder(
                                  borderRadius: BorderRadius.circular(12),
                                ),
                              ),
                              icon: const Icon(
                                Icons.report_problem_outlined,
                                size: 22,
                              ),
                              tooltip: 'Reportar usuaria o artículo',
                              onPressed: () {
                                // Lógica o diálogo para enviar un reporte de seguridad
                                _mostrarDialogoReporte(context);
                              },
                            ),
                          ],
                        ),
                      ],
                    ),
                  ),
                ],
              ),
            ),
          ],
        ),
      ),
    );
  }

  // Pequeña ventana emergente de reporte para la seguridad de la comunidad
  void _mostrarDialogoReporte(BuildContext context) {
    showDialog(
      context: context,
      builder: (context) => AlertDialog(
        title: const Text('¿Reportar publicación?'),
        content: const Text(
          'Si consideras que este artículo o comportamiento infringe las normas de la comunidad de El Trueque, puedes reportarlo para revisión.',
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
                  content: Text(
                    'Reporte enviado correctamente. Revisaremos el caso.',
                  ),
                ),
              );
            },
            child: const Text(
              'Confirmar Reporte',
              style: TextStyle(color: Colors.red),
            ),
          ),
        ],
      ),
    );
  }
}
