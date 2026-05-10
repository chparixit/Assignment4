import 'package:flutter/material.dart';

class Employee {
  final String employeeId;
  final String fullName;
  final String gender;
  final String department;
  final String username;
  final String password;

  const Employee({
    required this.employeeId,
    required this.fullName,
    required this.gender,
    required this.department,
    required this.username,
    required this.password,
  });
}

class EmployeeView extends StatelessWidget {
  const EmployeeView({super.key});

  static const List<Employee> employees = [
    Employee(
      employeeId: 'EMP001',
      fullName: 'Ayesha Khan',
      gender: 'Female',
      department: 'HR',
      username: 'ayesha.k',
      password: 'pass1234',
    ),
    Employee(
      employeeId: 'EMP002',
      fullName: 'Bilal Ahmed',
      gender: 'Male',
      department: 'Finance',
      username: 'bilal.a',
      password: 'secure789',
    ),
    Employee(
      employeeId: 'EMP003',
      fullName: 'Samina Ali',
      gender: 'Female',
      department: 'Marketing',
      username: 'samina.a',
      password: 'market321',
    ),
    Employee(
      employeeId: 'EMP004',
      fullName: 'Omar Farooq',
      gender: 'Male',
      department: 'IT',
      username: 'omar.f',
      password: 'devpass45',
    ),
    Employee(
      employeeId: 'EMP005',
      fullName: 'Nadia Sheikh',
      gender: 'Female',
      department: 'Operations',
      username: 'nadia.s',
      password: 'ops2026',
    ),
  ];

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        title: const Text('Employee Screen'),
      ),
      body: ListView.separated(
        padding: const EdgeInsets.all(12),
        itemCount: employees.length,
        separatorBuilder: (context, index) => const SizedBox(height: 12),
        itemBuilder: (context, index) {
          final employee = employees[index];
          return Card(
            elevation: 3,
            shape: RoundedRectangleBorder(
              borderRadius: BorderRadius.circular(12),
            ),
            child: Padding(
              padding: const EdgeInsets.all(16.0),
              child: Column(
                crossAxisAlignment: CrossAxisAlignment.start,
                children: [
                  Text(
                    employee.fullName,
                    style: const TextStyle(
                      fontSize: 18,
                      fontWeight: FontWeight.bold,
                    ),
                  ),
                  const SizedBox(height: 8),
                  Text('Employee ID: ${employee.employeeId}'),
                  Text('Gender: ${employee.gender}'),
                  Text('Department: ${employee.department}'),
                  Text('Username: ${employee.username}'),
                  Text('Password: ${employee.password}'),
                ],
              ),
            ),
          );
        },
      ),
    );
  }
}
