import 'package:flutter/material.dart';

class ManageCarsScreen extends StatefulWidget {
  const ManageCarsScreen({super.key});

  @override
  State<ManageCarsScreen> createState() => _ManageCarsScreenState();
}

class _ManageCarsScreenState extends State<ManageCarsScreen> {
  final List<Car> _cars = [
    Car(name: 'BMW X5', type: 'SUV', price: 120, available: true),
    Car(name: 'Toyota Corolla', type: 'Sedan', price: 60, available: true),
    Car(name: 'Kia Picanto', type: 'Hatchback', price: 45, available: false),
  ];

  void _openCarDialog({Car? car, int? index}) {
    final nameController = TextEditingController(text: car?.name ?? '');
    final priceController =
        TextEditingController(text: car?.price.toString() ?? '');
    String selectedType = car?.type ?? 'SUV';
    bool available = car?.available ?? true;

    showDialog(
      context: context,
      builder: (_) => AlertDialog(
        title: Text(car == null ? 'Add Car' : 'Edit Car'),
        content: SingleChildScrollView(
          child: Column(
            children: [
              TextField(
                controller: nameController,
                decoration: const InputDecoration(labelText: 'Car Name'),
              ),
              const SizedBox(height: 12),
              DropdownButtonFormField<String>(
                initialValue : selectedType,
                items: const [
                  DropdownMenuItem(value: 'SUV', child: Text('SUV')),
                  DropdownMenuItem(value: 'Sedan', child: Text('Sedan')),
                  DropdownMenuItem(value: 'Hatchback', child: Text('Hatchback')),
                ],
                onChanged: (val) => selectedType = val!,
                decoration: const InputDecoration(labelText: 'Type'),
              ),
              const SizedBox(height: 12),
              TextField(
                controller: priceController,
                keyboardType: TextInputType.number,
                decoration: const InputDecoration(labelText: 'Price / Day'),
              ),
              const SizedBox(height: 12),
              SwitchListTile(
                value: available,
                title: const Text('Available'),
                onChanged: (val) {
                  available = val;
                },
              ),
            ],
          ),
        ),
        actions: [
          TextButton(
            onPressed: () => Navigator.pop(context),
            child: const Text('Cancel'),
          ),
          ElevatedButton(
            onPressed: () {
              final newCar = Car(
                name: nameController.text,
                type: selectedType,
                price: double.tryParse(priceController.text) ?? 0,
                available: available,
              );

              setState(() {
                if (car == null) {
                  _cars.add(newCar);
                } else {
                  _cars[index!] = newCar;
                }
              });

              Navigator.pop(context);
            },
            child: const Text('Save'),
          ),
        ],
      ),
    );
  }

  void _deleteCar(int index) {
    showDialog(
      context: context,
      builder: (_) => AlertDialog(
        title: const Text('Delete Car'),
        content: const Text('Are you sure you want to delete this car?'),
        actions: [
          TextButton(
            onPressed: () => Navigator.pop(context),
            child: const Text('Cancel'),
          ),
          ElevatedButton(
            style: ElevatedButton.styleFrom(backgroundColor: Colors.red),
            onPressed: () {
              setState(() {
                _cars.removeAt(index);
              });
              Navigator.pop(context);
            },
            child: const Text('Delete'),
          ),
        ],
      ),
    );
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        title: const Text('Manage Cars'),
      ),
      floatingActionButton: FloatingActionButton(
        onPressed: () => _openCarDialog(),
        child: const Icon(Icons.add),
      ),
      body: ListView.builder(
        padding: const EdgeInsets.all(16),
        itemCount: _cars.length,
        itemBuilder: (context, index) {
          final car = _cars[index];
          return Card(
            margin: const EdgeInsets.only(bottom: 12),
            child: ListTile(
              title: Text(car.name),
              subtitle: Text('${car.type} • \$${car.price}/day'),
              trailing: Row(
                mainAxisSize: MainAxisSize.min,
                children: [
                  Icon(
                    car.available ? Icons.check_circle : Icons.cancel,
                    color: car.available ? Colors.green : Colors.red,
                  ),
                  IconButton(
                    icon: const Icon(Icons.edit),
                    onPressed: () => _openCarDialog(car: car, index: index),
                  ),
                  IconButton(
                    icon: const Icon(Icons.delete),
                    onPressed: () => _deleteCar(index),
                  ),
                ],
              ),
            ),
          );
        },
      ),
    );
  }
}

// ================= CAR MODEL =================
class Car {
  final String name;
  final String type;
  final double price;
  final bool available;

  Car({
    required this.name,
    required this.type,
    required this.price,
    required this.available,
  });
}
