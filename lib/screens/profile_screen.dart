import 'package:flutter/material.dart';

class ProfileScreen extends StatelessWidget {
  const ProfileScreen({super.key});

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        title: const Text('الملف الشخصي'),
        centerTitle: true,
      ),
      body: SingleChildScrollView(
        padding: const EdgeInsets.all(20),
        child: Column(
          children: [
            const SizedBox(height: 10),

            // صورة الملف الشخصي مع النقطة الخضراء
            Center(
              child: Stack(
                clipBehavior: Clip.none,
                children: [
                  // الصورة الدائرية
                  CircleAvatar(
                    radius: 60,
                    backgroundColor: Colors.teal.shade100,
                    backgroundImage: const AssetImage('assets/images1/image1q.jpg.webp'),
                  ),
                  // النقطة الخضراء في الأسفل يمين
                  Positioned(
                    bottom: 5,
                    right: 5,
                    child: Container(
                      width: 22,
                      height: 22,
                      decoration: BoxDecoration(
                        color: Colors.green,
                        shape: BoxShape.circle,
                        border: Border.all(color: Colors.white, width: 3),
                      ),
                    ),
                  ),
                ],
              ),
            ),

            const SizedBox(height: 15),

            // الاسم
            const Text(
              'محمد أحمد',
              style: TextStyle(fontSize: 24, fontWeight: FontWeight.bold),
            ),

            const SizedBox(height: 5),

            // الحالة
            Text(
              'متصل الآن',
              style: TextStyle(fontSize: 14, color: Colors.grey.shade600),
            ),

            const SizedBox(height: 25),

            // صف الأزرار الثلاثة
            Row(
              mainAxisAlignment: MainAxisAlignment.spaceEvenly,
              children: [
                Expanded(
                  child: Column(
                    children: [
                      IconButton(
                        onPressed: () {},
                        icon: const Icon(Icons.phone, color: Colors.teal, size: 30),
                      ),
                      const Text('اتصال', style: TextStyle(fontSize: 12)),
                    ],
                  ),
                ),
                Expanded(
                  child: Column(
                    children: [
                      IconButton(
                        onPressed: () {},
                        icon: const Icon(Icons.message, color: Colors.teal, size: 30),
                      ),
                      const Text('رسالة', style: TextStyle(fontSize: 12)),
                    ],
                  ),
                ),
                Expanded(
                  child: Column(
                    children: [
                      IconButton(
                        onPressed: () {},
                        icon: const Icon(Icons.videocam, color: Colors.teal, size: 30),
                      ),
                      const Text('فيديو', style: TextStyle(fontSize: 12)),
                    ],
                  ),
                ),
              ],
            ),

            const SizedBox(height: 10),
            const Divider(thickness: 1),
            const SizedBox(height: 10),

            // قائمة المعلومات
            const ListTile(
              leading: Icon(Icons.info_outline, color: Colors.teal),
              title: Text('حول'),
              subtitle: Text('مطور تطبيقات فلاتر'),
              trailing: Icon(Icons.arrow_forward_ios, size: 16),
            ),

            const ListTile(
              leading: Icon(Icons.phone_android, color: Colors.teal),
              title: Text('رقم الهاتف'),
              subtitle: Text('+967 776659852 - +967 739559521'),
              trailing: Icon(Icons.arrow_forward_ios, size: 16),
            ),

            const ListTile(
              leading: Icon(Icons.photo_library, color: Colors.teal),
              title: Text('الوسائط'),
              subtitle: Text('منتجات عسكريه'),
              trailing: Icon(Icons.arrow_forward_ios, size: 16),
            ),

            const ListTile(
              leading: Icon(Icons.email_outlined, color: Colors.teal),
              title: Text('البريد الإلكتروني'),
              subtitle: Text('mohammed@example.com'),
              trailing: Icon(Icons.arrow_forward_ios, size: 16),
            ),

            const ListTile(
              leading: Icon(Icons.location_on_outlined, color: Colors.teal),
              title: Text('العنوان'),
              subtitle: Text('تعز - الجمهوريه اليمنيه'),
              trailing: Icon(Icons.arrow_forward_ios, size: 16),
            ),
          ],
        ),
      ),
    );
  }
}