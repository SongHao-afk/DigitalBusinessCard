import 'package:auto_route/auto_route.dart';
import 'package:flutter/material.dart';

import 'widgets/color_selector_section.dart';
import 'widgets/image_layout_section.dart';
import 'widgets/personal_details_section.dart';
import 'widgets/qr_code_section.dart';
import 'widgets/settings_section.dart';
import 'widgets/social_links_grid.dart';

@RoutePage()
class CreateCardPage extends StatelessWidget {
  const CreateCardPage({super.key});

  Widget _buildSectionDivider() {
    return Container(
      height: 12, // Độ dày của dải xám
      width: double.infinity,
      color: const Color(0xFFF7F7F7), // Màu xám nhạt chuẩn giao diện
    );
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: Colors.white,
      appBar: AppBar(
        backgroundColor: Colors.white,
        elevation: 0,
        centerTitle: true,
        leadingWidth: 80,
        leading: TextButton(
          onPressed: () => context.router.back(),
          child: const Text(
            'Cancel',
            maxLines: 1,
            softWrap: false,
            style: TextStyle(
              color: Colors.black,
              fontSize: 14,
              fontWeight: FontWeight.w500,
            ),
          ),
        ),
        title: const Row(
          mainAxisSize: MainAxisSize.min,
          children: [
            Text(
              'Blinq',
              style: TextStyle(color: Colors.black, fontWeight: FontWeight.bold),
            ),
            SizedBox(width: 4),
            Icon(Icons.edit, size: 16, color: Colors.black),
          ],
        ),
        actions: [
          TextButton(
            onPressed: () {},
            child: const Text(
              'Save',
              style: TextStyle(
                color: Colors.grey,
                fontSize: 16,
                fontWeight: FontWeight.bold,
              ),
            ),
          ),
        ],
      ),
      body: SingleChildScrollView(
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [

            const Padding(
              padding: EdgeInsets.all(20),
              child: ColorSelectorSection(),
            ),
            _buildSectionDivider(),

            const Padding(
              padding: EdgeInsets.all(20),
              child: ImageLayoutSection(),
            ),
            _buildSectionDivider(),

            const Padding(
              padding: EdgeInsets.all(20),
              child: PersonalDetailsSection(),
            ),
            _buildSectionDivider(),
            const SocialLinksGrid(),
            _buildSectionDivider(),
            const Padding(
              padding: EdgeInsets.all(20),
              child: QrCodeSection(),
            ),
            _buildSectionDivider(),

            const Padding(
              padding: EdgeInsets.all(20),
              child: SettingsSection(),
            ),

            _buildSectionDivider(),
            Padding(
              padding: const EdgeInsets.symmetric(vertical: 20),
              child: Center(
                child: TextButton.icon(
                  onPressed: () {
                  },
                  icon: const Icon(Icons.delete, color: Colors.red, size: 20),
                  label: const Text(
                    'Delete card',
                    style: TextStyle(
                      color: Colors.red, 
                      fontWeight: FontWeight.bold,
                      fontSize: 16,
                    ),
                  ),
                ),
              ),
            ),
            
            const SizedBox(height: 100), 
          ],
        ),
      ),

      bottomSheet: Container(
        color: Colors.white,
        padding: const EdgeInsets.all(20),
        child: ElevatedButton(
          onPressed: () {},
          style: ElevatedButton.styleFrom(
            backgroundColor: Colors.black,
            minimumSize: const Size(double.infinity, 56),
            shape: RoundedRectangleBorder(borderRadius: BorderRadius.circular(12)),
          ),
          child: const Text('Preview card', style: TextStyle(color: Colors.white, fontSize: 16)),
        ),
      ),
    );
  }
}