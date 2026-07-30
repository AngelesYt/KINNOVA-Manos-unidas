// ignore: file_names
import 'package:flutter/material.dart';

void main() {
  runApp(const Market_place());
}

// Colores constantes y estrictos de la paleta original de El Trueque
const Color colorVerde = Color(0xff0F8B8D);
const Color colorMarron = Color(0xff5C3A21);
const Color colorDorado = Color(0xffD4A017);
const Color colorCrema = Color(0xffF8F5F0);

class Market_place extends StatelessWidget {
  const Market_place({super.key});

  @override
  Widget build(BuildContext context) {
    return MaterialApp(
      debugShowCheckedModeBanner: false,
      title: 'manos unidas',
      theme: ThemeData(
        fontFamily: 'Arial',
        scaffoldBackgroundColor: colorCrema,
        colorScheme: ColorScheme.fromSeed(
          seedColor: colorVerde,
          primary: colorVerde,
          secondary: colorDorado,
        ),
        useMaterial3: true,
      ),
      home: const MainNavigationScreen(),
    );
  }
}

// Estructura de datos para simular los productos del catálogo HTML
class Product {
  final String title;
  final String description;
  final String imageUrl;
  final String price;
  final String badge;
  final String authorName;
  final String authorLocation;
  final String authorAvatar;

  const Product({
    required this.title,
    required this.description,
    required this.imageUrl,
    required this.price,
    required this.badge,
    required this.authorName,
    required this.authorLocation,
    required this.authorAvatar,
  });
}

// Lista de productos extraídos directamente de tu HTML original
final List<Product> catalogProducts = [
  const Product(
    title: 'Canasta de verduras',
    description:
        'Producto orgánico cultivado localmente con abonos naturales. Ideal para una alimentación sana en familia.',
    imageUrl:
        'https://images.unsplash.com/photo-1542838132-92c53300491e?q=80&w=1974&auto=format&fit=crop',
    price: "Cor 350",
    badge: 'Intercambio',
    authorName: 'María Mendoza',
    authorLocation: 'Estelí, Nicaragua',
    authorAvatar:
        'https://images.unsplash.com/photo-1544005313-94ddf0286df2?q=80&w=200&auto=format&fit=crop',
  ),
  const Product(
    title: 'Ropa artesanal',
    description:
        'Elaborada por mujeres rurales utilizando técnicas de costura tradicionales y telas 100% ecológicas.',
    imageUrl:
        'https://images.unsplash.com/photo-1512436991641-6745cdb1723f?q=80&w=2070&auto=format&fit=crop',
    price: "Cor 600",
    badge: 'Venta',
    authorName: 'Juana Martínez',
    authorLocation: 'Masaya, Nicaragua',
    authorAvatar:
        'https://images.unsplash.com/photo-1508214751196-bcfd4ca60f91?q=80&w=200&auto=format&fit=crop',
  ),
  const Product(
    title: 'Frutas frescas',
    description:
        'Frutas cosechadas el mismo día de la entrega directamente desde comunidades rurales del país.',
    imageUrl:
        'https://images.unsplash.com/photo-1501004318641-b39e6451bec6?q=80&w=2070&auto=format&fit=crop',
    price: 'C 250',
    badge: 'Venta',
    authorName: 'Sonia Rodríguez',
    authorLocation: 'Matagalpa, Nicaragua',
    authorAvatar:
        'https://images.unsplash.com/photo-1573496359142-b8d87734a5a2?q=80&w=200&auto=format&fit=crop',
  ),
  const Product(
    title: 'Café artesanal',
    description:
        'Café de altura, secado al sol y tostado artesanalmente. Sabor intenso con notas dulces.',
    imageUrl:
        'https://www.visitanicaragua.com/wp-content/uploads/2022/11/Molido-de-cafe-artesanal-Finca-La-Loteria-La-Fundadora-Jinotega.jpg',
    price: 'Cor 420',
    badge: 'Intercambio',
    authorName: 'Elena Flores',
    authorLocation: 'Jinotega, Nicaragua',
    authorAvatar:
        'https://images.unsplash.com/photo-1580489944761-15a19d654956?q=80&w=200&auto=format&fit=crop',
  ),
];

// Pantalla con Barra de navegación inferior que incluye el botón central de Publicación
class MainNavigationScreen extends StatefulWidget {
  const MainNavigationScreen({super.key});

