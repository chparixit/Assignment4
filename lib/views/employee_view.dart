// lib/screens/employee_screen.dart

import 'package:flutter/material.dart';

class Employee {
  final String empId;
  final String fullName;
  final String gender;
  final String department;
  final String username;
  final String password;

  const Employee({
    required this.empId,
    required this.fullName,
    required this.gender,
    required this.department,
    required this.username,
    required this.password,
  });
}

const List<Employee> employees = [
  Employee(empId: 'E001', fullName: 'Alice Johnson', gender: 'Female', department: 'HR', username: 'alice.j', password: 'alice@123'),
  Employee(empId: 'E002', fullName: 'Bob Smith', gender: 'Male', department: 'IT', username: 'bob.s', password: 'bob@456'),
  Employee(empId: 'E003', fullName: 'Carol White', gender: 'Female', department: 'Finance', username: 'carol.w', password: 'carol@789'),
  Employee(empId: 'E004', fullName: 'David Brown', gender: 'Male', department: 'IT', username: 'david.b', password: 'david@321'),
  Employee(empId: 'E005', fullName: 'Eva Green', gender: 'Female', department: 'Marketing', username: 'eva.g', password: 'eva@654'),
  Employee(empId: 'E006', fullName: 'Frank Lee', gender: 'Male', department: 'HR', username: 'frank.l', password: 'frank@987'),
  Employee(empId: 'E007', fullName: 'Grace Kim', gender: 'Female', department: 'Finance', username: 'grace.k', password: 'grace@111'),
  Employee(empId: 'E008', fullName: 'Henry Park', gender: 'Male', department: 'Marketing', username: 'henry.p', password: 'henry@222'),
  Employee(empId: 'E009', fullName: 'Ivy Chen', gender: 'Female', department: 'IT', username: 'ivy.c', password: 'ivy@333'),
];

class EmployeeScreen extends StatefulWidget {
  const EmployeeScreen({super.key});

  @override
  State<EmployeeScreen> createState() => _EmployeeScreenState();
}

