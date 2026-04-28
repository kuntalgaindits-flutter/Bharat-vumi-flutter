import 'package:flutter/material.dart';

class AppSearchBar extends StatelessWidget {
  final TextEditingController? controller;
  final ValueChanged<String>? onChanged;
  final VoidCallback? onScanTap;
  final String hintText;

  const AppSearchBar({
    super.key,
    this.controller,
    this.onChanged,
    this.onScanTap,
    this.hintText = 'Search',
  });

  @override
  Widget build(BuildContext context) {
    return Container(
      height: 52,
      padding: const EdgeInsets.symmetric(horizontal: 16),
      decoration: BoxDecoration(
        color: Colors.white,
        borderRadius: BorderRadius.circular(14),
        border: Border.all(
          color: const Color(0xFF3E5C76), // subtle blue-grey border
          width: 1.4,
        ),
      ),
      child: Row(
        children: [
          Image.asset(
            'assets/images/search.png',
            color: Color(0xFF3E5C76),
            height: 22,
            width: 22,
          ),

          const SizedBox(width: 10),

          Expanded(
            child: TextField(
              controller: controller,
              onChanged: onChanged,
              decoration: InputDecoration(
                hintText: hintText,
                fillColor: Colors.white,
                hintStyle: const TextStyle(
                  color: Color(0xFF3E5C76),
                  fontSize: 16,
                ),
                border: InputBorder.none,
                isDense: true,
              ),
            ),
          ),

          const SizedBox(width: 8),

          GestureDetector(
            onTap: onScanTap,
            child: const Icon(
              Icons.crop_free, // scan-like icon
              color: Color(0xFF3E5C76),
              size: 22,
            ),
          ),
        ],
      ),
    );
  }
}
