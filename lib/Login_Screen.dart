import 'package:flutter/material.dart';
import 'package:flutter/services.dart'; // Para limitar el teclado a números en el Código Postal

void main() {
  WidgetsFlutterBinding.ensureInitialized();
  runApp(const Manos_unidasApp());
}

class Manos_unidasApp extends StatelessWidget {
  const Manos_unidasApp({super.key});

  @override
  Widget build(BuildContext context) {
    return MaterialApp(
      debugShowCheckedModeBanner: false,
      title: 'Manos Unidas',
      theme: ThemeData(
        fontFamily: 'Arial',
        scaffoldBackgroundColor: const Color(0xffF8F5F0), // Crema Claro
        colorScheme: ColorScheme.fromSeed(
          seedColor: const Color(0xff0F8B8D), // Verde Esmeralda
          primary: const Color(0xff0F8B8D),
          secondary: const Color(0xffD4A017), // Dorado
        ),
        useMaterial3: true,
      ),
      initialRoute: '/',
      routes: {
        '/': (context) => const AuthScreen(),
        // Pantalla de destino del marketplace conectada correctamente:
        '/marketplace': (context) => const MarketplaceScreen(),
      },
    );
  }
}

class AuthScreen extends StatefulWidget {
  const AuthScreen({super.key});

  @override
  State<AuthScreen> createState() => _AuthScreenState();
}

class _AuthScreenState extends State<AuthScreen> {
  bool _isLoginMode = true;
  bool _obscurePassword = true;

  final _formKey = GlobalKey<FormState>();

  // Controladores de los campos de texto
  final TextEditingController _nameController = TextEditingController();
  final TextEditingController _codePostalController = TextEditingController();
  final TextEditingController _emailController = TextEditingController();
  final TextEditingController _passwordController = TextEditingController();
  final TextEditingController _fotoCedulacontroller = TextEditingController();

  String? _capturedPhotoName;

  @override
  void dispose() {
    _nameController.dispose();
    _codePostalController.dispose();
    _emailController.dispose();
    _passwordController.dispose();
    _fotoCedulacontroller.dispose();
    super.dispose();
  }

  // Simulación de adjuntar archivo sin librerías externas
  void _simularAdjuntarCedula() {
    setState(() {
      _capturedPhotoName = "cedula_documento_9941.pdf";
      _fotoCedulacontroller.text = _capturedPhotoName!;
    });

    ScaffoldMessenger.of(context).showSnackBar(
      const SnackBar(
        content: Text(
          'Cédula adjuntada correctamente.',
          style: TextStyle(color: Color(0xffF8F5F0)), // Texto Crema Claro
        ),
        backgroundColor: Color(0xff0F8B8D), // Verde Esmeralda
        duration: Duration(seconds: 2),
      ),
    );
  }

  void _submitForm() {
    if (_formKey.currentState!.validate()) {
      // AQUÍ SE CONECTA EL LOGIN CON EL MARKETPLACE AL VALIDARSE CORRECTAMENTE
      Navigator.pushReplacementNamed(context, '/marketplace');
    }
  }

