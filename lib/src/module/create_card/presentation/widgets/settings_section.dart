import 'package:flutter/material.dart';

class SettingsSection extends StatelessWidget {
  const SettingsSection({super.key});

  @override
  Widget build(BuildContext context) {
    return Column(
      crossAxisAlignment: CrossAxisAlignment.start,
      children: [
        const Text('Settings', style: TextStyle(fontSize: 18, fontWeight: FontWeight.bold)),
        const SizedBox(height: 16),
        

        _buildSettingTile(
          title: 'Add \'Where We Met\' detail',
          subtitle: 'Automatically add the location of where you met your contacts',
          hasPremium: false,
        ),
        
        const Divider(height: 32),


        _buildSettingTile(
          title: 'Remove Blinq branding',
          subtitle: 'Remove Blinq branding when someone exports your contact to their phone',
          hasPremium: true,
        ),

        const SizedBox(height: 40),
      ],
    );
  }

  Widget _buildSettingTile({required String title, required String subtitle, bool hasPremium = false}) {
    return ListTile(
      contentPadding: EdgeInsets.zero,
      title: Row(
        children: [
          Expanded(child: Text(title, style: const TextStyle(fontWeight: FontWeight.w500))),
          if (hasPremium) ...[
            const SizedBox(width: 8),
            Container(
              padding: const EdgeInsets.symmetric(horizontal: 8, vertical: 2),
              decoration: BoxDecoration(
                color: Colors.blue.withOpacity(0.1),
                borderRadius: BorderRadius.circular(12),
              ),
              child: const Text('Premium', style: TextStyle(color: Colors.blue, fontSize: 10, fontWeight: FontWeight.bold)),
            ),
          ]
        ],
      ),
      subtitle: Text(subtitle, style: const TextStyle(fontSize: 12)),
      trailing: Switch(value: false, onChanged: (v) {}),
    );
  }
}