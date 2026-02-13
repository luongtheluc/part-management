import 'package:flutter/material.dart';
import 'package:myapp/features/components/domain/entities/component.dart';

class ComponentScreen extends StatefulWidget {
  const ComponentScreen({super.key});

  @override
  State<ComponentScreen> createState() => _ComponentScreenState();
}

class _ComponentScreenState extends State<ComponentScreen> {
  final List<Component> _components = [
    Component(id: '1', name: 'Chân đế máy giặt PN333'),
    Component(id: '2', name: 'Giá đỡ máy sấy'),
    Component(id: '3', name: 'Túi giặt'),
    Component(id: '4', name: 'Bóng sấy quần áo'),
  ];

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        title: const Text('Component Management'),
      ),
      body: ListView.builder(
        itemCount: _components.length,
        itemBuilder: (context, index) {
          final component = _components[index];
          return ListTile(
            title: Text(component.name),
            trailing: IconButton(
              icon: const Icon(Icons.delete),
              onPressed: () {
                // TODO: Implement delete component logic
              },
            ),
          );
        },
      ),
      floatingActionButton: FloatingActionButton(
        onPressed: () {
          // TODO: Implement add component logic
        },
        child: const Icon(Icons.add),
      ),
    );
  }
}
