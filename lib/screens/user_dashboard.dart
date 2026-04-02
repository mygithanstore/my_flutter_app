import 'package:flutter/material.dart';
import '../data/order_store.dart';

class UserDashboard extends StatefulWidget {
  const UserDashboard({super.key});

  @override
  State<UserDashboard> createState() => _UserDashboardState();
}

class _UserDashboardState extends State<UserDashboard> {

  int selectedTable = 1;

  final List foods = [
    {
      "name": "Burger",
      "price": "5\$",
      "image":
      "https://images.unsplash.com/photo-1568901346375-23c9450c58cd"
    },
    {
      "name": "Fried Rice",
      "price": "6\$",
      "image":
      "https://images.unsplash.com/photo-1603133872878-684f208fb84b"
    }

  ];

  @override
  Widget build(BuildContext context) {


    return Scaffold(
      appBar: AppBar(
        title: const Text("Restaurant Menu"),
      ),

      body: Column(
        children: [

          const SizedBox(height: 10),

          /// TABLE SELECT
          Row(
            mainAxisAlignment: MainAxisAlignment.center,
            children: [

              const Text(
                "Select Table: ",
                style: TextStyle(fontSize: 18),
              ),

              DropdownButton<int>(
                value: selectedTable,
                items: List.generate(
                  10,
                      (index) => DropdownMenuItem(
                    value: index + 1,
                    child: Text("Table ${index + 1}"),
                  ),
                ),
                onChanged: (value) {
                  setState(() {
                    selectedTable = value!;
                  });
                },
              ),
            ],
          ),

          const SizedBox(height: 20),

          /// FOOD LIST
          Expanded(
            child: ListView.builder(
              itemCount: foods.length,
              itemBuilder: (context, index) {

                final food = foods[index];

                return Card(
                  margin: const EdgeInsets.all(10),

                  child: Padding(
                    padding: const EdgeInsets.all(10),

                    child: Row(
                      children: [

                        /// IMAGE
                        Image.network(
                          food["image"],
                          width: 80,
                          height: 80,
                          fit: BoxFit.cover,
                        ),

                        const SizedBox(width: 10),

                        /// FOOD NAME + PRICE
                        Expanded(
                          child: Column(
                            crossAxisAlignment: CrossAxisAlignment.start,
                            children: [

                              Text(
                                food["name"],
                                style: const TextStyle(
                                  fontSize: 18,
                                  fontWeight: FontWeight.bold,
                                ),
                              ),

                              Text(
                                "Price: ${food["price"]}",
                                style: const TextStyle(
                                  fontSize: 16,
                                  color: Colors.grey,
                                ),
                              ),
                            ],
                          ),
                        ),

                        /// BOOK NOW BUTTON
                        ElevatedButton(
                          child: const Text("Book Now"),
                          onPressed: () {

                            OrderStore.addOrder(
                              "${food["name"]} | Table $selectedTable",
                            );

                            ScaffoldMessenger.of(context).showSnackBar(
                              SnackBar(
                                content: Text(
                                    "Order placed from Table $selectedTable"),
                              ),
                            );
                          },
                        ),
                      ],
                    ),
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