  @override
  State<MainNavigationScreen> createState() => _MainNavigationScreenState();
}

class _MainNavigationScreenState extends State<MainNavigationScreen> {
  int _currentIndex = 0;

  final List<Widget> _screens = [
    const CatalogTab(), // Pestaña de Catálogo de Productos
    const Center(
      child: Text(
        'Mensajes / Chats',
        style: TextStyle(
          color: colorMarron,
          fontSize: 18,
          fontWeight: FontWeight.bold,
        ),
      ),
    ),
    const Center(
      child: Text(
        'Mi Perfil',
        style: TextStyle(
          color: colorMarron,
          fontSize: 18,
          fontWeight: FontWeight.bold,
        ),
      ),
    ),
  ];

  // Acción para el botón de agregar publicación (en el centro)
  void _abrirDialogoPublicar() {
    showModalBottomSheet(
      context: context,
      backgroundColor: colorCrema,
      isScrollControlled: true,
      shape: const RoundedRectangleBorder(
        borderRadius: BorderRadius.vertical(top: Radius.circular(25)),
      ),
      builder: (context) {
        return Padding(
          padding: EdgeInsets.only(
            top: 20,
            left: 20,
            right: 20,
            bottom: MediaQuery.of(context).viewInsets.bottom + 20,
          ),
          child: Column(
            mainAxisSize: MainAxisSize.min,
            crossAxisAlignment: CrossAxisAlignment.stretch,
            children: [
              const Row(
                mainAxisAlignment: MainAxisAlignment.center,
                children: [
                  Icon(Icons.add_circle_outline, color: colorDorado, size: 28),
                  SizedBox(width: 8),
                  Text(
                    'Nueva Publicación',
                    style: TextStyle(
                      fontSize: 22,
                      fontWeight: FontWeight.bold,
                      color: colorMarron,
                    ),
                  ),
                ],
              ),
              const SizedBox(height: 15),
              const TextField(
                decoration: InputDecoration(
                  labelText: 'Título del Producto',
                  // CORREGIDO: "withp" corregido a "Color(0x995C3A21)" (marrón al 60%) y const aplicado
                  labelStyle: TextStyle(color: Color(0x995C3A21)),
                  focusedBorder: UnderlineInputBorder(
                    borderSide: BorderSide(color: colorVerde),
                  ),
                ),
              ),
              const SizedBox(height: 10),
              const TextField(
                decoration: InputDecoration(
                  labelText: 'Descripción',
                  // CORREGIDO: Reemplazado por color ARGB constante
                  labelStyle: TextStyle(color: Color(0x995C3A21)),
                  focusedBorder: UnderlineInputBorder(
                    borderSide: BorderSide(color: colorVerde),
                  ),
                ),
                maxLines: 2,
              ),
              const SizedBox(height: 10),
              const TextField(
                keyboardType: TextInputType.number,
                decoration: InputDecoration(
                  labelText: 'Valor sugerido (C\$)',
                  // CORREGIDO: Reemplazado por color ARGB constante
                  labelStyle: TextStyle(color: Color(0x995C3A21)),
                  focusedBorder: UnderlineInputBorder(
                    borderSide: BorderSide(color: colorVerde),
                  ),
                ),
              ),
              const SizedBox(height: 20),
              ElevatedButton(
                style: ElevatedButton.styleFrom(
                  backgroundColor: colorDorado,
                  foregroundColor: colorCrema,
                  padding: const EdgeInsets.symmetric(vertical: 14),
                ),
                onPressed: () {
                  Navigator.pop(context);
                  ScaffoldMessenger.of(context).showSnackBar(
                    const SnackBar(
                      content: Text(
                        '¡Tu publicación ha sido subida con éxito!',
                      ),
                      backgroundColor: colorVerde,
                    ),
                  );
                },
                child: const Text(
                  'Publicar en El Trueque',
                  style: TextStyle(fontWeight: FontWeight.bold, fontSize: 16),
                ),
              ),
            ],
          ),
        );
      },
    );
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      body: _screens[_currentIndex >= 2 ? _currentIndex - 1 : _currentIndex],
      bottomNavigationBar: BottomAppBar(
        color: colorMarron, // Marrón oscuro de fondo para la barra
        shape: const CircularNotchedRectangle(),
        notchMargin: 8.0,
        child: SizedBox(
          height: 60.0,
          child: Row(
            mainAxisAlignment: MainAxisAlignment.spaceAround,
            children: <Widget>[
              // Botón izquierdo: Catálogo
              IconButton(
                icon: const Icon(Icons.grid_view_rounded),
                color: _currentIndex == 0 ? colorDorado : colorCrema,
                onPressed: () {
                  setState(() {
                    _currentIndex = 0;
                  });
                },
              ),
              // Botón central: Chats
              IconButton(
                icon: const Icon(Icons.chat_bubble_outline_rounded),
                color: _currentIndex == 1 ? colorDorado : colorCrema,
                onPressed: () {
                  setState(() {
                    _currentIndex = 1;
                  });
                },
              ),
              // Espacio reservado para el botón flotante del centro
              const SizedBox(width: 40),
              // Botón derecho: Perfil
              IconButton(
                icon: const Icon(Icons.person_outline_rounded),
                color: _currentIndex == 3 ? colorDorado : colorCrema,
                onPressed: () {
                  setState(() {
                    _currentIndex = 3;
                  });
                },
              ),
            ],
          ),
        ),
      ),
      floatingActionButton: FloatingActionButton(
        onPressed: _abrirDialogoPublicar,
        backgroundColor:
            colorDorado, // Botón de agregar publicación en color Dorado
        shape: const CircleBorder(),
        child: const Icon(Icons.add, color: colorCrema, size: 30),
      ),
      floatingActionButtonLocation: FloatingActionButtonLocation.centerDocked,
    );
  }
}

