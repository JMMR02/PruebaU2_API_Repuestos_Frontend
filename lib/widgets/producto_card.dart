import 'package:flutter/material.dart';
import '../models/producto.dart';
import '../screens/producto_detalle.dart';

class ProductoCard extends StatelessWidget {
  final Producto producto;

  const ProductoCard({super.key, required this.producto});

  @override
  Widget build(BuildContext context) {
    return Card(
      margin: const EdgeInsets.symmetric(horizontal: 12, vertical: 8),
      child: ListTile(
        leading: const Icon(Icons.build, color: Colors.blueAccent),
        title: Text(producto.nombre, style: const TextStyle(fontWeight: FontWeight.bold)),
        subtitle: Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            Text(producto.descripcion),
            Text("Precio: \$${producto.precio}", style: const TextStyle(color: Colors.red)),
            Text("Categoría: ${producto.categoriaNombre}", style: const TextStyle(fontSize: 14),),
          ],
        ),
        trailing: const Icon(Icons.arrow_forward_ios, size: 18),
        onTap: () {
          Navigator.push(
            context,
            MaterialPageRoute(
              builder: (_) => ProductoDetalle(producto: producto),
            ),
          );
        },
      ),
    );
  }
}
