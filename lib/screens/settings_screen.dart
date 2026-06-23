import 'package:flutter/material.dart';
import 'package:provider/provider.dart';
import '../providers/app_provider.dart';

class SettingsScreen extends StatelessWidget {
  const SettingsScreen({super.key});

  @override
  Widget build(BuildContext context) {
    final provider = context.watch<AppProvider>();
    return ListView(
      padding: const EdgeInsets.all(16),
      children: [
        const ListTile(
          leading: Icon(Icons.person),
          title: Text('حساب المستخدم'),
          subtitle: Text('زائر'),
        ),
        const Divider(),
        SwitchListTile(
          secondary: const Icon(Icons.dark_mode),
          title: const Text('الوضع الليلي'),
          value: provider.isDarkMode,
          onChanged: (_) => provider.toggleTheme(),
        ),
        const Divider(),
        const ListTile(
          leading: Icon(Icons.language),
          title: Text('اللغة'),
          subtitle: Text('العربية'),
        ),
        const Divider(),
        const ListTile(
          leading: Icon(Icons.info),
          title: Text('الإصدار'),
          subtitle: Text('1.0.0'),
        ),
      ],
    );
  }
}