// Pestaña de Catálogo / Marketplace
class CatalogTab extends StatelessWidget {
  const CatalogTab({super.key});

  @override
  Widget build(BuildContext context) {
    return Column(
      children: [
        // Cabecera del Catálogo (Verde Esmeralda)
        Container(
          width: double.infinity,
          padding: const EdgeInsets.only(
            top: 60,
            bottom: 20,
            left: 20,
            right: 20,
          ),
          decoration: const BoxDecoration(
            color: colorVerde,
            borderRadius: BorderRadius.only(
              bottomLeft: Radius.circular(25),
              bottomRight: Radius.circular(25),
            ),
          ),
          child: Column(
            crossAxisAlignment: CrossAxisAlignment.start,
            children: [
              Row(
                mainAxisAlignment: MainAxisAlignment.spaceBetween,
                children: [
                  const Text(
                    'El Trueque',
                    style: TextStyle(
                      color: colorCrema,
                      fontSize: 26,
                      fontWeight: FontWeight.bold,
                    ),
                  ),
                  Icon(
                    Icons.notifications_none_rounded,
                    // CORREGIDO: Reemplazado por color constante ARGB (Crema al 80% de opacidad)
                    color: const Color(0xCCF8F5F0),
                  ),
                ],
              ),
              const SizedBox(height: 15),
              // Barra de Búsqueda
              TextField(
                decoration: InputDecoration(
                  hintText: 'Buscar productos para trueque...',
                  // CORREGIDO: Reemplazado por color constante ARGB (Marrón al 50% de opacidad)
                  hintStyle: const TextStyle(color: Color(0x805C3A21)),
                  prefixIcon: const Icon(
                    Icons.search_rounded,
                    color: colorVerde,
                  ),
                  filled: true,
                  fillColor: colorCrema,
                  contentPadding: const EdgeInsets.symmetric(vertical: 12),
                  border: OutlineInputBorder(
                    borderRadius: BorderRadius.circular(15),
                    borderSide: BorderSide.none,
                  ),
                ),
              ),
            ],
          ),
        ),

        // Filtro de Categorías rápido (Horizontal)
        Padding(
          padding: const EdgeInsets.only(top: 15, bottom: 10),
          child: SizedBox(
            height: 40,
            child: ListView(
              scrollDirection: Axis.horizontal,
              padding: const EdgeInsets.symmetric(horizontal: 15),
              children: [
                _buildCategoryBadge('🌽 Agricultura'),
                _buildCategoryBadge('🧺 Artesanías'),
                _buildCategoryBadge('🥬 Verduras'),
                _buildCategoryBadge('🧵 Ropa'),
              ],
            ),
          ),
        ),

        // Listado de Productos en Cuadrícula
        Expanded(
          child: GridView.builder(
            padding: const EdgeInsets.all(15),
            gridDelegate: const SliverGridDelegateWithFixedCrossAxisCount(
              crossAxisCount: 2,
              crossAxisSpacing: 15,
              mainAxisSpacing: 15,
              childAspectRatio: 0.72,
            ),
            itemCount: catalogProducts.length,
            itemBuilder: (context, index) {
              final product = catalogProducts[index];
              return _buildProductCard(context, product);
            },
          ),
        ),
      ],
    );
  }

