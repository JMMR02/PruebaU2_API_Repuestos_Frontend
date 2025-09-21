import 'package:flutter/material.dart';
import '../models/producto.dart';
import '../services/api_service.dart';
import 'producto_form.dart';

class ProductoDetalle extends StatefulWidget {
  final Producto producto;

  const ProductoDetalle({super.key, required this.producto});

  @override
  State<ProductoDetalle> createState() => _ProductoDetalleState();
}

class _ProductoDetalleState extends State<ProductoDetalle> {
  late Producto _producto;

  @override
  void initState() {
    super.initState();
    _producto = widget.producto;
    _refrescarProducto();
  }

  Future<void> _refrescarProducto() async {
    try {
      final refreshed = await ApiService.getProductos();
      final found = refreshed.firstWhere(
        (p) => p.idProducto == widget.producto.idProducto,
        orElse: () => widget.producto,
      );
      setState(() {
        _producto = found;
      });
    } catch (e) {
      debugPrint("Error al refrescar producto: $e");
    }
  }

  void _editarProducto() async {
    final result = await Navigator.push(
      context,
      MaterialPageRoute(
        builder: (context) => ProductoForm(producto: _producto),
      ),
    );
    if (result == true) {
      _refrescarProducto();
    }
  }

  void _eliminarProducto() async {
    final confirmado = await showDialog<bool>(
      context: context,
      builder: (context) => AlertDialog(
        title: const Text("Eliminar Producto"),
        content: const Text("¿Estás seguro de eliminar este producto?"),
        actions: [
          TextButton(
            child: const Text("Cancelar"),
            onPressed: () => Navigator.pop(context, false),
          ),
          ElevatedButton(
            style: ElevatedButton.styleFrom(backgroundColor: Colors.red),
            child: const Text("Eliminar"),
            onPressed: () => Navigator.pop(context, true),
          ),
        ],
      ),
    );

    if (confirmado == true) {
      await ApiService.deleteProducto(_producto.idProducto);
      Navigator.pop(context, true); // Vuelve a HomeScreen y refresca lista
    }
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        title: Text(_producto.nombre),
        backgroundColor: Colors.blueAccent,
        actions: [
          IconButton(
            icon: const Icon(Icons.edit),
            onPressed: _editarProducto,
          ),
          IconButton(
            icon: const Icon(Icons.delete),
            onPressed: _eliminarProducto,
          ),
        ],
      ),
      body: Padding(
        padding: const EdgeInsets.all(16.0),
        child: Card(
          elevation: 4,
          child: ListView(
            padding: const EdgeInsets.all(16),
            children: [
              Text(
                _producto.nombre,
                style: const TextStyle(
                    fontSize: 22,
                    fontWeight: FontWeight.bold,
                    color: Colors.black87),
              ),
              const SizedBox(height: 12),
              Text(
                "Precio: \$${_producto.precio.toStringAsFixed(2)}",
                style: const TextStyle(fontSize: 18, color: Colors.green),
              ),
              const SizedBox(height: 8),
              Text(
                "Categoría ID: ${_producto.idCategoria}",
                style: const TextStyle(fontSize: 16),
              ),
              const SizedBox(height: 8),
              Text(
                "Descripción:\n${_producto.descripcion}",
                style: const TextStyle(fontSize: 16),
              ),
            ],
          ),
        ),
      ),
    );
  }
}
