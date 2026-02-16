import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import '../../bloc/shop_bloc.dart';

class CustomSearchBar extends StatefulWidget {
  const CustomSearchBar({super.key});

  @override
  State<CustomSearchBar> createState() => _CustomSearchBarState();
}

class _CustomSearchBarState extends State<CustomSearchBar> {
  final TextEditingController _controller = TextEditingController();

  @override
  void dispose() {
    _controller.dispose();
    super.dispose();
  }

  @override
  Widget build(BuildContext context) {
    return Container(
      // bg-surface px-5 py-4 rounded-2xl
      padding: const EdgeInsets.symmetric(horizontal: 20, vertical: 4),
      decoration: BoxDecoration(
        color: const Color(0xFF1E1E1E), // Matching your bg-surface
        borderRadius: BorderRadius.circular(16),
      ),
      child: Row(
        children: [
          // Search Icon
          const Icon(
            Icons.search,
            color: Color(0xFF666666),
            size: 22,
          ),
          const SizedBox(width: 12),
          // TextInput
          Expanded(
            child: TextField(
              controller: _controller,
              onChanged: (value) {
                // Dispatch event to BLoC (Equivalent to setSearchQuery in Expo)
                context.read<ShopBloc>().add(SearchProducts(value));
              },
              style: const TextStyle(
                color: Colors.white,
                fontSize: 16,
              ),
              decoration: const InputDecoration(
                hintText: "Search for products",
                hintStyle: TextStyle(color: Color(0xFF666666)),
                border: InputBorder.none,
                isDense: true, // Reduces vertical height to match your design
              ),
            ),
          ),
          // Clear button (Added bonus for UX)
          if (_controller.text.isNotEmpty)
            GestureDetector(
              onTap: () {
                _controller.clear();
                context.read<ShopBloc>().add(SearchProducts(""));
                setState(() {}); // Refresh to hide the clear button
              },
              child: const Icon(
                Icons.close,
                color: Color(0xFF666666),
                size: 20,
              ),
            ),
        ],
      ),
    );
  }
}