import '../models/order.dart';

class OrderStore {
  static List<Order> orders = [];

  static void addOrder(String food) {
    orders.add(Order(foodName: food, status: "New"));
  }

  static void updateStatus(int index, String status) {
    orders[index].status = status;
  }
}