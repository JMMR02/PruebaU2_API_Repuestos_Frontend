import 'package:flutter/material.dart';
import '../services/api_service.dart';
import '../models/producto.dart';
import '../widgets/producto_card.dart';
import 'producto_form.dart';

class HomeScreen extends StatefulWidget {
  const HomeScreen({super.key});

  @override
  State<HomeScreen> createState() => _HomeScreenState();
}

class _HomeScreenState extends State<HomeScreen> {
  late Future<List<Producto>> productos;

  @override
  void initState() {
    super.initState();
    productos = ApiService.getProductos();
  }

  void _cargarProductos() {
    setState(() {
      productos = ApiService.getProductos();
    });
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
      title: const Text("Gestión de Repuestos",
      style: TextStyle(color: Colors.white), 
  ),
  backgroundColor: Colors.blueAccent,
  iconTheme: const IconThemeData(color: Colors.white), 
),
      body: FutureBuilder<List<Producto>>(
        future: productos,
        builder: (context, snapshot) {
          if (snapshot.connectionState == ConnectionState.waiting) {
            return const Center(child: CircularProgressIndicator());
          } else if (snapshot.hasError) {
            return const Center(child: Text("Error al cargar productos"));
          } else if (!snapshot.hasData || snapshot.data!.isEmpty) {
            return const Center(child: Text("No hay productos"));
          } else {
            return ListView(
              children: snapshot.data!
                  .map((p) => ProductoCard(producto: p))
                  .toList(),
            );
          }
        },
      ),
      floatingActionButton: FloatingActionButton.extended(
        backgroundColor: Colors.blueAccent,
        icon: const Icon(Icons.add),
        label: const Text("Registrar Repuesto"),
        onPressed: () async {
          final result = await Navigator.push(
            context,
            MaterialPageRoute(builder: (context) => const ProductoForm()),
          );
          if (result == true) {
            _cargarProductos();
          }
        },
      ),
    );
  }
}
