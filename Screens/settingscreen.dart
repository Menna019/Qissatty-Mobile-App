import 'package:flutter/material.dart';
import 'package:qissatty/Screens/aboutapp.dart';
import 'package:qissatty/Screens/homescreen.dart';


class SettingsPage extends StatefulWidget {
  final bool isDarkMode;
  final ValueChanged<bool> onDarkModeChanged;

  const SettingsPage({
    super.key,
    required this.isDarkMode,
    required this.onDarkModeChanged,
  });

  @override
  State<SettingsPage> createState() => _SettingsPageState();
}

class _SettingsPageState extends State<SettingsPage> {
  bool isDailyReminder = true;
  bool isNewStoriesAlert = true;
  bool isVolumeOn = true;

  @override
  Widget build(BuildContext context) {
    bool isDark = Theme.of(context).brightness == Brightness.dark;
    
    Color textColor = isDark ? Colors.white : Colors.black87;

    return Scaffold(
     appBar: AppBar(
  backgroundColor: Colors.transparent,
  elevation: 0,
  

  title: const Row(
    mainAxisAlignment: MainAxisAlignment.end,
    children: [
      Text(
        "الإعدادات",
        style: TextStyle(
          color: Colors.black,
          fontSize: 22,
          fontFamily: "BalooBhaijaan2",
         
        ),
      ),
    ],
  ),

  actions: [
    IconButton(
      icon: const Icon(
        Icons.arrow_forward_ios,
        color: Colors.black,
      ),
      onPressed: () {
        Navigator.pushReplacement(
          context,
          MaterialPageRoute(
            builder: (_) => const HomeScreen(),
          ),
        );
      },
    ),
  ],
),

      body: Directionality(
        textDirection: TextDirection.rtl,
        child: Padding(
          padding: const EdgeInsets.symmetric(horizontal: 24.0, vertical: 20.0),
          child: Column(
            crossAxisAlignment: CrossAxisAlignment.start,
            children: [
              // 1. زر الوضع الداكن
              buildSwitchRow(
                title: "الوضع الداكن",
                value: widget.isDarkMode,
                onChanged: widget.onDarkModeChanged,
                textColor: textColor,
                isDark: isDark,
              ),
              const SizedBox(height: 12),

              // 2. تذكير بالقصة اليومية
              buildSwitchRow(
                title: "تذكير بالقصة اليومية",
                value: isDailyReminder,
                onChanged: (val) => setState(() => isDailyReminder = val),
                textColor: textColor,
                isDark: isDark,
              ),
              const SizedBox(height: 12),

              // 3. تنبيهات الأخبار الجديدة
              buildSwitchRow(
                title: "تنبيهات الأخبار الجديدة",
                value: isNewStoriesAlert,
                onChanged: (val) => setState(() => isNewStoriesAlert = val),
                textColor: textColor,
                isDark: isDark,
              ),
              const SizedBox(height: 12),

              // 4. الصوت
              buildSwitchRow(
                title: "الصوت",
                value: isVolumeOn,
                onChanged: (val) => setState(() => isVolumeOn = val),
                textColor: textColor,
                isDark: isDark,
              ),

              const SizedBox(height: 40), 

              // 5. حول التطبيق (برتقالي واضح)
              buildClickableRow(
                title: "حول التطبيق",
                icon: Icons.help_outline_rounded,
                color: isDark ? Colors.white : const Color(0xffFF7A59), // لو الخلفية زرقاء نخليه أبيض عشان يبان
                onTap: () {
                  Navigator.push(
                    context,
                    MaterialPageRoute(
                      builder: (context) => const AboutappScreen(),
                    ),
                  );
                },
              ),
              const SizedBox(height: 16),

              // 6. تواصل مع الدعم
              buildClickableRow(
                title: "تواصل مع الدعم",
                icon: Icons.phone_in_talk_outlined,
                color: isDark ? Colors.white : const Color(0xffFF7A59),
                onTap: () {},
              ),
            ],
          ),
        ),
      ),
    );
  }

  Widget buildSwitchRow({
    required String title,
    required bool value,
    required ValueChanged<bool> onChanged,
    required Color textColor,
    required bool isDark,
  }) {
    return Padding(
      padding: const EdgeInsets.symmetric(vertical: 6.0),
      child: Row(
        mainAxisAlignment: MainAxisAlignment.spaceBetween,
        children: [
          Text(
            title,
            style: TextStyle(fontSize: 16, fontWeight: FontWeight.w600, color: textColor),
          ),
          Transform.scale(
            scale: 0.9, 
            child: Switch(
              value: value,
              onChanged: onChanged,
              activeThumbColor: isDark ? const Color(0xff0288D1) : Colors.white,
              activeTrackColor: isDark ? Colors.white : const Color(0xff4DA6FF),
              inactiveThumbColor: Colors.white,
              inactiveTrackColor: isDark ? Colors.white30 : Colors.grey.shade300,
            ),
          ),
        ],
      ),
    );
  }

  Widget buildClickableRow({
    required String title,
    required IconData icon,
    required Color color,
    required VoidCallback onTap,
  }) {
    return InkWell(
      onTap: onTap,
      borderRadius: BorderRadius.circular(8),
      child: Padding(
        padding: const EdgeInsets.symmetric(vertical: 8.0, horizontal: 4.0),
        child: Row(
          mainAxisAlignment: MainAxisAlignment.end,
          children: [
            Text(
              title,
              style: TextStyle(fontSize: 16, fontWeight: FontWeight.bold, color: color),
            ),
            const SizedBox(width: 8),
            Icon(icon, color: color, size: 22),
          ],
        ),
      ),
    );
  }
}