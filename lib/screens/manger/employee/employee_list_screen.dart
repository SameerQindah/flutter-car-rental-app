import 'package:flutter/material.dart';
import '../../../models/employee.dart';
import 'add_employee_screen.dart';
import 'edit_employee_screen.dart';

class EmployeeListScreen extends StatefulWidget {
  const EmployeeListScreen({super.key});

  @override
  State<EmployeeListScreen> createState() => _EmployeeListScreenState();
}

class _EmployeeListScreenState extends State<EmployeeListScreen> {
  final List<Employee> _employees = [
    Employee(id: 1, name: 'Ahmad', email: 'ahmad@mail.com'),
    Employee(id: 2, name: 'Mohammad', email: 'moh@mail.com'),
  ];

  void _deleteEmployee(int id) {
    setState(() {
      _employees.removeWhere((e) => e.id == id);
    });
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(title: const Text('Employees')),
      floatingActionButton: FloatingActionButton(
        onPressed: () async {
          final newEmployee = await Navigator.push(
            context,
            MaterialPageRoute(
              builder: (_) => const AddEmployeeScreen(),
            ),
          );

          if (newEmployee != null) {
            setState(() => _employees.add(newEmployee));
          }
        },
        child: const Icon(Icons.add),
      ),
      body: ListView.builder(
        itemCount: _employees.length,
        itemBuilder: (context, index) {
          final employee = _employees[index];
          return ListTile(
            title: Text(employee.name),
            subtitle: Text(employee.email),
            trailing: Row(
              mainAxisSize: MainAxisSize.min,
              children: [
                IconButton(
                  icon: const Icon(Icons.edit),
                  onPressed: () async {
                    final updatedEmployee = await Navigator.push(
                      context,
                      MaterialPageRoute(
                        builder: (_) =>
                            EditEmployeeScreen(employee: employee),
                      ),
                    );

                    if (updatedEmployee != null) {
                      setState(() {
                        _employees[index] = updatedEmployee;
                      });
                    }
                  },
                ),
                IconButton(
                  icon: const Icon(Icons.delete, color: Colors.red),
                  onPressed: () => _deleteEmployee(employee.id),
                ),
              ],
            ),
          );
        },
      ),
    );
  }
}
