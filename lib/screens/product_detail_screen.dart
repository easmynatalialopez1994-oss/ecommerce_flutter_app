import 'package:flutter/material.dart';
import '../models/product.dart';

class ProductDetailScreen extends StatelessWidget {
  final Product product;

  const ProductDetailScreen({super.key, required this.product});

  @override
  Widget build(BuildContext context) {
    final isLandscape =
        MediaQuery.of(context).orientation == Orientation.landscape;

    return Scaffold(
      appBar: AppBar(
        title: Text(product.title),
      ),

      body: isLandscape
          ? Row(
              children: [
                // 🖼️ LEFT IMAGE
                Expanded(
                  child: Image.asset(
                    product.image,
                    fit: BoxFit.cover,
                  ),
                ),

                // 📄 RIGHT DETAILS
                Expanded(
                  child: Padding(
                    padding: const EdgeInsets.all(16),
                    child: Column(
                      crossAxisAlignment: CrossAxisAlignment.start,
                      children: [
                        Text(
                          product.title,
                          style: const TextStyle(
                            fontSize: 22,
                            fontWeight: FontWeight.bold,
                          ),
                        ),
                        const SizedBox(height: 10),

                        Text(
                          "\$${product.price}",
                          style: const TextStyle(
                            fontSize: 18,
                            color: Colors.green,
                          ),
                        ),

                        const SizedBox(height: 10),

                        const Text(
                          "This is a premium quality product with excellent features.",
                        ),
                      ],
                    ),
                  ),
                ),
              ],
            )

          // 📱 PORTRAIT MODE
          : Column(
              children: [
                Image.asset(
                  product.image,
                  height: 250,
                  width: double.infinity,
                  fit: BoxFit.cover,
                ),

                Padding(
                  padding: const EdgeInsets.all(16),
                  child: Column(
                    crossAxisAlignment: CrossAxisAlignment.start,
                    children: [
                      Text(
                        product.title,
                        style: const TextStyle(
                          fontSize: 22,
                          fontWeight: FontWeight.bold,
                        ),
                      ),

                      const SizedBox(height: 10),

                      Text(
                        "\$${product.price}",
                        style: const TextStyle(
                          fontSize: 18,
                          color: Colors.green,
                        ),
                      ),

                      const SizedBox(height: 10),

                      const Text(
                        "This is a premium quality product with excellent features.",
                      ),
                    ],
                  ),
                ),
              ],
            ),
    );
  }
}