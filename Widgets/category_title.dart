import 'package:flutter/material.dart';

class CategoryTitle extends StatelessWidget {
  final String title;
  final VoidCallback? onTap;

  const CategoryTitle({
    super.key,
    required this.title,
    this.onTap,
  });

  @override
  Widget build(BuildContext context) {
    return Padding(
      padding: const EdgeInsets.symmetric(horizontal: 18),
      child: Row(
        mainAxisAlignment: MainAxisAlignment.spaceBetween,
        children: [
          GestureDetector(
            onTap: onTap,
            child: const Icon(Icons.chevron_left),
          ),

          Text(
            title,
            style: const TextStyle(
              fontSize: 18,
              fontFamily: 'BalooBhaijaan2',
            ),
          ),
        ],
      ),
    );
  }
}