import 'package:flutter/material.dart';
import 'package:provider/provider.dart';
import '../providers/app_provider.dart';
import '../widgets/bottom_nav.dart';
import '../widgets/custom_drawer.dart';
import 'products_screen.dart';
import 'about_screen.dart';
import 'contact_screen.dart';
import 'settings_screen.dart';
import 'profile_screen.dart';

class HomeScreen extends StatelessWidget {
  const HomeScreen({super.key});

  @override
  Widget build(BuildContext context) {
    final provider = context.watch<AppProvider>();
    final screens = [
      _DashboardScreen(),
      const ProductsScreen(),
      const AboutScreen(),
      const ContactScreen(),
      const SettingsScreen(),
    ];

    return Scaffold(
      appBar: AppBar(title: const Text('تطبيق فلاتر')),
      drawer: const CustomDrawer(),
      body: screens[provider.selectedIndex],
      bottomNavigationBar: const BottomNav(),
    );
  }
}

class _DashboardScreen extends StatelessWidget {
  @override
  Widget build(BuildContext context) {
    return Padding(
      padding: const EdgeInsets.all(24),
      child: Column(
        mainAxisAlignment: MainAxisAlignment.center,
        children: [
          Icon(Icons.dashboard, size: 80, color: Colors.teal.shade300),
          const SizedBox(height: 20),
          const Text('مرحباً بك في المشروع',
              style: TextStyle(fontSize: 26, fontWeight: FontWeight.bold)),
          const SizedBox(height: 10),
          const Text('هذه لوحة التحكم الرئيسية',
              style: TextStyle(fontSize: 16, color: Colors.grey)),
          const SizedBox(height: 40),
          Row(
            mainAxisAlignment: MainAxisAlignment.spaceEvenly,
            children: [
              _StatCard(label: 'المنتجات', value: '4', icon: Icons.store),
              _StatCard(
                  label: 'المفضلة',
                  value: '${context.watch<AppProvider>().favorites.length}',
                  icon: Icons.favorite),
            ],
          ),
        ],
      ),
    );
  }
}

class _StatCard extends StatelessWidget {
  final String label;
  final String value;
  final IconData icon;
  const _StatCard(
      {required this.label, required this.value, required this.icon});

  @override
  Widget build(BuildContext context) {
    return Card(
      child: Padding(
        padding: const EdgeInsets.symmetric(horizontal: 30, vertical: 20),
        child: Column(children: [
          Icon(icon, size: 35, color: Colors.teal),
          const SizedBox(height: 8),
          Text(value,
              style:
                  const TextStyle(fontSize: 22, fontWeight: FontWeight.bold)),
          Text(label)
        ]),
      ),
    );
  }
}
