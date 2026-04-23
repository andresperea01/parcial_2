import 'package:flutter/material.dart';
import 'package:go_router/go_router.dart';
import 'package:skeletonizer/skeletonizer.dart';
import '../services/establecimientos_service.dart';
import '../models/establecimiento.dart';

class EstablecimientosListView extends StatefulWidget {
  const EstablecimientosListView({super.key});

  @override
  State<EstablecimientosListView> createState() => _EstablecimientosListViewState();
}

class _EstablecimientosListViewState extends State<EstablecimientosListView> {
  final _service = EstablecimientosService();
  List<Establecimiento> _establishments = [];
  bool _isLoading = true;

  @override
  void initState() {
    super.initState();
    _loadData();
  }

  Future<void> _loadData() async {
    try {
      final data = await _service.fetchEstablecimientos();
      if (mounted) {
        setState(() {
          _establishments = data;
          _isLoading = false;
        });
      }
    } catch (e) {
      if (mounted) {
        setState(() => _isLoading = false);
        ScaffoldMessenger.of(context).showSnackBar(
          SnackBar(content: Text('Error: $e')),
        );
      }
    }
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(title: const Text('Establecimientos')),
      body: Skeletonizer(
        enabled: _isLoading,
        child: ListView.builder(
          itemCount: _isLoading ? 5 : _establishments.length,
          itemBuilder: (context, index) {
            final establishment = _isLoading 
                ? Establecimiento(nombre: 'Loading Name', nit: '123456', direccion: 'Address', telefono: '0000', logo: null)
                : _establishments[index];

            return Card(
              margin: const EdgeInsets.symmetric(horizontal: 16, vertical: 8),
              child: ListTile(
                leading: CircleAvatar(
                  backgroundImage: establishment.logo != null
                      ? NetworkImage(establishment.logo!)
                      : null,
                  child: establishment.logo == null ? const Icon(Icons.store) : null,
                ),
                title: Text(establishment.nombre, style: const TextStyle(fontWeight: FontWeight.bold)),
                subtitle: Text('NIT: ${establishment.nit}\nTel: ${establishment.telefono}'),
                isThreeLine: true,
                onTap: () => context.pushNamed('editar_establecimiento', extra: establishment).then((_) => _loadData()),
              ),
            );
          },
        ),
      ),
      floatingActionButton: FloatingActionButton(
        onPressed: () => context.pushNamed('nuevo_establecimiento').then((_) => _loadData()),
        child: const Icon(Icons.add),
      ),
    );
  }
}
