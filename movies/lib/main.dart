import 'package:flutter/material.dart';

void main() => runApp(const MyApp());

class MyApp extends StatelessWidget {
  const MyApp({super.key});

  @override
  Widget build(BuildContext context) {
    return const MaterialApp(
      debugShowCheckedModeBanner: false,
      home: SearchAppBarScreen(),
    );
  }
}

class TriangInvertClipper extends CustomClipper<Path> {
  @override
  Path getClip(Size size) {
    final path = Path();
    path.moveTo(0, 0); // esquina superior izquierda
    path.lineTo(size.width, 0); // esquina superior derecha
    path.lineTo(size.width / 2, size.height); // vértice inferior (centro)
    path.close(); // cierra la figura
    return path;
  }

  @override
  bool shouldReclip(CustomClipper<Path> oldClipper) => false;
}

class ClipperTriang extends CustomClipper<Path> {
  @override
  Path getClip(Size size) {
    final path = Path();
    path.moveTo(0, 0); // esquina superior izquierda
    path.lineTo(size.width, 0); // esquina superior derecha
    path.lineTo(size.width, size.height); // esquina inferior derecha
    path.close(); // cierra el triángulo
    return path;
  }

  @override
  bool shouldReclip(CustomClipper<Path> oldClipper) => false;
}

class SearchAppBarScreen extends StatefulWidget {
  const SearchAppBarScreen({super.key});

  @override
  State<SearchAppBarScreen> createState() => _SearchAppBarScreenState();
}

class _SearchAppBarScreenState extends State<SearchAppBarScreen>
    with SingleTickerProviderStateMixin {
  bool _isSearching = false;
  final TextEditingController _searchController = TextEditingController();

  void toggleSearch() {
    setState(() {
      _isSearching = !_isSearching;
      if (!_isSearching) {
        _searchController.clear();
        FocusScope.of(context).unfocus(); // cierra teclado al esconderse
      }
    });
  }

  @override
  void dispose() {
    _searchController.dispose();
    super.dispose();
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: Colors.black,
      appBar: AppBar(
        title: const Text('Xmob'),
        foregroundColor: Colors.white,

        toolbarHeight: 70,
        backgroundColor: Colors.deepPurple,
        actions: [
          IconButton(
            icon: Icon(_isSearching ? Icons.close : Icons.search),
            onPressed: toggleSearch,
          ),
        ],
      ),

      body: Stack(
        children: [
          Column(),
          // AnimatedSize anima la altura: aparece verticalmente hacia abajo.
          AnimatedSize(
            duration: const Duration(milliseconds: 300),
            curve: Curves.easeInOut,
            child: Container(
              width: double.infinity, // ocupa todo el ancho
              height: _isSearching
                  ? 56.0
                  : 0.0, // altura desplegable (ajustable)
              color: const Color.fromARGB(
                255,
                34,
                6,
                65,
              ), // fondo para contraste
              padding: const EdgeInsets.symmetric(
                horizontal: 16.0,
                vertical: 8.0,
              ),
              // Mostrar TextField solo cuando está abierto
              child: _isSearching
                  ? TextField(
                      controller: _searchController,
                      autofocus: true,
                      style: const TextStyle(color: Colors.white),
                      decoration: InputDecoration(
                        hintText: 'Buscar...',
                        hintStyle: const TextStyle(color: Colors.white54),
                        filled: true,
                        fillColor: Colors.black26,
                        border: OutlineInputBorder(
                          borderRadius: BorderRadius.circular(10),
                          borderSide: BorderSide.none,
                        ),
                        prefixIcon: const Icon(
                          Icons.search,
                          color: Colors.white54,
                        ),
                      ),
                      onSubmitted: (value) {
                        // manejar búsqueda aquí
                        debugPrint('Buscar: $value');
                      },
                    )
                  : const SizedBox.shrink(),
            ),
          ),
          // Resto del contenido de la pantalla
          Expanded(
            child: Center(
              child: Text(
                'Welcome to the Movie Screen!',
                style: TextStyle(color: Colors.white, fontSize: 18),
              ),
            ),
          ),
          Positioned(
            bottom: 0,
            right: 0,
            child: ClipPath(
              clipper: ClipperTriang(),
              child: Container(
                width: 400,
                height: 80,
                color: Colors.deepPurple, // tu color morado
              ),
            ),
          ),
        ],
      ),
    );
  }
}
