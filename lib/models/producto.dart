class Producto {
  final int idProducto;
  final String nombre;
  final String descripcion;
  final double precio;
  final int idCategoria;
  final String categoriaNombre; 

  Producto({
    required this.idProducto,
    required this.nombre,
    required this.descripcion,
    required this.precio,
    required this.idCategoria,
    this.categoriaNombre = "",
  });

  factory Producto.fromJson(Map<String, dynamic> json) {
    int parseInt(dynamic v) {
      if (v == null) return 0;
      if (v is int) return v;
      return int.tryParse(v.toString()) ?? 0;
    }

    double parseDouble(dynamic v) {
      if (v == null) return 0.0;
      if (v is double) return v;
      return double.tryParse(v.toString()) ?? 0.0;
    }

    return Producto(
      idProducto: parseInt(json['idProducto'] ?? json['idProductos']),
      nombre: json['nombre']?.toString() ?? "",
      descripcion: json['descripcion']?.toString() ?? "",
      precio: parseDouble(json['precio']),
      idCategoria: parseInt(json['idCategoria'] ?? json['idCategorias']),
      categoriaNombre: json['categoriaNombre']?.toString() ?? "",
    );
  }
  
  Map<String, dynamic> toJson() {
    return {
      'idProductos': idProducto.toString(),
      'nombre': nombre,
      'descripcion': descripcion,
      'precio': precio.toString(),
      'idCategoria': idCategoria.toString(),     
    };
  }
}
