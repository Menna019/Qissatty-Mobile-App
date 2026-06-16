import 'package:flutter/material.dart';

class BedtimeStoriesScreen extends StatefulWidget {
  const BedtimeStoriesScreen({super.key});

  @override
  State<BedtimeStoriesScreen> createState() => _BedtimeStoriesScreen();
}

class _BedtimeStoriesScreen extends State<BedtimeStoriesScreen> {
  final PageController _controller = PageController(viewportFraction: 0.65);
  int _currentPageIndex = 0;

 
  final List<Map<String, dynamic>> _books = [
    {"image": "assets/i.jpg", "title": "سر السرير المسحور", "color": const Color.fromARGB(172, 72, 55, 37)},
    {"image": "assets/scary.jpg", "title": "المراقب الخفي", "color": const Color(0xffFFF3E0)},
    {"image": "assets/sleep dreams.jpg", "title": "رحلةإلى عصر الديناصورات", "color": const Color.fromARGB(112, 145, 78, 1)},
    {"image": "assets/map.png", "title": "أصدقاء في مهمة سرية", "color": const Color(0xffF8D7DA)},
    {"image": "assets/sleepaway.png", "title": "زيارة إلى سليب أواي", "color": const Color(0xff9FA8DA)},
    {"image": "assets/2.jpeg", "title": "الحلم السحري", "color": const Color.fromARGB(255, 75, 113, 118)},
    {"image": "assets/moon.png", "title": "القمر الهارب", "color": const Color.fromARGB(82, 165, 1, 253)},
    {"image": "assets/download (2).jpg", "title": "من يطرق في الليل؟", "color": const Color.fromARGB(255, 45, 45, 68)},
    {"image": "assets/pic.jpg", "title": "لونا وسحر اليوم الممطر", "color": const Color.fromARGB(255, 103, 177, 247)},
    {"image": "assets/dragon.jpg", "title": "تنين الحكايات في غرفتي", "color": const Color.fromARGB(160, 137, 103, 1)},
    {"image": "assets/j.jpg", "title": "زائر الليل الوردي", "color": const Color.fromARGB(116, 255, 5, 184)},
    {"image": "assets/discover.jpg", "title": "مكتشفو الغابة العجيبة", "color": const Color.fromARGB(116, 1, 75, 7)},
    {"image": "assets/dreams.jpg", "title": "رحلة ليلى إلى بلاد الخيال", "color": const Color.fromARGB(184, 31, 72, 175)},





  ];

  @override
  Widget build(BuildContext context) {
    Color bgColor = _books[_currentPageIndex]["color"];

    return Scaffold(
      
      body: AnimatedContainer(
        duration: const Duration(milliseconds: 500),
        curve: Curves.easeInOut,
        color: bgColor,
        child: PageView.builder(
          controller: _controller,
          itemCount: _books.length,
          onPageChanged: (int index) {
            setState(() {
              _currentPageIndex = index;
            });
          },
          itemBuilder: (context, index) {
            return AnimatedBuilder(
              animation: _controller,
              builder: (context, child) {
                double scale = 1.0;
                if (_controller.position.haveDimensions) {
                  scale = (_controller.page! - index).abs();
                  scale = (1 - (scale * 0.3)).clamp(0.8, 1.0);
                }

                return Center(
                  child: Transform.scale(
                    scale: scale,
                    child: Column(
                      mainAxisAlignment: MainAxisAlignment.center,
                      children: [
                        Container(
                          height: 320,
                          width: 240,
                          decoration: BoxDecoration(
                            borderRadius: BorderRadius.circular(25),
                            boxShadow: [
                              BoxShadow(
                                // ignore: deprecated_member_use
                                color: Colors.black.withOpacity(0.2),
                                blurRadius: 20,
                                offset: const Offset(0, 10),
                              ),
                            ],
                            image: DecorationImage(
                              image: AssetImage(_books[index]["image"]),
                              fit: BoxFit.cover,
                            ),
                          ),
                        ),
                        const SizedBox(height: 20),
                        Text(
                          _books[index]["title"],
                          style: const TextStyle(
                            color: Colors.white,
                            fontSize: 18,
                            fontFamily: 'BalooBhaijaan2',
                            shadows: [Shadow(color: Colors.black38, blurRadius: 4)],
                          ),
                        ),
                      ],
                    ),
                  ),
                );
              },
            );
          },
        ),
      ),
    );
  }
}