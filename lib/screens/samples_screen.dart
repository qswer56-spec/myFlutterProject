import 'package:flutter/material.dart';
import '../models/item_model.dart';
import 'checkout_screen.dart';

class SamplesScreen extends StatelessWidget {
  final ItemModel product;
  const SamplesScreen({super.key, required this.product});

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(title: Text('عينات ${product.title}')),
      body: Padding(
        padding: const EdgeInsets.all(12),
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            Text('اختر عينة:', style: const TextStyle(fontSize: 20, fontWeight: FontWeight.bold)),
            const SizedBox(height: 15),
            Expanded(
              child: GridView.builder(
                gridDelegate: const SliverGridDelegateWithFixedCrossAxisCount(
                  crossAxisCount: 2,
                  crossAxisSpacing: 12,
                  mainAxisSpacing: 12,
                  childAspectRatio: 1,
                ),
                itemCount: product.sampleImages.length,
                itemBuilder: (context, index) {
                  return GestureDetector(
                    onTap: () {
                      Navigator.push(
                        context,
                        MaterialPageRoute(
                          builder: (_) => CheckoutScreen(
                            product: product,
                            selectedImage: product.sampleImages[index],
                            selectedPrice: product.samplePrices[index],   // ← جديد
                          ),
                        ),
                      );
                    },
                    child: Card(
                      elevation: 4,
                      child: Column(
                        children: [
                          Expanded(child: _buildImage(product.sampleImages[index])),
                          Padding(
                            padding: const EdgeInsets.all(8),
                            child: Column(
                              children: [
                                Text('عينة ${index + 1}', style: const TextStyle(fontWeight: FontWeight.bold)),
                                Text('${product.samplePrices[index]} ر.س', style: const TextStyle(color: Colors.teal)),
                              ],
                            ),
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
      ),
    );
  }

  Widget _buildImage(String path) {
    if (path.startsWith('http')) {
      return Image.network(path, fit: BoxFit.cover, width: double.infinity);
    } else {
      return Image.asset(path, fit: BoxFit.cover, width: double.infinity);
    }
  }
}