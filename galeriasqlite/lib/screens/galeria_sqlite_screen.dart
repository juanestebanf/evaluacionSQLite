import 'package:flutter/material.dart';
import 'package:cached_network_image/cached_network_image.dart';
import '../db/database_ayuda.dart';
import '../models/galeria_item.dart';

class GaleriaSQLiteScreen extends StatefulWidget {
  const GaleriaSQLiteScreen({super.key});

  @override
  State<GaleriaSQLiteScreen> createState() => _GaleriaSQLiteScreenState();
}

class _GaleriaSQLiteScreenState extends State<GaleriaSQLiteScreen> {
  late Future<List<GaleriaItem>> _itemsFuture;

  final String autor = 'JF-4'; 

  @override
  void initState() {
    super.initState();
    _itemsFuture = DatabaseHelper.instance.getItemsByAutor(autor);
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        title: const Text('Galería desde SQLite'),
      ),
      body: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          Padding(
            padding: const EdgeInsets.all(12),
            child: Text(
              'Autor: $autor',
              style: const TextStyle(
                fontSize: 18,
                fontWeight: FontWeight.bold,
              ),
            ),
          ),
          Expanded(
            child: FutureBuilder<List<GaleriaItem>>(
              future: _itemsFuture,
              builder: (context, snapshot) {
                if (snapshot.connectionState == ConnectionState.waiting) {
                  return const Center(child: CircularProgressIndicator());
                }

                if (!snapshot.hasData || snapshot.data!.isEmpty) {
                  return const Center(child: Text('No hay datos'));
                }

                final items = snapshot.data!;

                return ListView.builder(
                  itemCount: items.length,
                  itemBuilder: (context, index) {
                    final item = items[index];

                    return Card(
                      margin: const EdgeInsets.symmetric(
                          horizontal: 12, vertical: 6),
                      child: ListTile(
                        leading: CachedNetworkImage(
                          imageUrl: item.imageUrl,
                          width: 60,
                          fit: BoxFit.cover,
                          placeholder: (context, url) =>
                              const CircularProgressIndicator(),
                          errorWidget: (context, url, error) =>
                              const Icon(Icons.error),
                        ),
                        title: Text(item.titulo),
                        subtitle: Text(item.autor),
                      ),
                    );
                  },
                );
              },
            ),
          ),
        ],
      ),
    );
  }
}
