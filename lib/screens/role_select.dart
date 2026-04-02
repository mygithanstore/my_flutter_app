import 'package:flutter/material.dart';
import 'user_dashboard.dart';
import 'kitchen_dashboard.dart';
import 'admin_dashboard.dart';

class RoleSelect extends StatelessWidget {
  const RoleSelect({super.key});

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(title: const Text("Restaurant System")),

      body: Padding(
        padding: const EdgeInsets.all(20),

        child: Column(
          children: [

            ElevatedButton(
              child: const Text("User Dashboard"),
              onPressed: () {
                Navigator.push(
                  context,
                  MaterialPageRoute(builder: (_) => const UserDashboard()),
                );
              },
            ),

            ElevatedButton(
              child: const Text("Kitchen Dashboard"),
              onPressed: () {
                Navigator.push(
                  context,
                  MaterialPageRoute(builder: (_) => const KitchenDashboard()),
                );
              },
            ),

            ElevatedButton(
              child: const Text("Admin Dashboard"),
              onPressed: () {
                Navigator.push(
                  context,
                  MaterialPageRoute(builder: (_) => const AdminDashboard()),
                );
              },
            ),
          ],
        ),
      ),
    );
  }
}