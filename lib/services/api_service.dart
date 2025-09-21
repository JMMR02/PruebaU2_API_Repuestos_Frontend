import 'dart:convert';
import 'package:http/http.dart' as http;
import '../models/categoria.dart';
import '../models/producto.dart';

class ApiService {  
  static const String baseUrl = "http://192.168.1.71/APIAPPJAPON";

  // CATEGORÍAS 
  static Future<List<Categoria>> getCategorias() async {
    final uri = Uri.parse("$baseUrl/categorias.php");
    final res = await http.get(uri).timeout(const Duration(seconds: 10));
    if (res.statusCode == 200) {
      if (res.body.trim().isEmpty) return [];
      final decoded = json.decode(res.body);
      if (decoded is List) {
        return decoded
            .map<Categoria>((e) => Categoria.fromJson(Map<String, dynamic>.from(e)))
            .toList();
      } else if (decoded is Map) {
        return [Categoria.fromJson(Map<String, dynamic>.from(decoded))];
      } else {
        return [];
      }
    } else {
      throw Exception('Error al cargar categorías (${res.statusCode})');
    }
  }

  static Future<bool> addCategoria(Categoria categoria) async {
    final uri = Uri.parse("$baseUrl/categorias.php");
    try {
      final res = await http.post(uri, body: {'nombre': categoria.nombre}).timeout(const Duration(seconds: 10));
      print("POST CATEGORIA: ${res.statusCode} ${res.body}");
      return res.statusCode == 200;
    } catch (e) {
      print("ERROR addCategoria: $e");
      return false;
    }
  }

  // Se usa PUT con queryParameters 
  static Future<bool> updateCategoria(Categoria categoria) async {
    final params = {
      'idCategoria': categoria.idCategoria.toString(),
      'nombre': categoria.nombre,
    };
    final uri = Uri.parse("$baseUrl/categorias.php").replace(queryParameters: params);
    try {
      final res = await http.put(uri).timeout(const Duration(seconds: 10));
      print("PUT CATEGORIA: ${res.statusCode} ${res.body}");
      return res.statusCode == 200;
    } catch (e) {
      print("ERROR updateCategoria: $e");
      return false;
    }
  }

  static Future<bool> deleteCategoria(int idCategoria) async {
    final uri = Uri.parse("$baseUrl/categorias.php").replace(queryParameters: {'idCategoria': idCategoria.toString()});
    try {
      final res = await http.delete(uri).timeout(const Duration(seconds: 10));
      print("DELETE CATEGORIA: ${res.statusCode} ${res.body}");
      return res.statusCode == 200;
    } catch (e) {
      print("ERROR deleteCategoria: $e");
      return false;
    }
  }

  // PRODUCTOS 
  static Future<List<Producto>> getProductos() async {
    final uri = Uri.parse("$baseUrl/productos.php");
    final res = await http.get(uri).timeout(const Duration(seconds: 10));
    if (res.statusCode == 200) {
      if (res.body.trim().isEmpty) return [];
      final decoded = json.decode(res.body);
      if (decoded is List) {
        return decoded
            .map<Producto>((e) => Producto.fromJson(Map<String, dynamic>.from(e)))
            .toList();
      } else if (decoded is Map) {
        return [Producto.fromJson(Map<String, dynamic>.from(decoded))];
      } else {
        return [];
      }
    } else {
      throw Exception('Error al cargar productos (${res.statusCode})');
    }
  }

  static Future<bool> addProducto(Producto producto) async {
    final uri = Uri.parse("$baseUrl/productos.php");
    try {
      final res = await http.post(uri, body: {
        'nombre': producto.nombre,
        'descripcion': producto.descripcion,
        'precio': producto.precio.toString(),
        'idCategoria': producto.idCategoria.toString(),
      }).timeout(const Duration(seconds: 10));
      print("POST PRODUCTO: ${res.statusCode} ${res.body}");
      return res.statusCode == 200;
    } catch (e) {
      print("ERROR addProducto: $e");
      return false;
    }
  }

  static Future<bool> updateProducto(Producto producto) async {
    final params = {
      'idProductos': producto.idProducto.toString(), // backend usa idProductos
      'nombre': producto.nombre,
      'descripcion': producto.descripcion,
      'precio': producto.precio.toString(),
      'idCategoria': producto.idCategoria.toString(),
    };
    final uri = Uri.parse("$baseUrl/productos.php").replace(queryParameters: params);
    try {
      final res = await http.put(uri).timeout(const Duration(seconds: 10));
      print("PUT PRODUCTO: ${res.statusCode} ${res.body}");
      return res.statusCode == 200;
    } catch (e) {
      print("ERROR updateProducto: $e");
      return false;
    }
  }

  static Future<bool> deleteProducto(int idProducto) async {
    final uri = Uri.parse("$baseUrl/productos.php").replace(queryParameters: {'idProductos': idProducto.toString()});
    try {
      final res = await http.delete(uri).timeout(const Duration(seconds: 10));
      print("DELETE PRODUCTO: ${res.statusCode} ${res.body}");
      return res.statusCode == 200;
    } catch (e) {
      print("ERROR deleteProducto: $e");
      return false;
    }
  }
}
