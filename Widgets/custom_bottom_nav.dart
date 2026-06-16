import 'package:flutter/material.dart';

class CustomBottomNav extends StatelessWidget {
  final int selectedIndex;

  final VoidCallback onProfileTap;
  final VoidCallback onHomeTap;
  final VoidCallback onFavoriteTap;
  final VoidCallback onSearchTap;
  final VoidCallback onSettingsTap;

  const CustomBottomNav({
    super.key,
    required this.selectedIndex,
    required this.onProfileTap,
    required this.onHomeTap,
    required this.onFavoriteTap,
    required this.onSearchTap,
    required this.onSettingsTap,
  });

  @override
  Widget build(BuildContext context) {
    return Container(
      margin: const EdgeInsets.symmetric(horizontal: 25),
      height: 65,
      decoration: BoxDecoration(
        color: const Color(0xff4FC3F7),
        borderRadius: BorderRadius.circular(40),
        boxShadow: [
          BoxShadow(
            color: Colors.black.withOpacity(0.15),
            blurRadius: 15,
            offset: const Offset(0, 5),
          ),
        ],
      ),
      child: Row(
        mainAxisAlignment: MainAxisAlignment.spaceEvenly,
        children: [
          /// PROFILE
          GestureDetector(
            onTap: onProfileTap,
            child: AnimatedContainer(
              duration: const Duration(milliseconds: 250),
              padding: const EdgeInsets.all(2),
              decoration: BoxDecoration(
                shape: BoxShape.circle,
                border: Border.all(
                  color: selectedIndex == 0
                      ? const Color(0xffFF7043)
                      : Colors.transparent,
                  width: 2.5,
                ),
              ),
              child: const CircleAvatar(
                radius: 16,
                backgroundImage: AssetImage(
                  "assets/download.jpg",
                ),
              ),
            ),
          ),

          /// FAVORITE
          GestureDetector(
            onTap: onFavoriteTap,
            child: Icon(
              selectedIndex == 1
                  ? Icons.favorite
                  : Icons.favorite_border,
              color: selectedIndex == 1
                  ? Colors.red
                  : Colors.white,
              size: 28,
            ),
          ),

          /// HOME
          GestureDetector(
            onTap: onHomeTap,
            child: Icon(
              selectedIndex == 2
                  ? Icons.home
                  : Icons.home_outlined,
              color: Colors.white,
              size: 30,
            ),
          ),

          /// SEARCH
          GestureDetector(
            onTap: onSearchTap,
            child: Icon(
              selectedIndex == 3
                  ? Icons.search
                  : Icons.search_outlined,
              color: Colors.white,
              size: 28,
            ),
          ),

          /// SETTINGS
          GestureDetector(
            onTap: onSettingsTap,
            child: Icon(
              selectedIndex == 4
                  ? Icons.settings
                  : Icons.settings_outlined,
              color: Colors.white,
              size: 28,
            ),
          ),
        ],
      ),
    );
  }
}