  Widget _buildCategoryBadge(String label) {
    return Container(
      margin: const EdgeInsets.only(right: 8),
      padding: const EdgeInsets.symmetric(horizontal: 14, vertical: 8),
      decoration: BoxDecoration(
        color: Colors.white,
        // CORREGIDO: Reemplazado por color constante ARGB (Marrón al 10%)
        border: Border.all(color: const Color(0x1A5C3A21)),
        borderRadius: BorderRadius.circular(20),
      ),
      child: Text(
        label,
        style: const TextStyle(
          color: colorMarron,
          fontWeight: FontWeight.bold,
          fontSize: 13,
          fontFamily: 'Arial',
        ),
      ),
    );
  }

  Widget _buildProductCard(BuildContext context, Product product) {
    return GestureDetector(
      onTap: () {
        Navigator.push(
          context,
          MaterialPageRoute(
            builder: (context) => ProductDetailScreen(product: product),
          ),
        );
      },
      child: Container(
        decoration: BoxDecoration(
          color: Colors.white,
          borderRadius: BorderRadius.circular(16),
          boxShadow: [
            BoxShadow(
              // CORREGIDO: Reemplazado por color constante ARGB (Marrón al 6%)
              color: const Color(0x0F5C3A21),
              blurRadius: 10,
              offset: const Offset(0, 4),
            ),
          ],
        ),
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.stretch,
          children: [
            Expanded(
              child: ClipRRect(
                borderRadius: const BorderRadius.vertical(
                  top: Radius.circular(16),
                ),
                child: Image.network(
                  product.imageUrl,
                  fit: BoxFit.cover,
                  width: double.infinity,
                ),
              ),
            ),
            Padding(
              padding: const EdgeInsets.all(10),
              child: Column(
                crossAxisAlignment: CrossAxisAlignment.start,
                children: [
                  Container(
                    padding: const EdgeInsets.symmetric(
                      horizontal: 8,
                      vertical: 3,
                    ),
                    decoration: BoxDecoration(
                      color: colorDorado,
                      borderRadius: BorderRadius.circular(8),
                    ),
                    child: Text(
                      product.badge,
                      style: const TextStyle(
                        color: colorCrema,
                        fontSize: 10,
                        fontWeight: FontWeight.bold,
                      ),
                    ),
                  ),
                  const SizedBox(height: 6),
                  Text(
                    product.title,
                    maxLines: 1,
                    overflow: TextOverflow.ellipsis,
                    style: const TextStyle(
                      color: colorMarron,
                      fontWeight: FontWeight.bold,
                      fontSize: 14,
                    ),
                  ),
                  const SizedBox(height: 4),
                  Text(
                    product.price,
                    style: const TextStyle(
                      color: colorVerde,
                      fontWeight: FontWeight.bold,
                      fontSize: 15,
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
}

// Pantalla detallada del Producto al seleccionarlo
class ProductDetailScreen extends StatelessWidget {
  final Product product;

  const ProductDetailScreen({super.key, required this.product});

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        title: Text(
          product.title,
          style: const TextStyle(
            color: colorMarron,
            fontWeight: FontWeight.bold,
          ),
        ),
        iconTheme: const IconThemeData(color: colorMarron),
        backgroundColor: Colors.transparent,
        elevation: 0,
      ),
      body: SingleChildScrollView(
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.stretch,
          children: [
            SizedBox(
              height: 300,
              width: double.infinity,
              child: Image.network(product.imageUrl, fit: BoxFit.cover),
            ),
            Padding(
              padding: const EdgeInsets.all(20),
              child: Column(
                crossAxisAlignment: CrossAxisAlignment.start,
                children: [
                  Row(
                    mainAxisAlignment: MainAxisAlignment.spaceBetween,
                    children: [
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
                          product.badge,
                          style: const TextStyle(
                            color: colorCrema,
                            fontWeight: FontWeight.bold,
                          ),
                        ),
                      ),
                      Text(
                        product.price,
                        style: const TextStyle(
                          color: colorVerde,
                          fontSize: 24,
                          fontWeight: FontWeight.bold,
                        ),
                      ),
                    ],
                  ),
                  const SizedBox(height: 15),
                  Text(
                    product.title,
                    style: const TextStyle(
                      color: colorMarron,
                      fontSize: 24,
                      fontWeight: FontWeight.bold,
                    ),
                  ),
                  const SizedBox(height: 10),
                  const Text(
                    'Descripción',
                    style: TextStyle(
                      color: colorMarron,
                      fontSize: 16,
                      fontWeight: FontWeight.bold,
                    ),
                  ),
                  const SizedBox(height: 6),
                  Text(
                    product.description,
                    style: const TextStyle(
                      // CORREGIDO: Reemplazado por color constante ARGB (Marrón al 80%)
                      color: Color(0xCC5C3A21),
                      fontSize: 14,
                      height: 1.4,
                    ),
                  ),
                  const SizedBox(height: 25),
                  // CORREGIDO: Reemplazado por color constante ARGB (Marrón al 10%)
                  const Divider(color: Color(0x1A5C3A21)),
                  const SizedBox(height: 15),
                  const Text(
                    'Publicado por',
                    style: TextStyle(
                      color: colorMarron,
                      fontSize: 16,
                      fontWeight: FontWeight.bold,
                    ),
                  ),
                  const SizedBox(height: 12),
                  Container(
                    padding: const EdgeInsets.all(12),
                    decoration: BoxDecoration(
                      color: Colors.white,
                      borderRadius: BorderRadius.circular(16),
                      // CORREGIDO: Reemplazado por color constante ARGB (Marrón al 8%)
                      border: Border.all(color: const Color(0x145C3A21)),
                    ),
                    child: Row(
                      children: [
                        CircleAvatar(
                          radius: 28,
                          backgroundImage: NetworkImage(product.authorAvatar),
                        ),
                        const SizedBox(width: 15),
                        Expanded(
                          child: Column(
                            crossAxisAlignment: CrossAxisAlignment.start,
                            children: [
                              Text(
                                product.authorName,
                                style: const TextStyle(
                                  color: colorMarron,
                                  fontWeight: FontWeight.bold,
                                  fontSize: 16,
                                ),
                              ),
                              const SizedBox(height: 4),
                              Row(
                                children: [
                                  const Icon(
                                    Icons.location_on_rounded,
                                    color: colorDorado,
                                    size: 14,
                                  ),
                                  const SizedBox(width: 4),
                                  Text(
                                    product.authorLocation,
                                    style: const TextStyle(
                                      // CORREGIDO: Reemplazado por color constante ARGB (Marrón al 60%)
                                      color: Color(0x995C3A21),
                                      fontSize: 12,
                                    ),
                                  ),
                                ],
                              ),
                            ],
                          ),
                        ),
                        const Row(
                          children: [
                            Icon(
                              Icons.star_rounded,
                              color: colorDorado,
                              size: 18,
                            ),
                            SizedBox(width: 2),
                            Text(
                              '4.9',
                              style: TextStyle(
                                color: colorMarron,
                                fontWeight: FontWeight.bold,
                              ),
                            ),
                          ],
                        ),
                      ],
                    ),
                  ),
                  const SizedBox(height: 30),
                  ElevatedButton.icon(
                    style: ElevatedButton.styleFrom(
                      backgroundColor: colorVerde,
                      foregroundColor: colorCrema,
                      minimumSize: const Size(double.infinity, 50),
                      shape: RoundedRectangleBorder(
                        borderRadius: BorderRadius.circular(16),
                      ),
                    ),
                    onPressed: () {
                      ScaffoldMessenger.of(context).showSnackBar(
                        const SnackBar(
                          content: Text('Abriendo chat de trueque...'),
                          backgroundColor: colorVerde,
                        ),
                      );
                    },
                    icon: const Icon(Icons.chat_bubble_rounded),
                    label: const Text(
                      'Iniciar Negociación',
                      style: TextStyle(
                        fontWeight: FontWeight.bold,
                        fontSize: 16,
                      ),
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
}
