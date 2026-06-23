import 'package:flutter/material.dart';
import 'package:provider/provider.dart';
import '../models/item_model.dart';
import '../providers/app_provider.dart';

class ProductCard extends StatelessWidget {
  final ItemModel product;
  final VoidCallback onTap;
  const ProductCard({super.key, required this.product, required this.onTap});

  @override
  Widget build(BuildContext context) {
    final provider = context.watch<AppProvider>();
    return Card(
      margin: const EdgeInsets.all(8),
      child: InkWell(
        onTap: onTap,
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.stretch,
          children: [
            Expanded(child: Image.asset(product.imageUrl, fit: BoxFit.cover)),
            Padding(
              padding: const EdgeInsets.all(8),
              child: Row(
                mainAxisAlignment: MainAxisAlignment.spaceBetween,
                children: [
                  Text(product.title, style: const TextStyle(fontWeight: FontWeight.bold)),
                  IconButton(
                    icon: Icon(
                      provider.isFavorite(product) ? Icons.favorite : Icons.favorite_border,
                      color: provider.isFavorite(product) ? Colors.red : null,
                    ),
                    onPressed: () => provider.toggleFavorite(product),
                  ),
                ],
              ),
            ),
          ],
        ),
      ),
    );
  }
}