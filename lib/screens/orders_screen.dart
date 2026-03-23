import 'package:flutter/material.dart';
import 'package:provider/provider.dart';
import '../providers/order_provider.dart';

class OrdersScreen extends StatelessWidget {
  const OrdersScreen({super.key});

  @override
  Widget build(BuildContext context) {
    var orders = Provider.of<OrderProvider>(context).orders;

    return Scaffold(
      appBar: AppBar(title: const Text("My Orders")),
      body: orders.isEmpty
          ? const Center(child: Text("No orders yet 📦"))
          : ListView.builder(
              itemCount: orders.length,
              itemBuilder: (context, index) {
                final order = orders[index];

                return Card(
                  margin: const EdgeInsets.all(10),
                  child: Column(
                    children: order.map((product) {
                      return ListTile(
                        leading: Image.asset(product.image, width: 40),
                        title: Text(product.title),
                        trailing: Text("\$${product.price}"),
                      );
                    }).toList(),
                  ),
                );
              },
            ),
    );
  }
}