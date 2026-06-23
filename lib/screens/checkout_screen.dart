import 'package:flutter/material.dart';
import '../models/item_model.dart';

class CheckoutScreen extends StatefulWidget {
  final ItemModel product;
  final String selectedImage;
  final double selectedPrice;   // ← جديد
  const CheckoutScreen({
    super.key,
    required this.product,
    required this.selectedImage,
    required this.selectedPrice,   // ← جديد
  });

  @override
  State<CheckoutScreen> createState() => _CheckoutScreenState();
}

class _CheckoutScreenState extends State<CheckoutScreen> {
  final _formKey = GlobalKey<FormState>();
  final _nameController = TextEditingController();
  final _phoneController = TextEditingController();
  final _addressController = TextEditingController();
  int _quantity = 1;

  @override
  void dispose() {
    _nameController.dispose();
    _phoneController.dispose();
    _addressController.dispose();
    super.dispose();
  }

  @override
  Widget build(BuildContext context) {
    final total = widget.selectedPrice * _quantity;   // ← استخدم selectedPrice
    return Scaffold(
      appBar: AppBar(title: const Text('تأكيد الطلب')),
      body: SingleChildScrollView(
        padding: const EdgeInsets.all(16),
        child: Form(
          key: _formKey,
          child: Column(
            crossAxisAlignment: CrossAxisAlignment.stretch,
            children: [
              Card(child: _buildImage(widget.selectedImage, 200)),
              const SizedBox(height: 15),
              Card(
                child: Padding(
                  padding: const EdgeInsets.all(12),
                  child: Column(
                    crossAxisAlignment: CrossAxisAlignment.start,
                    children: [
                      Text('المنتج: ${widget.product.title}', style: const TextStyle(fontSize: 16)),
                      const SizedBox(height: 5),
                      Text('السعر: ${widget.selectedPrice} ر.س', style: const TextStyle(fontSize: 16)),
                      const SizedBox(height: 10),
                      Row(
                        mainAxisAlignment: MainAxisAlignment.center,
                        children: [
                          IconButton(
                            onPressed: _quantity > 1 ? () => setState(() => _quantity--) : null,
                            icon: const Icon(Icons.remove_circle_outline),
                          ),
                          Text('$_quantity', style: const TextStyle(fontSize: 22, fontWeight: FontWeight.bold)),
                          IconButton(
                            onPressed: () => setState(() => _quantity++),
                            icon: const Icon(Icons.add_circle_outline),
                          ),
                        ],
                      ),
                      const Divider(),
                      Text('الإجمالي: ${total.toStringAsFixed(2)} ر.س',
                          style: const TextStyle(fontSize: 20, fontWeight: FontWeight.bold, color: Colors.teal)),
                    ],
                  ),
                ),
              ),
              const SizedBox(height: 20),
              const Text('بيانات العميل', style: TextStyle(fontSize: 18, fontWeight: FontWeight.bold)),
              const SizedBox(height: 10),
              TextFormField(
                controller: _nameController,
                decoration: const InputDecoration(labelText: 'الاسم', border: OutlineInputBorder()),
                validator: (v) => v!.isEmpty ? 'مطلوب' : null,
              ),
              const SizedBox(height: 12),
              TextFormField(
                controller: _phoneController,
                decoration: const InputDecoration(labelText: 'رقم الهاتف', border: OutlineInputBorder()),
                keyboardType: TextInputType.phone,
                validator: (v) => v!.isEmpty ? 'مطلوب' : null,
              ),
              const SizedBox(height: 12),
              TextFormField(
                controller: _addressController,
                decoration: const InputDecoration(labelText: 'العنوان', border: OutlineInputBorder()),
                maxLines: 2,
                validator: (v) => v!.isEmpty ? 'مطلوب' : null,
              ),
              const SizedBox(height: 25),
              ElevatedButton.icon(
                onPressed: () {
                  if (_formKey.currentState!.validate()) {
                    showDialog(
                      context: context,
                      builder: (_) => AlertDialog(
                        title: const Text('تم بنجاح'),
                        content: Text('تم تقديم طلبك لـ ${widget.product.title}\nالإجمالي: ${total.toStringAsFixed(2)} ر.س'),
                        actions: [
                          TextButton(
                            onPressed: () => Navigator.popUntil(context, (route) => route.isFirst),
                            child: const Text('العودة للرئيسية'),
                          ),
                        ],
                      ),
                    );
                  }
                },
                icon: const Icon(Icons.check_circle),
                label: const Text('تأكيد الطلب'),
                style: ElevatedButton.styleFrom(
                  padding: const EdgeInsets.all(15),
                  backgroundColor: Colors.teal,
                  foregroundColor: Colors.white,
                ),
              ),
            ],
          ),
        ),
      ),
    );
  }

  Widget _buildImage(String path, double height) {
    if (path.startsWith('http')) {
      return Image.network(path, height: height, fit: BoxFit.cover);
    } else {
      return Image.asset(path, height: height, fit: BoxFit.cover);
    }
  }
}