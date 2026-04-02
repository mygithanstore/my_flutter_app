import 'package:flutter/material.dart';
import '../data/order_store.dart';

class OrderFood extends StatelessWidget {
  const OrderFood({super.key});

  @override
  Widget build(BuildContext context) {

    return Scaffold(
      appBar: AppBar(title: const Text("Order Food")),

      body: ListView(
        children: [

          ListTile(
            title: const Text("Burger"),
            trailing: ElevatedButton(
              child: const Text("Order"),
              onPressed: () {
                OrderStore.addOrder("Burger");
              },
            ),
          ),

          ListTile(
            title: const Text("Pizza"),
            trailing: ElevatedButton(
              child: const Text("Order"),
              onPressed: () {
                OrderStore.addOrder("Pizza");
              },
            ),
          ),

        ],
      ),
    );
  }
}