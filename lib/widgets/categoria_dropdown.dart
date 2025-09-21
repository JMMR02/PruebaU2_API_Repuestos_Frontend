import 'package:flutter/material.dart';
import '../models/categoria.dart';
import '../services/api_service.dart';

class CategoriaDropdown extends StatefulWidget {
  final Function(int) onChanged;
  final int? selectedId;

  const CategoriaDropdown({super.key, required this.onChanged, this.selectedId});

  @override
  _CategoriaDropdownState createState() => _CategoriaDropdownState();
}

class _CategoriaDropdownState extends State<CategoriaDropdown> {
  late Future<List<Categoria>> _categorias;

  @override
  void initState() {
    super.initState();
    _categorias = ApiService.getCategorias();
  }

  @override
  Widget build(BuildContext context) {
    return FutureBuilder<List<Categoria>>(
      future: _categorias,
      builder: (context, snapshot) {
        if (snapshot.connectionState == ConnectionState.waiting) {
          return const CircularProgressIndicator();
        } else if (snapshot.hasError) {
          return Text("Error: ${snapshot.error}");
        } else if (!snapshot.hasData || snapshot.data!.isEmpty) {
          return const Text("No hay categorías disponibles");
        }

        return DropdownButton<int>(
          value: widget.selectedId,
          hint: const Text("Seleccione categoría"),
          onChanged: (value) {
            if (value != null) {
              widget.onChanged(value);
            }
          },
          items: snapshot.data!
              .map(
                (categoria) => DropdownMenuItem<int>(
                  value: categoria.idCategoria,
                  child: Text(categoria.nombre),
                ),
              )
              .toList(),
        );
      },
    );
  }
}