class _EmployeeScreenState extends State<EmployeeScreen> {
  final Map<int, bool> _passwordVisible = {};

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: const Color(0xFFF4F6FB),
      appBar: AppBar(
        backgroundColor: const Color(0xFF1565C0),
        title: const Text(
          'Employee List',
          style: TextStyle(color: Colors.white, fontWeight: FontWeight.bold),
        ),
        iconTheme: const IconThemeData(color: Colors.white),
        centerTitle: true,
      ),
      body: Column(
        children: [
          // Header summary
          Container(
            width: double.infinity,
            margin: const EdgeInsets.all(16),
            padding: const EdgeInsets.symmetric(horizontal: 20, vertical: 14),
            decoration: BoxDecoration(
              gradient: const LinearGradient(
                colors: [Color(0xFF1565C0), Color(0xFF42A5F5)],
              ),
              borderRadius: BorderRadius.circular(12),
            ),
            child: Row(
              children: [
                const Icon(Icons.people_alt, color: Colors.white, size: 28),
                const SizedBox(width: 12),
                Text(
                  'Total Employees: ${employees.length}',
                  style: const TextStyle(
                      color: Colors.white, fontSize: 16, fontWeight: FontWeight.bold),
                ),
              ],
            ),
          ),

          // List
          Expanded(
            child: ListView.builder(
              padding: const EdgeInsets.symmetric(horizontal: 16),
              itemCount: employees.length,
              itemBuilder: (context, index) {
                final emp = employees[index];
                final isVisible = _passwordVisible[index] ?? false;

                return Container(
                  margin: const EdgeInsets.only(bottom: 14),
                  decoration: BoxDecoration(
                    color: Colors.white,
                    borderRadius: BorderRadius.circular(16),
                    boxShadow: const [
                      BoxShadow(color: Colors.black12, blurRadius: 8, offset: Offset(0, 3))
                    ],
                  ),
                  child: Column(
                    children: [
                      // Card Header
                      Container(
                        padding: const EdgeInsets.symmetric(horizontal: 16, vertical: 12),
                        decoration: BoxDecoration(
                          color: const Color(0xFF1565C0).withOpacity(0.08),
                          borderRadius: const BorderRadius.vertical(top: Radius.circular(16)),
                        ),
                        child: Row(
                          children: [
                            CircleAvatar(
                              backgroundColor: const Color(0xFF1565C0),
                              radius: 22,
                              child: Text(
                                emp.fullName[0],
                                style: const TextStyle(
                                    color: Colors.white,
                                    fontWeight: FontWeight.bold,
                                    fontSize: 18),
                              ),
                            ),
                            const SizedBox(width: 12),
                            Column(
                              crossAxisAlignment: CrossAxisAlignment.start,
                              children: [
                                Text(emp.fullName,
                                    style: const TextStyle(
                                        fontWeight: FontWeight.bold, fontSize: 16)),
                                Text(emp.empId,
                                    style: const TextStyle(
                                        color: Colors.grey, fontSize: 13)),
                              ],
                            ),
                            const Spacer(),
                            _DeptBadge(emp.department),
                          ],
                        ),
                      ),

                      // Detail Rows
                      Padding(
                        padding: const EdgeInsets.all(14),
                        child: Column(
                          children: [
                            _InfoRow(Icons.badge_outlined, 'Emp ID', emp.empId),
                            _InfoRow(Icons.person_outline, 'Full Name', emp.fullName),
                            _InfoRow(
                              emp.gender == 'Male' ? Icons.male : Icons.female,
                              'Gender',
                              emp.gender,
                              iconColor: emp.gender == 'Male'
                                  ? Colors.blue
                                  : Colors.pinkAccent,
                            ),
                            _InfoRow(Icons.business_outlined, 'Department', emp.department),
                            _InfoRow(Icons.alternate_email, 'Username', emp.username),
                            // Password row with toggle
                            Padding(
                              padding: const EdgeInsets.symmetric(vertical: 5),
                              child: Row(
                                children: [
                                  Icon(Icons.lock_outline, size: 18, color: Colors.grey[600]),
                                  const SizedBox(width: 10),
                                  SizedBox(
                                    width: 90,
                                    child: Text('Password',
                                        style: TextStyle(
                                            color: Colors.grey[600], fontSize: 13)),
                                  ),
                                  Expanded(
                                    child: Text(
                                      isVisible ? emp.password : '••••••••',
                                      style: const TextStyle(
                                          fontWeight: FontWeight.w600, fontSize: 14),
                                    ),
                                  ),
                                  GestureDetector(
                                    onTap: () {
                                      setState(() {
                                        _passwordVisible[index] = !isVisible;
                                      });
                                    },
                                    child: Icon(
                                      isVisible
                                          ? Icons.visibility_off_outlined
                                          : Icons.visibility_outlined,
                                      size: 20,
                                      color: const Color(0xFF1565C0),
                                    ),
                                  ),
                                ],
                              ),
                            ),
                          ],
                        ),
                      ),
                    ],
                  ),
                );
              },
            ),
          ),
        ],
      ),
    );
  }
}

class _InfoRow extends StatelessWidget {
  final IconData icon;
  final String label;
  final String value;
  final Color? iconColor;

  const _InfoRow(this.icon, this.label, this.value, {this.iconColor});

  @override
  Widget build(BuildContext context) {
    return Padding(
      padding: const EdgeInsets.symmetric(vertical: 5),
      child: Row(
        children: [
          Icon(icon, size: 18, color: iconColor ?? Colors.grey[600]),
          const SizedBox(width: 10),
          SizedBox(
            width: 90,
            child: Text(label,
                style: TextStyle(color: Colors.grey[600], fontSize: 13)),
          ),
          Expanded(
            child: Text(value,
                style:
                    const TextStyle(fontWeight: FontWeight.w600, fontSize: 14)),
          ),
        ],
      ),
    );
  }
}

class _DeptBadge extends StatelessWidget {
  final String dept;
  const _DeptBadge(this.dept);

  Color get _color {
    switch (dept) {
      case 'HR': return Colors.orange;
      case 'IT': return Colors.blue;
      case 'Finance': return Colors.green;
      case 'Marketing': return Colors.purple;
      default: return Colors.grey;
    }
  }

  @override
  Widget build(BuildContext context) {
    return Container(
      padding: const EdgeInsets.symmetric(horizontal: 10, vertical: 4),
      decoration: BoxDecoration(
        color: _color.withOpacity(0.15),
        borderRadius: BorderRadius.circular(20),
        border: Border.all(color: _color.withOpacity(0.4)),
      ),
      child: Text(
        dept,
        style: TextStyle(color: _color, fontWeight: FontWeight.bold, fontSize: 12),
      ),
    );
  }
}