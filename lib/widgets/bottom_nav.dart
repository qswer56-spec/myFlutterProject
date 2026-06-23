import 'package:flutter/material.dart';
import 'package:provider/provider.dart';
import '../providers/app_provider.dart';

class BottomNav extends StatelessWidget {
  const BottomNav({super.key});

  @override
  Widget build(BuildContext context) {
    final provider = context.watch<AppProvider>();
    return BottomNavigationBar(
      currentIndex: provider.selectedIndex,
      onTap: provider.changeTab,
      type: BottomNavigationBarType.fixed,
      items: const [
        BottomNavigationBarItem(icon: Icon(Icons.home), label: 'الرئيسية'),
        BottomNavigationBarItem(icon: Icon(Icons.store), label: 'المنتجات'),
        BottomNavigationBarItem(icon: Icon(Icons.info), label: 'عن التطبيق'),
        BottomNavigationBarItem(icon: Icon(Icons.mail), label: 'اتصل بنا'),
        BottomNavigationBarItem(icon: Icon(Icons.settings), label: 'الإعدادات'),
      ],
    );
  }
}