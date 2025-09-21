import 'package:flutter/material.dart';
import '../models/producto.dart';
import '../models/categoria.dart';
import '../services/api_service.dart';

class ProductoForm extends StatefulWidget {
  final Producto? producto;

  const ProductoForm({super.key, this.producto});

  @override
  State<ProductoForm> createState() => _ProductoFormState();
}

class _ProductoFormState extends State<ProductoForm> {
  final _formKey = GlobalKey<FormState>();
  late TextEditingController _nombreCtrl;
  late TextEditingController _descripcionCtrl;
  late TextEditingController _precioCtrl;

  List<Categoria> _categorias = [];
  Categoria? _categoriaSeleccionada;
  bool _cargando = true; // Para saber si las categorías están cargando

  @override
  void initState() {
    super.initState();
    _nombreCtrl = TextEditingController(text: widget.producto?.nombre ?? '');
    _descripcionCtrl = TextEditingController(text: widget.producto?.descripcion ?? '');
    _precioCtrl = TextEditingController(
        text: widget.producto != null ? widget.producto!.precio.toString() : '');
    _loadCategorias();
  }

  Future<void> _loadCategorias() async {
    final cats = await ApiService.getCategorias();
    setState(() {
      _categorias = cats;
      if (widget.producto != null && cats.isNotEmpty) {
        // Buscar categoría del producto; si no existe, dejar null
        _categoriaSeleccionada = cats.firstWhere(
          (c) => c.idCategoria == widget.producto!.idCategoria,
          orElse: () => cats.first,
        );
      }
      _cargando = false;
    });
  }

  void _guardar() async {
    if (_formKey.currentState!.validate()) {
      final producto = Producto(
        idProducto: widget.producto?.idProducto ?? 0,
        nombre: _nombreCtrl.text,
        descripcion: _descripcionCtrl.text,
        precio: double.tryParse(_precioCtrl.text) ?? 0,
        idCategoria: _categoriaSeleccionada?.idCategoria ?? 0,
      );

      if (widget.producto == null) {
        await ApiService.addProducto(producto);
      } else {
        await ApiService.updateProducto(producto);
      }
      if (mounted) Navigator.pop(context, true);
    }
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        title: Text(widget.producto == null ? "Nuevo Producto" : "Editar Producto"),
        backgroundColor: Colors.blueAccent,
      ),
      body: _cargando
          ? const Center(child: CircularProgressIndicator()) // Muestra loading
          : Padding(
              padding: const EdgeInsets.all(16.0),
              child: Form(
                key: _formKey,
                child: ListView(
                  children: [
                    TextFormField(
                      controller: _nombreCtrl,
                      decoration: const InputDecoration(labelText: "Nombre"),
                      validator: (v) => v == null || v.isEmpty ? "Ingrese nombre" : null,
                    ),
                    TextFormField(
                      controller: _descripcionCtrl,
                      decoration: const InputDecoration(labelText: "Descripción"),
                    ),
                    TextFormField(
                      controller: _precioCtrl,
                      decoration: const InputDecoration(labelText: "Precio"),
                      keyboardType: TextInputType.number,
                      validator: (v) => v == null || double.tryParse(v) == null
                          ? "Ingrese precio válido"
                          : null,
                    ),
                    DropdownButtonFormField<Categoria>(
                      value: _categorias.contains(_categoriaSeleccionada)
                          ? _categoriaSeleccionada
                          : null, // Solo usa un value válido
                      items: _categorias
                          .map((c) => DropdownMenuItem(value: c, child: Text(c.nombre)))
                          .toList(),
                      onChanged: (value) =>
                          setState(() => _categoriaSeleccionada = value),
                      decoration: const InputDecoration(labelText: "Categoría"),
                      validator: (v) =>
                          v == null ? "Seleccione una categoría" : null,
                    ),
                    const SizedBox(height: 20),
                    ElevatedButton(
                      onPressed: _guardar,
                      style: ElevatedButton.styleFrom(
                          backgroundColor: Colors.blueAccent),
                      child: const Text("Guardar"),
                    )
                  ],
                ),
              ),
            ),
    );
  }
}
