import 'package:flutter/material.dart';

class ColorSelectorSection extends StatefulWidget {
  const ColorSelectorSection({super.key});

  @override
  State<ColorSelectorSection> createState() => _ColorSelectorSectionState();
}

class _ColorSelectorSectionState extends State<ColorSelectorSection> {
  int _selectedIndex = 0;

  final colors = [
    Colors.blue,
    Colors.black,
    Colors.red,
    Colors.orange,
    Colors.yellow,
    Colors.brown,
    Colors.green
  ];

  @override
  Widget build(BuildContext context) {
    return Column(
      crossAxisAlignment: CrossAxisAlignment.start,
      children: [
        const Text(
          'Card style',
          style: TextStyle(fontSize: 18, fontWeight: FontWeight.bold),
        ),
        const SizedBox(height: 16),
        SizedBox(
          height: 50,
          child: ListView.builder(
            scrollDirection: Axis.horizontal,
            itemCount: colors.length,
            itemBuilder: (context, index) {
              bool isSelected = index == _selectedIndex;

              return GestureDetector(
                onTap: () {
                  setState(() {
                    _selectedIndex = index;
                  });
                },
                child: AnimatedContainer(
                  duration: const Duration(milliseconds: 200), 
                  margin: const EdgeInsets.only(right: 15),
                  padding: const EdgeInsets.all(3),
                  decoration: BoxDecoration(
                    shape: BoxShape.circle,
                    border: isSelected
                        ? Border.all(color: Colors.black, width: 2)
                        : Border.all(color: Colors.transparent, width: 2),
                  ),
                  child: CircleAvatar(
                    backgroundColor: colors[index],
                    radius: 18,
                  ),
                ),
              );
            },
          ),
        ),
      ],
    );
  }
}