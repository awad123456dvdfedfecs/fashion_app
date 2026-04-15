import 'package:flutter/material.dart';
import '../../../core/widgets/custom_app_bar.dart';
import '../../../app/theme.dart';

class AddressesScreen extends StatelessWidget {
  const AddressesScreen({super.key});

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: const CustomAppBar(title: 'عناويني', showBackButton: true),
      floatingActionButton: FloatingActionButton(
        onPressed: () {},
        child: const Icon(Icons.add),
      ),
      body: ListView(
        padding: const EdgeInsets.all(16),
        children: [
          _buildAddressCard('المنزل', 'الرياض - حي النزهة - شارع الملك فهد', true),
          _buildAddressCard('العمل', 'الرياض - طريق الملك عبدالعزيز', false),
        ],
      ),
    );
  }

  Widget _buildAddressCard(String title, String address, bool isDefault) {
    return Card(
      margin: const EdgeInsets.only(bottom: 16),
      shape: RoundedRectangleBorder(borderRadius: BorderRadius.circular(16)),
      child: ListTile(
        leading: const Icon(Icons.location_on_outlined),
        title: Row(
          children: [
            Text(title),
            if (isDefault) ...[
              const SizedBox(width: 8),
              Container(
                padding: const EdgeInsets.symmetric(horizontal: 8, vertical: 2),
                decoration: BoxDecoration(
                  color: AppTheme.primaryColor.withOpacity(0.1),
                  borderRadius: BorderRadius.circular(12),
                ),
                child: const Text('افتراضي', style: TextStyle(fontSize: 12)),
              ),
            ],
          ],
        ),
        subtitle: Text(address),
        trailing: IconButton(
          icon: const Icon(Icons.edit_outlined),
          onPressed: () {},
        ),
      ),
    );
  }
}