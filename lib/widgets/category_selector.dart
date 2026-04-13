import 'package:flutter/material.dart';

class CategorySelector extends StatelessWidget {
  final List<String> categories;
  final int selectedIndex;
  final Function(int) onTap;

  const CategorySelector({
    super.key,
    required this.categories,
    required this.selectedIndex,
    required this.onTap,
  });

  @override
  Widget build(BuildContext context) {
    return Row(
      spacing: 8,
      children: List.generate(categories.length, (index) {
        final isSelected = index == selectedIndex;

        return GestureDetector(
          onTap: () => onTap(index),
          child: Container(
            padding: const EdgeInsets.symmetric(
              horizontal: 10,
              vertical: 8,
            ),
            decoration: BoxDecoration(
              color: isSelected ? Color(0xFF383838) : Colors.transparent,
              borderRadius: BorderRadius.circular(100),
            ),
            child: Text(
              categories[index],
              style: TextStyle(
                color: isSelected ? Colors.white : Color(0xFFA3A3A3),
                fontWeight: .w400,
                fontSize: 14,
              ),
            ),
          ),
        );
      }),
    );
  }
}
