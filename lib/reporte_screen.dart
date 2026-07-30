import 'package:flutter/material.dart';

// --- COLORES OFICIALES ---
const Color colorVerde = Color(0xff0F8B8D);
const Color colorMarron = Color(0xff5C3A21);
const Color colorDorado = Color(0xffD4A017);
const Color colorCrema = Color(0xffF8F5F0);

class ReporteScreen extends StatefulWidget {
  final String? usuarioReportado;
  final String? productoReportado;

  const ReporteScreen({
    super.key,
    this.usuarioReportado,
    this.productoReportado,
  });

  @override
  State<ReporteScreen> createState() => _ReporteScreenState();
}

class _ReporteScreenState extends State<ReporteScreen> {
  final _formKey = GlobalKey<FormState>();
  final TextEditingController _descripcionController = TextEditingController();

  // Opción de motivo seleccionado
  String? _motivoSeleccionado;
  
  final List<String> _motivos = [
    'Fraude o intento de estafa',
    'Producto o contenido inapropiado',
    'Comportamiento irrespetuoso / Acoso',
    'Incumplimiento de acuerdo de trueque',
    'Spam o información falsa',
    'Otro motivo',
  ];

  bool _isSubmitting = false;

  void _enviarReporte() async {
    if (_formKey.currentState!.validate()) {
      setState(() {
        _isSubmitting = true;
      });

      // Simulación de envío a MySQL / API
      await Future.delayed(const Duration(seconds: 2));

      if (!mounted) return;

      setState(() {
        _isSubmitting = false;
      });

      ScaffoldMessenger.of(context).showSnackBar(
        const SnackBar(
          content: Text('Reporte recibido con éxito. Nuestro equipo revisará el caso.'),
          backgroundColor: colorVerde,
          behavior: SnackBarBehavior.floating,
        ),
      );

      // Regresar al Marketplace
      Navigator.popUntil(context, ModalRoute.withName('/market'));
    }
  }

  @override
  void dispose() {
    _descripcionController.dispose();
    super.dispose();
  }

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
          'Reportar Inconveniente',
          style: TextStyle(
            fontFamily: 'Arial',
            fontWeight: FontWeight.bold,
            color: colorCrema,
          ),
        ),
        centerTitle: true,
      ),
      body: SingleChildScrollView(
        padding: const EdgeInsets.all(24.0),
        child: Form(
          key: _formKey,
          child: Column(
            crossAxisAlignment: CrossAxisAlignment.start,
            children: [
              // Target informativo (si se reporta a alguien en específico)
              if (widget.usuarioReportado != null || widget.productoReportado != null) ...[
                Container(
                  width: double.infinity,
                  padding: const EdgeInsets.all(14),
                  decoration: BoxDecoration(
                    color: Colors.white,
                    borderRadius: BorderRadius.circular(12),
                    border: Border.all(color: Color(0xff5C3A21)),
                  ),
                  child: Row(
                    children: [
                      const Icon(Icons.info_outline_rounded, color: colorDorado),
                      const SizedBox(width: 12),
                      Expanded(
                        child: Text(
                          'Reportando a: ${widget.usuarioReportado ?? "Publicación"}'
                          '${widget.productoReportado != null ? " (${widget.productoReportado})" : ""}',
                          style: const TextStyle(
                            fontWeight: FontWeight.bold,
                            color: colorMarron,
                            fontSize: 13,
                          ),
                        ),
                      ),
                    ],
                  ),
                ),
                const SizedBox(height: 20),
              ],

              const Text(
                'Selecciona el motivo principal',
                style: TextStyle(
                  fontSize: 16,
                  fontWeight: FontWeight.bold,
                  color: colorMarron,
                ),
              ),
              const SizedBox(height: 10),

              // DESPLEGABLE CORREGIDO (Sin alertas de 'deprecated')
              DropdownButtonFormField<String>(
                initialValue: _motivoSeleccionado,
                hint: const Text('Elige una opción...'),
                decoration: InputDecoration(
                  filled: true,
                  fillColor: Colors.white,
                  contentPadding: const EdgeInsets.symmetric(horizontal: 16, vertical: 14),
                  border: OutlineInputBorder(
                    borderRadius: BorderRadius.circular(12),
                    borderSide: BorderSide.none,
                  ),
                  enabledBorder: OutlineInputBorder(
                    borderRadius: BorderRadius.circular(12),
                    borderSide: BorderSide(color: Color(0xff5C3A21)),
                  ),
                ),
                items: _motivos.map((String motivo) {
                  return DropdownMenuItem<String>(
                    value: motivo,
                    child: Text(motivo, style: const TextStyle(fontSize: 14, color: colorMarron)),
                  );
                }).toList(),
                onChanged: (String? nuevoValor) {
                  setState(() {
                    _motivoSeleccionado = nuevoValor;
                  });
                },
                validator: (val) => val == null ? 'Por favor selecciona un motivo' : null,
              ),

              const SizedBox(height: 24),

              const Text(
                'Detalle de la situación',
                style: TextStyle(
                  fontSize: 16,
                  fontWeight: FontWeight.bold,
                  color: colorMarron,
                ),
              ),
              const SizedBox(height: 6),
              const Text(
                'Escribe brevemente lo sucedido para ayudarnos a investigar mejor.',
                style: TextStyle(fontSize: 13, color: Colors.black54),
              ),
              const SizedBox(height: 10),

              // Campo de texto
              TextFormField(
                controller: _descripcionController,
                maxLines: 5,
                style: const TextStyle(color: colorMarron),
                decoration: InputDecoration(
                  hintText: 'Describe la situación aquí...',
                  hintStyle: const TextStyle(color: Colors.black38),
                  filled: true,
                  fillColor: Colors.white,
                  border: OutlineInputBorder(
                    borderRadius: BorderRadius.circular(12),
                    borderSide: BorderSide(color: Color(0xff5C3A21)),
                  ),
                  enabledBorder: OutlineInputBorder(
                    borderRadius: BorderRadius.circular(12),
                    borderSide: BorderSide(color: Color(0xff5C3A21)),
                  ),
                  focusedBorder: OutlineInputBorder(
                    borderRadius: BorderRadius.circular(12),
                    borderSide: const BorderSide(color: colorVerde, width: 1.5),
                  ),
                ),
                validator: (val) {
                  if (val == null || val.trim().length < 10) {
                    return 'Por favor escribe al menos 10 caracteres con el motivo';
                  }
                  return null;
                },
              ),

              const SizedBox(height: 32),

              // Botón de Enviar
              SizedBox(
                width: double.infinity,
                child: ElevatedButton.icon(
                  style: ElevatedButton.styleFrom(
                    backgroundColor: Colors.red.shade700,
                    foregroundColor: Colors.white,
                    padding: const EdgeInsets.symmetric(vertical: 16),
                    shape: RoundedRectangleBorder(
                      borderRadius: BorderRadius.circular(12),
                    ),
                    elevation: 0,
                  ),
                  icon: _isSubmitting
                      ? const SizedBox.shrink()
                      : const Icon(Icons.shield_outlined, size: 20),
                  label: _isSubmitting
                      ? const SizedBox(
                          height: 20,
                          width: 20,
                          child: CircularProgressIndicator(color: Colors.white, strokeWidth: 2),
                        )
                      : const Text(
                          'Enviar Reporte',
                          style: TextStyle(fontSize: 16, fontWeight: FontWeight.bold),
                        ),
                  onPressed: _isSubmitting ? null : _enviarReporte,
                ),
              ),
            ],
          ),
        ),
      ),
    );
  }
}