import 'package:flutter/material.dart';
import '../models/item_model.dart';
import 'samples_screen.dart';

class ProductDetailScreen extends StatelessWidget {
  final ItemModel product;
  const ProductDetailScreen({super.key, required this.product});

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(title: Text(product.title)),
      body: SingleChildScrollView(
        padding: const EdgeInsets.all(16),
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.stretch,
          children: [
            Image.asset(product.imageUrl, height: 250, fit: BoxFit.cover),
            const SizedBox(height: 20),
            Text(product.title, style: const TextStyle(fontSize: 26, fontWeight: FontWeight.bold)),
            const SizedBox(height: 10),
            Text('${product.price} ر.س', style: TextStyle(fontSize: 22, color: Colors.teal.shade700)),
            const SizedBox(height: 15),
            Text(product.description, style: const TextStyle(fontSize: 16, color: Colors.grey)),
            const SizedBox(height: 25),
            ElevatedButton.icon(
              onPressed: () {
                Navigator.push(
                  context,
                  MaterialPageRoute(
                    builder: (_) => SamplesScreen(product: product),
                  ),
                );
              },
              icon: const Icon(Icons.photo_library),
              label: const Text('عرض العينات'),
              style: ElevatedButton.styleFrom(padding: const EdgeInsets.all(15)),
            ),
          ],
        ),
      ),
    );
  }
}