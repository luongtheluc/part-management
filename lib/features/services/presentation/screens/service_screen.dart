import 'package:flutter/material.dart';
import 'package:myapp/features/services/domain/entities/service.dart';

class ServiceScreen extends StatefulWidget {
  const ServiceScreen({super.key});

  @override
  State<ServiceScreen> createState() => _ServiceScreenState();
}

class _ServiceScreenState extends State<ServiceScreen> {
  final List<Service> _services = [
    Service(id: '1', name: 'Giặt đồ'),
    Service(id: '2', name: 'Giặt mền'),
    Service(id: '3', name: 'Giặt giày'),
    Service(id: '4', name: 'Sửa chữa máy giặt'),
  ];

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        title: const Text('Service Management'),
      ),
      body: ListView.builder(
        itemCount: _services.length,
        itemBuilder: (context, index) {
          final service = _services[index];
          return ListTile(
            title: Text(service.name),
            trailing: IconButton(
              icon: const Icon(Icons.delete),
              onPressed: () {
                // TODO: Implement delete service logic
              },
            ),
          );
        },
      ),
      floatingActionButton: FloatingActionButton(
        onPressed: () {
          // TODO: Implement add service logic
        },
        child: const Icon(Icons.add),
      ),
    );
  }
}