  @override
  Widget build(BuildContext context) {
    // Definimos los colores constantes para facilitar su uso exacto
    const colorVerde = Color(0xff0F8B8D);
    const colorMarron = Color(0xff5C3A21);
    const colorDorado = Color(0xffD4A017);
    const colorCrema = Color(0xffF8F5F0);

    return Scaffold(
      body: SingleChildScrollView(
        child: Column(
          children: [
            // Cabecera de un solo color sólido (Verde Esmeralda)
            Container(
              width: double.infinity,
              height: 310,
              decoration: const BoxDecoration(
                color: colorVerde,
                borderRadius: BorderRadius.only(
                  bottomLeft: Radius.circular(45),
                  bottomRight: Radius.circular(45),
                ),
              ),
              child: Column(
                mainAxisAlignment: MainAxisAlignment.center,
                children: [
                  const SizedBox(height: 30),
                  Container(
                    padding: const EdgeInsets.all(12),
                    decoration: const BoxDecoration(
                      color: Color(0xffF8F5F0), // Crema Claro
                      shape: BoxShape.circle,
                    ),
                    child: const Icon(
                      Icons.diversity_3_rounded,
                      size: 55,
                      color: colorVerde,
                    ),
                  ),
                  const SizedBox(height: 12),
                  const Text(
                    'Manos Unidas',
                    style: TextStyle(
                      fontSize: 34,
                      fontWeight: FontWeight.bold,
                      color: colorCrema,
                      letterSpacing: 1.2,
                    ),
                  ),
                  const SizedBox(height: 8),
                  const Padding(
                    padding: EdgeInsets.symmetric(horizontal: 20),
                    child: Text(
                      'Mujeres impulsando mujeres',
                      textAlign: TextAlign.center,
                      style: TextStyle(
                        fontSize: 16,
                        fontWeight: FontWeight.w600,
                        color: colorDorado,
                        fontStyle: FontStyle.italic,
                      ),
                    ),
                  ),
                ],
              ),
            ),

            // Formulario Dinámico
            Padding(
              padding: const EdgeInsets.symmetric(horizontal: 28, vertical: 25),
              child: Form(
                key: _formKey,
                child: Column(
                  crossAxisAlignment: CrossAxisAlignment.stretch,
                  children: [
                    Text(
                      _isLoginMode ? 'Iniciar Sesión' : 'Regístrate',
                      style: const TextStyle(
                        fontSize: 28,
                        fontWeight: FontWeight.bold,
                        color: colorMarron, // Marrón Oscuro
                      ),
                      textAlign: TextAlign.center,
                    ),
                    const SizedBox(height: 8),
                    const Text(
                      'Compra, vende e intercambia productos de forma segura dentro de una comunidad digital creada para mujeres emprendedoras.',
                      style: TextStyle(
                        color: Color(0xff5C3A21),
                        fontSize: 13.5,
                      ),
                      textAlign: TextAlign.center,
                    ),
                    const SizedBox(height: 25),

                    // Campos de Registro (Solo visibles si NO es Login)
                    if (!_isLoginMode) ...[
                      TextFormField(
                        controller: _nameController,
                        keyboardType: TextInputType.name,
                        style: const TextStyle(color: colorMarron),
                        decoration: InputDecoration(
                          labelText: 'Nombre Completo / Emprendimiento',
                          labelStyle: const TextStyle(color: Color(0xff5C3A21)),
                          prefixIcon: const Icon(
                            Icons.person_outline_rounded,
                            color: colorVerde,
                          ),
                          filled: true,
                          fillColor: Colors.white,
                          enabledBorder: OutlineInputBorder(
                            borderRadius: BorderRadius.circular(16),
                            borderSide: const BorderSide(
                              color: Color(0xff5C3A21),
                            ),
                          ),
                          focusedBorder: OutlineInputBorder(
                            borderRadius: BorderRadius.circular(16),
                            borderSide: const BorderSide(
                              color: colorVerde,
                              width: 2,
                            ),
                          ),
                        ),
                        validator: (value) =>
                            (value == null || value.trim().isEmpty)
                            ? 'Ingresa tu nombre'
                            : null,
                      ),
                      const SizedBox(height: 15),

                      // Código Postal Numérico
                      TextFormField(
                        controller: _codePostalController,
                        keyboardType: TextInputType.number,
                        inputFormatters: [
                          FilteringTextInputFormatter.digitsOnly,
                        ],
                        style: const TextStyle(color: colorMarron),
                        decoration: InputDecoration(
                          labelText: 'Código Postal',
                          labelStyle: const TextStyle(color: Color(0xff5C3A21)),
                          prefixIcon: const Icon(
                            Icons.map_outlined,
                            color: colorVerde,
                          ),
                          filled: true,
                          fillColor: Colors.white,
                          enabledBorder: OutlineInputBorder(
                            borderRadius: BorderRadius.circular(16),
                            borderSide: const BorderSide(
                              color: Color(0xff5C3A21),
                            ),
                          ),
                          focusedBorder: OutlineInputBorder(
                            borderRadius: BorderRadius.circular(16),
                            borderSide: const BorderSide(
                              color: colorVerde,
                              width: 2,
                            ),
                          ),
                        ),
                        validator: (value) =>
                            (value == null || value.trim().isEmpty)
                            ? 'Ingresa tu código postal'
                            : null,
                      ),
                      const SizedBox(height: 15),

                      // Campo de Cédula
                      TextFormField(
                        controller: _fotoCedulacontroller,
                        readOnly: true,
                        onTap: _simularAdjuntarCedula,
                        style: const TextStyle(color: colorMarron),
                        decoration: InputDecoration(
                          labelText: 'Documento de Identidad / Cédula',
                          labelStyle: const TextStyle(color: Color(0xff5C3A21)),
                          prefixIcon: const Icon(
                            Icons.badge_outlined,
                            color: colorVerde,
                          ),
                          suffixIcon: Icon(
                            _capturedPhotoName != null
                                ? Icons.check_circle_rounded
                                : Icons.attach_file_rounded,
                            color: colorVerde,
                          ),
                          filled: true,
                          fillColor: Colors.white,
                          enabledBorder: OutlineInputBorder(
                            borderRadius: BorderRadius.circular(16),
                            borderSide: const BorderSide(
                              color: Color(0xff5C3A21),
                            ),
                          ),
                          focusedBorder: OutlineInputBorder(
                            borderRadius: BorderRadius.circular(16),
                            borderSide: const BorderSide(
                              color: colorVerde,
                              width: 2,
                            ),
                          ),
                        ),
                        validator: (value) => (value == null || value.isEmpty)
                            ? 'Por favor, adjunta tu cédula'
                            : null,
                      ),
                      const SizedBox(height: 15),
                    ],

                    // Correo Electrónico
                    TextFormField(
                      controller: _emailController,
                      keyboardType: TextInputType.emailAddress,
                      style: const TextStyle(color: colorMarron),
                      decoration: InputDecoration(
                        labelText: 'Correo Electrónico',
                        labelStyle: const TextStyle(color: Color(0xff5C3A21)),
                        prefixIcon: const Icon(
                          Icons.email_outlined,
                          color: colorVerde,
                        ),
                        filled: true,
                        fillColor: Colors.white,
                        enabledBorder: OutlineInputBorder(
                          borderRadius: BorderRadius.circular(16),
                          borderSide: const BorderSide(
                            color: Color(0xff5C3A21),
                          ),
                        ),
                        focusedBorder: OutlineInputBorder(
                          borderRadius: BorderRadius.circular(16),
                          borderSide: const BorderSide(
                            color: colorVerde,
                            width: 2,
                          ),
                        ),
                      ),
                      validator: (value) {
                        if (value == null || value.isEmpty) {
                          return 'Ingresa tu correo';
                        }
                        if (!RegExp(
                          r'^[\w-\.]+\@([\w-]+\.)+[\w-]{2,4}$',
                        ).hasMatch(value)) {
                          return 'Correo no válido';
                        }
                        return null;
                      },
                    ),
                    const SizedBox(height: 15),

                    // Contraseña
                    TextFormField(
                      controller: _passwordController,
                      obscureText: _obscurePassword,
                      style: const TextStyle(color: colorMarron),
                      decoration: InputDecoration(
                        labelText: 'Contraseña',
                        labelStyle: const TextStyle(color: Color(0xff5C3A21)),
                        prefixIcon: const Icon(
                          Icons.lock_outline_rounded,
                          color: colorVerde,
                        ),
                        suffixIcon: IconButton(
                          icon: Icon(
                            _obscurePassword
                                ? Icons.visibility_off_outlined
                                : Icons.visibility_outlined,
                            color: colorVerde,
                          ),
                          onPressed: () => setState(
                            () => _obscurePassword = !_obscurePassword,
                          ),
                        ),
                        filled: true,
                        fillColor: Colors.white,
                        enabledBorder: OutlineInputBorder(
                          borderRadius: BorderRadius.circular(16),
                          borderSide: const BorderSide(
                            color: Color(0xff5C3A21),
                          ),
                        ),
                        focusedBorder: OutlineInputBorder(
                          borderRadius: BorderRadius.circular(16),
                          borderSide: const BorderSide(
                            color: colorVerde,
                            width: 2,
                          ),
                        ),
                      ),
                      validator: (value) => (value == null || value.length < 6)
                          ? 'Mínimo 6 caracteres'
                          : null,
                    ),

                    if (_isLoginMode)
                      Align(
                        alignment: Alignment.centerRight,
                        child: TextButton(
                          onPressed: () {},
                          child: const Text(
                            '¿Olvidaste tu contraseña?',
                            style: TextStyle(
                              color: colorVerde,
                              fontWeight: FontWeight.bold,
                            ),
                          ),
                        ),
                      ),

                    const SizedBox(height: 15),

                    // BOTÓN ACCIÓN PRINCIPAL - Dorado (#D4A017)
                    ElevatedButton(
                      style: ElevatedButton.styleFrom(
                        backgroundColor: colorDorado,
                        foregroundColor: colorCrema,
                        padding: const EdgeInsets.symmetric(vertical: 16),
                        shape: RoundedRectangleBorder(
                          borderRadius: BorderRadius.circular(16),
                        ),
                        elevation: 0,
                      ),
                      onPressed: _submitForm,
                      child: Text(
                        _isLoginMode ? 'Iniciar Sesión' : 'Registrarme ahora',
                        style: const TextStyle(
                          fontSize: 18,
                          fontWeight: FontWeight.bold,
                        ),
                      ),
                    ),
                    const SizedBox(height: 25),

                    // Separador
                    Row(
                      children: [
                        const Expanded(
                          child: Divider(
                            color: Color(0xff5C3A21),
                            thickness: 1,
                          ),
                        ),
                        Padding(
                          padding: const EdgeInsets.symmetric(horizontal: 12),
                          child: Text(
                            _isLoginMode
                                ? '¿Eres nueva?'
                                : '¿Ya tienes una cuenta?',
                            style: const TextStyle(
                              color: Color(0xff5C3A21),
                              fontSize: 13,
                            ),
                          ),
                        ),
                        const Expanded(
                          child: Divider(
                            color: Color(0xff5C3A21),
                            thickness: 1,
                          ),
                        ),
                      ],
                    ),
                    const SizedBox(height: 20),

                    // Botón alternador
                    OutlinedButton(
                      style: OutlinedButton.styleFrom(
                        side: const BorderSide(color: colorVerde, width: 1.5),
                        padding: const EdgeInsets.symmetric(vertical: 15),
                        shape: RoundedRectangleBorder(
                          borderRadius: BorderRadius.circular(16),
                        ),
                      ),
                      onPressed: () {
                        setState(() {
                          _isLoginMode = !_isLoginMode;
                          _formKey.currentState?.reset();
                          _capturedPhotoName = null;
                          _fotoCedulacontroller.clear();
                          _codePostalController.clear();
                        });
                      },
                      child: Text(
                        _isLoginMode
                            ? 'Registrarse en El Trueque'
                            : 'Ir a Iniciar Sesión',
                        style: const TextStyle(
                          color: colorVerde,
                          fontSize: 16,
                          fontWeight: FontWeight.bold,
                        ),
                      ),
                    ),
                  ],
                ),
              ),
            ),
          ],
        ),
      ),
    );
  }
}

// Pantalla provisional del Marketplace para que la navegación funcione sin errores
class MarketplaceScreen extends StatelessWidget {
  const MarketplaceScreen({super.key});

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        title: const Text('Marketplace - Manos Unidas'),
        backgroundColor: const Color(0xff0F8B8D),
        foregroundColor: Colors.white,
      ),
      body: const Center(
        child: Text(
          '¡Bienvenida al Marketplace de Emprendedoras!',
          style: TextStyle(
            fontSize: 18,
            fontWeight: FontWeight.bold,
            color: Color(0xff5C3A21),
          ),
          textAlign: TextAlign.center,
        ),
      ),
    );
  }
}
