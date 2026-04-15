import 'package:flutter/material.dart';
import '../../../core/widgets/custom_app_bar.dart';

class SettingsScreen extends StatelessWidget {
  const SettingsScreen({super.key});

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: const CustomAppBar(title: 'الإعدادات', showBackButton: true),
      body: ListView(
        children: [
          SwitchListTile(
            title: const Text('الإشعارات'),
            subtitle: const Text('تلقي تنبيهات حول العروض والطلبات'),
            value: true,
            onChanged: (_) {},
          ),
          SwitchListTile(
            title: const Text('الوضع الليلي'),
            value: false,
            onChanged: (_) {},
          ),
          ListTile(
            title: const Text('اللغة'),
            subtitle: const Text('العربية'),
            trailing: const Icon(Icons.arrow_forward_ios, size: 16),
            onTap: () {},
          ),
        ],
      ),
    );
  }
}