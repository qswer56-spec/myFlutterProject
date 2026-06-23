import 'package:flutter/material.dart';

class ContactScreen extends StatefulWidget {
  const ContactScreen({super.key});

  @override
  State<ContactScreen> createState() => _ContactScreenState();
}

class _ContactScreenState extends State<ContactScreen> {
  final _formKey = GlobalKey<FormState>();

  @override
  Widget build(BuildContext context) {
    return SingleChildScrollView(
      padding: const EdgeInsets.all(24),
      child: Form(
        key: _formKey,
        child: Column(
          children: [
            const Icon(Icons.mail, size: 60, color: Colors.teal),
            const SizedBox(height: 15),
            const Text('اتصل بنا', style: TextStyle(fontSize: 26, fontWeight: FontWeight.bold)),
            const SizedBox(height: 25),
            TextFormField(decoration: const InputDecoration(labelText: 'الاسم', border: OutlineInputBorder()), validator: (v) => v!.isEmpty ? 'مطلوب' : null),
            const SizedBox(height: 15),
            TextFormField(decoration: const InputDecoration(labelText: 'البريد الإلكتروني', border: OutlineInputBorder()), validator: (v) => v!.isEmpty ? 'مطلوب' : null),
            const SizedBox(height: 15),
            TextFormField(maxLines: 4, decoration: const InputDecoration(labelText: 'الرسالة', border: OutlineInputBorder()), validator: (v) => v!.isEmpty ? 'مطلوب' : null),
            const SizedBox(height: 20),
            SizedBox(
              width: double.infinity,
              child: ElevatedButton(
                onPressed: () {
                  if (_formKey.currentState!.validate()) {
                    ScaffoldMessenger.of(context).showSnackBar(const SnackBar(content: Text('تم الإرسال بنجاح!')));
                  }
                },
                style: ElevatedButton.styleFrom(padding: const EdgeInsets.all(15)),
                child: const Text('إرسال'),
              ),
            ),
          ],
        ),
      ),
    );
  }
}