import 'package:flutter/material.dart';
import 'package:flutter/services.dart';

class CategorySelector extends StatefulWidget {
  final Function(String) onCategorySelected;
  const CategorySelector({super.key, required this.onCategorySelected});

  @override
  State<CategorySelector> createState() => _CategorySelectorState();
}

class _CategorySelectorState extends State<CategorySelector> {
  int selectedIndex = 0;
  final Color brandGreen = const Color(0xFF1DB954);

  final List<Map<String, String>> categories = [
    {"name": "All", "image": "INTERNAL_ICON"},
    {"name": "Electronics", "image": "assets/images/electronics.png"},
    {"name": "Fashion", "image": "assets/images/fashion.png"},
    {"name": "Sports", "image": "assets/images/sports.png"},
    {"name": "Books", "image": "assets/images/books.png"},
  ];

  @override
  Widget build(BuildContext context) {
    return SizedBox(
      height: 100, // Reduced height to match the tighter spacing in your screenshot
      child: ListView.builder(
        scrollDirection: Axis.horizontal,
        itemCount: categories.length,
        padding: const EdgeInsets.symmetric(horizontal: 20),
        itemBuilder: (context, index) {
          final isSelected = selectedIndex == index;
          final category = categories[index];

          return Padding(
            padding: const EdgeInsets.only(right: 16), // Tighter spacing
            child: GestureDetector(
              onTap: () {
                HapticFeedback.lightImpact();
                setState(() => selectedIndex = index);
                widget.onCategorySelected(category["name"]!);
              },
              child: Column(
                mainAxisSize: MainAxisSize.min,
                children: [
                  // Squircle Container
                  AnimatedContainer(
                    duration: const Duration(milliseconds: 200),
                    width: 75, // Matching the size in your reference image
                    height: 75,
                    decoration: BoxDecoration(
                      // Solid Green when selected, dark grey when not
                      color: isSelected
                          ? brandGreen
                          : const Color(0xFF1E1E1E),
                      borderRadius: BorderRadius.circular(20), // Squircle shape
                    ),
                    child: Center(
                      child: category["image"] == "INTERNAL_ICON"
                          ? Icon(
                        Icons.grid_view_rounded,
                        size: 32,
                        // Icon is black on green background, white on dark
                        color: isSelected ? Colors.black : Colors.white70,
                      )
                          : Image.asset(
                        category["image"]!,
                        width: 40,
                        height: 40,
                        // Don't tint the original asset colors unless it's the "All" icon
                        fit: BoxFit.contain,
                      ),
                    ),
                  ),
                  // Note: Removed the text labels because your reference image
                  // uses the icon itself to represent the category without text below.
                ],
              ),
            ),
          );
        },
      ),
    );
  }
}