import 'package:flutter/material.dart';
import '../data/order_store.dart';

class AdminDashboard extends StatelessWidget {
  const AdminDashboard({super.key});

  @override
  Widget build(BuildContext context) {

    return Scaffold(
      appBar: AppBar(title: const Text("Admin Dashboard")),

      body: ListView.builder(
        itemCount: OrderStore.orders.length,
        itemBuilder: (context, index) {

          final order = OrderStore.orders[index];

          return ListTile(
            title: Text(order.foodName),
            subtitle: Text(order.status),
          );
        },
      ),
    );
  }
}