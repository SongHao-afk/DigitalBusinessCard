import 'package:flutter/material.dart';

class SocialLinksGrid extends StatelessWidget {
  const SocialLinksGrid({super.key});

  @override
  Widget build(BuildContext context) {
    final List<Map<String, dynamic>> socialItems = [
      {'icon': Icons.phone, 'label': 'Phone\nNumber'},
      {'icon': Icons.email, 'label': 'Email'},
      {'icon': Icons.link, 'label': 'Link'},
      {'icon': Icons.location_on, 'label': 'Address'},
      {'icon': Icons.language, 'label': 'Company\nWebsite'},
      {'icon': Icons.business, 'label': 'LinkedIn'},
      {'icon': Icons.camera_alt, 'label': 'Instagram'},
      {'icon': Icons.close, 'label': 'X'},
      {'icon': Icons.calendar_month, 'label': 'Calendly'},
      {'icon': Icons.facebook, 'label': 'Facebook'},
      {'icon': Icons.alternate_email, 'label': 'Threads'},
      {'icon': Icons.play_circle_fill, 'label': 'YouTube'},
      {'icon': Icons.chat, 'label': 'WhatsApp'},
      {'icon': Icons.snapchat, 'label': 'Snapchat'},
      {'icon': Icons.music_note, 'label': 'TikTok'},
      {'icon': Icons.code, 'label': 'GitHub'},
      {'icon': Icons.star, 'label': 'Yelp'},
      {'icon': Icons.money, 'label': 'Venmo'},
      {'icon': Icons.paypal, 'label': 'Paypal'},
      {'icon': Icons.attach_money, 'label': 'CashApp'},
      {'icon': Icons.discord, 'label': 'Discord'},
      {'icon': Icons.message, 'label': 'Signal'},
      {'icon': Icons.video_chat, 'label': 'Skype'},
      {'icon': Icons.send, 'label': 'Telegram'},
      {'icon': Icons.live_tv, 'label': 'Twitch'},
    ];

    return Column(
      children: [
        Padding(
          padding: const EdgeInsets.symmetric(vertical: 20),
          child: Container(
            padding: const EdgeInsets.symmetric(vertical: 10, horizontal: 20),
            decoration: BoxDecoration(
                color: Colors.white,
                borderRadius: BorderRadius.circular(10),
                boxShadow: [
                  BoxShadow(
                    color: Colors.black.withOpacity(0.05),
                    blurRadius: 4,
                    offset: const Offset(0, 2),
                  )
                ]),
            child: const Row(
              mainAxisSize: MainAxisSize.min,
              children: [
                Text(
                  'Tap a field below to add it',
                  style: TextStyle(fontWeight: FontWeight.bold, fontSize: 15),
                ),
                SizedBox(width: 8),
                Icon(Icons.add, size: 20),
              ],
            ),
          ),
        ),

        Container(
          width: double.infinity, // Đảm bảo tràn hết chiều ngang
          color: const Color(0xFFE5E5E5),
          padding: const EdgeInsets.symmetric(horizontal: 16, vertical: 30),
          child: GridView.builder(
            shrinkWrap: true,
            physics: const NeverScrollableScrollPhysics(),
            gridDelegate: const SliverGridDelegateWithFixedCrossAxisCount(
              crossAxisCount: 3,
              mainAxisSpacing: 30,
              crossAxisSpacing: 10,
              childAspectRatio: 0.85,
            ),
            itemCount: socialItems.length,
            itemBuilder: (context, index) {
              return Column(
                children: [
                  CircleAvatar(
                    radius: 28,
                    backgroundColor: const Color(0xFF2D2D2D),
                    child: Icon(
                      socialItems[index]['icon'] as IconData,
                      color: Colors.white,
                      size: 26,
                    ),
                  ),
                  const SizedBox(height: 10),
                  Text(
                    socialItems[index]['label'] as String,
                    textAlign: TextAlign.center,
                    style: const TextStyle(
                      fontSize: 13,
                      fontWeight: FontWeight.w500,
                      color: Colors.black,
                      height: 1.2,
                    ),
                  ),
                ],
              );
            },
          ),
        ),
      ],
    );
  }
}