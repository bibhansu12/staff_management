import 'package:flutter/material.dart';

void main() {
  runApp(const MyApp());
}

class MyApp extends StatelessWidget {
  const MyApp({super.key});

  @override
  Widget build(BuildContext context) {
    return MaterialApp(
      title: 'Staff Directory',
      theme: ThemeData(
        primarySwatch: Colors.blue,
        useMaterial3: true,
      ),
      home: const AdminStaffDirectoryPage(),
    );
  }
}

class AdminStaffDirectoryPage extends StatelessWidget {
  const AdminStaffDirectoryPage({super.key});

  @override
  Widget build(BuildContext context) {
    final staff = List.generate(12, (i) => {
      'name': 'User ${i + 1}',
      'id': i < 10 ? 'u0$i' : 'u$i',
      'pts': (50 + i * 3).toString(),
      'role': i % 3 == 0 ? 'Manager' : i % 3 == 1 ? 'Supervisor' : 'Staff',
    });

    return Scaffold(
      appBar: AppBar(
        title: const Text('Staff Directory'),
        backgroundColor: Theme.of(context).colorScheme.primaryContainer,
        foregroundColor: Theme.of(context).colorScheme.onPrimaryContainer,
      ),
      body: Column(
        children: [
          // Simple search bar
          Padding(
            padding: const EdgeInsets.all(16),
            child: TextField(
              decoration: InputDecoration(
                hintText: 'Search staff...',
                prefixIcon: const Icon(Icons.search),
                border: OutlineInputBorder(
                  borderRadius: BorderRadius.circular(8),
                ),
              ),
            ),
          ),

          // Staff count
          Padding(
            padding: const EdgeInsets.symmetric(horizontal: 16),
            child: Row(
              children: [
                Text(
                  '${staff.length} Staff Members',
                  style: const TextStyle(
                    fontSize: 16,
                    fontWeight: FontWeight.w500,
                    color: Colors.grey,
                  ),
                ),
              ],
            ),
          ),

          const SizedBox(height: 8),

          // Staff List
          Expanded(
            child: ListView.separated(
              padding: const EdgeInsets.symmetric(horizontal: 16),
              itemCount: staff.length,
              separatorBuilder: (_, __) => const SizedBox(height: 8),
              itemBuilder: (context, i) {
                final s = staff[i];
                final name = s['name'] as String;
                final id = s['id'] as String;
                final role = s['role'] as String;
                final points = s['pts'] as String;

                return Card(
                  elevation: 1,
                  child: ListTile(
                    leading: CircleAvatar(
                      backgroundColor: _getRoleColor(role).withOpacity(0.1),
                      child: Icon(
                        Icons.person,
                        color: _getRoleColor(role),
                      ),
                    ),
                    title: Text(name),
                    subtitle: Text('ID: $id • $role'),
                    trailing: Column(
                      mainAxisAlignment: MainAxisAlignment.center,
                      children: [
                        Text(
                          '$points pts',
                          style: const TextStyle(
                            fontWeight: FontWeight.w600,
                            color: Colors.blue,
                          ),
                        ),
                      ],
                    ),
                    onTap: () {
                      // Add navigation to staff details
                    },
                  ),
                );
              },
            ),
          ),
        ],
      ),
    );
  }

  Color _getRoleColor(String role) {
    switch (role) {
      case 'Manager':
        return Colors.red;
      case 'Supervisor':
        return Colors.orange;
      case 'Staff':
        return Colors.green;
      default:
        return Colors.grey;
    }
  }
}