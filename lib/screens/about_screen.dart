import 'package:flutter/material.dart';

class AboutScreen extends StatelessWidget {
  const AboutScreen({super.key});

  @override
  Widget build(BuildContext context) {
    return const Center(
      child: Padding(
        padding: EdgeInsets.all(30),
        child: Column(
          mainAxisAlignment: MainAxisAlignment.center,
          children: [
            Icon(Icons.info_outline, size: 70, color: Colors.teal),
            SizedBox(height: 20),
            Text('عن التطبيق', style: TextStyle(fontSize: 28, fontWeight: FontWeight.bold)),
            SizedBox(height: 15),
            Text(
              '    مشروع وفكره تجريبيه لي عمل مشروع بيع اكتروني لي قطعه اسلحه خفيفه مع مستلزمتها     .',
              
              textAlign: TextAlign.center,
              style: TextStyle(fontSize: 16, color: Colors.grey),
            ),
          ],
        ),
      ),
    );
  }
}