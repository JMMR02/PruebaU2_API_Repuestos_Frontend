import 'package:flutter/material.dart';
import '../models/categoria.dart';
import '../services/api_service.dart';
import 'categoria_form.dart';

class CategoriaListScreen extends StatefulWidget {
  const CategoriaListScreen({super.key});

  @override
  State<CategoriaListScreen> createState() => _CategoriaListScreenState();
}

class _CategoriaListScreenState extends State<CategoriaListScreen> {
  late Future<List<Categoria>> categorias;

  @override
  void initState() {
    super.initState();
    categorias = ApiService.getCategorias();
  }

  void _refresh() {
    setState(() {
      categorias = ApiService.getCategorias();
    });
  }

  @override
  Widget build(BuildContext context) {
    const Color mainColor = Color(0xFF673AB7); // Un morado bonito

    return Scaffold(
      appBar: AppBar(
        title: const Text(
          "Categorías",
          style: TextStyle(color: Colors.white), // Texto blanco
        ),
        backgroundColor: mainColor,
        iconTheme: const IconThemeData(color: Colors.white),
      ),
      body: FutureBuilder<List<Categoria>>(
        future: categorias,
        builder: (context, snapshot) {
          if (snapshot.connectionState == ConnectionState.waiting) {
            return const Center(child: CircularProgressIndicator());
          } else if (snapshot.hasError) {
            return const Center(child: Text("Error al cargar categorías"));
          } else if (!snapshot.hasData || snapshot.data!.isEmpty) {
            return const Center(child: Text("No hay categorías"));
          } else {
            return ListView(
              padding: const EdgeInsets.all(12),
              children: snapshot.data!
                  .map(
                    (c) => Card(
                      elevation: 2,
                      margin: const EdgeInsets.symmetric(vertical: 6),
                      child: ListTile(
                        title: Text(
                          c.nombre,
                          style: const TextStyle(
                            fontWeight: FontWeight.bold,
                          ),
                        ),
                        subtitle: Text("ID: ${c.idCategoria}"),
                        trailing: Row(
                          mainAxisSize: MainAxisSize.min,
                          children: [
                            IconButton(
                              icon: const Icon(Icons.edit, color: Colors.blue),
                              onPressed: () async {
                                final result = await Navigator.push(
                                  context,
                                  MaterialPageRoute(
                                    builder: (context) =>
                                        CategoriaForm(categoria: c),
                                  ),
                                );
                                if (result == true) _refresh();
                              },
                            ),
                            IconButton(
                              icon:
                                  const Icon(Icons.delete, color: Colors.red),
                              onPressed: () async {
                                await ApiService.deleteCategoria(c.idCategoria);
                                _refresh();
                              },
                            ),
                          ],
                        ),
                      ),
                    ),
                  )
                  .toList(),
            );
          }
        },
      ),
      floatingActionButton: FloatingActionButton.extended(
        backgroundColor: mainColor, // MISMO color que el AppBar
        icon: const Icon(Icons.add, color: Colors.white),
        label: const Text(
          "Registrar Categoría",
          style: TextStyle(color: Colors.white),
        ),
        onPressed: () async {
          final result = await Navigator.push(
            context,
            MaterialPageRoute(builder: (context) => const CategoriaForm()),
          );
          if (result == true) _refresh();
        },
      ),
    );
  }
}
