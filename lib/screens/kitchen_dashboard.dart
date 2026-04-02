import 'package:flutter/material.dart';
import '../data/order_store.dart';

class KitchenDashboard extends StatelessWidget {
  const KitchenDashboard({super.key});

  @override
  Widget build(BuildContext context) {

    return Scaffold(
      appBar: AppBar(title: const Text("Kitchen Dashboard")),

      body: ListView.builder(
        itemCount: OrderStore.orders.length,
        itemBuilder: (context, index) {

          final order = OrderStore.orders[index];

          return ListTile(
            title: Text(order.foodName),

            trailing: ElevatedButton(
              child: const Text("Cooking"),
              onPressed: () {
                OrderStore.updateStatus(index, "Cooking");
              },
            ),
          );
        },
      ),
    );
  }
}