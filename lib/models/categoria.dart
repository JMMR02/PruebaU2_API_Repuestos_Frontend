class Categoria {
  final int idCategoria;
  final String nombre;

  Categoria({
    required this.idCategoria,
    required this.nombre,
  });

  factory Categoria.fromJson(Map<String, dynamic> json) {
    int parseInt(dynamic v) {
      if (v == null) return 0;
      if (v is int) return v;
      return int.tryParse(v.toString()) ?? 0;
    }

    return Categoria(
      idCategoria: parseInt(json['idCategoria'] ?? json['idCategorias']),
      nombre: json['nombre']?.toString() ?? "",
    );
  }

  Map<String, dynamic> toJson() {
    return {
      'idCategoria': idCategoria.toString(),
      'nombre': nombre,
    };
  }
}
