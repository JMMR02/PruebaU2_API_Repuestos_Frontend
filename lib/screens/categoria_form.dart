import 'package:flutter/material.dart';
import '../models/categoria.dart';
import '../services/api_service.dart';

class CategoriaForm extends StatefulWidget {
  final Categoria? categoria;
  const CategoriaForm({super.key, this.categoria});

  @override
  State<CategoriaForm> createState() => _CategoriaFormState();
}

class _CategoriaFormState extends State<CategoriaForm> {
  final _formKey = GlobalKey<FormState>();
  final _nombreCtrl = TextEditingController();
  bool _saving = false;

  @override
  void initState() {
    super.initState();
    if (widget.categoria != null) {
      _nombreCtrl.text = widget.categoria!.nombre;
    }
  }

  @override
  void dispose() {
    _nombreCtrl.dispose();
    super.dispose();
  }

  Future<void> _guardar() async {
    if (!_formKey.currentState!.validate()) return;
    setState(() => _saving = true);

    final cat = Categoria(
      idCategoria: widget.categoria?.idCategoria ?? 0,
      nombre: _nombreCtrl.text.trim(),
    );

    bool ok;
    if (widget.categoria == null) {
      ok = await ApiService.addCategoria(cat);
    } else {
      ok = await ApiService.updateCategoria(cat);
    }

    setState(() => _saving = false);

    if (ok && mounted) {
      ScaffoldMessenger.of(context).showSnackBar(SnackBar(content: Text(widget.categoria == null ? "Categoría creada" : "Categoría actualizada")));
      Navigator.pop(context, true);
    } else {
      ScaffoldMessenger.of(context).showSnackBar(const SnackBar(content: Text("Error al guardar categoría")));
    }
  }

  @override
  Widget build(BuildContext context) {
    final isEdit = widget.categoria != null;
    return Scaffold(
      appBar: AppBar(title: Text(isEdit ? "Editar Categoría" : "Agregar Categoría"), backgroundColor: Colors.deepPurple),
      body: Padding(
        padding: const EdgeInsets.all(16.0),
        child: Form(
          key: _formKey,
          child: Column(
            children: [
              TextFormField(
                controller: _nombreCtrl,
                decoration: const InputDecoration(labelText: "Nombre", border: OutlineInputBorder()),
                validator: (v) => v == null || v.trim().isEmpty ? "Ingrese un nombre" : null,
              ),
              const SizedBox(height: 16),
              SizedBox(
                width: double.infinity,
                height: 48,
                child: ElevatedButton(
                  onPressed: _saving ? null : _guardar,
                  style: ElevatedButton.styleFrom(backgroundColor: const Color.fromARGB(255, 206, 177, 115)),
                  child: _saving ? const CircularProgressIndicator(color: Colors.white) : Text(isEdit ? "Actualizar" : "Guardar"),
                ),
              ),
            ],
          ),
        ),
      ),
    );
  }
}
