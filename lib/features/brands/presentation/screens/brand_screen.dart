import 'package:flutter/material.dart';
import 'package:myapp/features/brands/domain/entities/brand.dart';

class BrandScreen extends StatefulWidget {
  const BrandScreen({super.key});

  @override
  State<BrandScreen> createState() => _BrandScreenState();
}

class _BrandScreenState extends State<BrandScreen> {
  final List<Brand> _brands = [
    Brand(id: '1', name: 'Electrolux'),
    Brand(id: '2', name: 'LG'),
    Brand(id: '3', name: 'Samsung'),
    Brand(id: '4', name: 'Bosch'),
  ];

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        title: const Text('Product Brands'),
      ),
      body: ListView.builder(
        itemCount: _brands.length,
        itemBuilder: (context, index) {
          final brand = _brands[index];
          return ListTile(
            title: Text(brand.name),
            trailing: IconButton(
              icon: const Icon(Icons.delete),
              onPressed: () {
                // TODO: Implement delete brand logic
              },
            ),
          );
        },
      ),
      floatingActionButton: FloatingActionButton(
        onPressed: () {
          // TODO: Implement add brand logic
        },
        child: const Icon(Icons.add),
      ),
    );
  }
}
