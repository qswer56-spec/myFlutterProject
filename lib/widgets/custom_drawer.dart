import 'package:flutter/material.dart';
import 'package:provider/provider.dart';
import 'package:test3/screens/profile_screen.dart';
import '../providers/app_provider.dart';

class CustomDrawer extends StatelessWidget {
  const CustomDrawer({super.key});

  @override
  Widget build(BuildContext context) {
    final provider = context.read<AppProvider>();
    return Drawer(
      child: ListView(
        padding: EdgeInsets.zero,
        children: [
          DrawerHeader(
            decoration: BoxDecoration(color: Colors.teal),
            child: Column(
              crossAxisAlignment: CrossAxisAlignment.start,
              mainAxisAlignment: MainAxisAlignment.end,
              children: [
                CircleAvatar(radius: 35, backgroundColor: Colors.white, child: Icon(Icons.person, size: 40, color: Colors.teal)),
                const SizedBox(height: 10),
                const Text('تطبيق فلاتر', style: TextStyle(color: Colors.white, fontSize: 20)),
                const Text('مشروع ويب متكامل', style: TextStyle(color: Colors.white70)),
              ],
            ),
          ),
          ListTile(leading: const Icon(Icons.home), title: const Text('الرئيسية'), onTap: () { provider.changeTab(0); Navigator.pop(context); }),
          ListTile(leading: const Icon(Icons.store), title: const Text('المنتجات'), onTap: () { provider.changeTab(1); Navigator.pop(context); }),
          ListTile(leading: const Icon(Icons.info), title: const Text('عن التطبيق'), onTap: () { provider.changeTab(2); Navigator.pop(context); }),
          ListTile(leading: const Icon(Icons.mail), title: const Text('اتصل بنا'), onTap: () { provider.changeTab(3); Navigator.pop(context); }),
          ListTile(
  leading: const Icon(Icons.person),
  title: const Text('الملف الشخصي'),
  onTap: () {
    Navigator.push(context, MaterialPageRoute(builder: (_) => ProfileScreen()));
  },
),
          const Divider(),
          ListTile(leading: const Icon(Icons.favorite, color: Colors.red), title: const Text('المفضلة'), onTap: () { Navigator.pop(context); }),
        ],
      ),
    );
  }
}