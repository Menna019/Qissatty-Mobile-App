import 'package:flutter/material.dart';

class AnimalsNatureScreen extends StatefulWidget {
  const AnimalsNatureScreen({super.key});

  @override
  State<AnimalsNatureScreen> createState() => _AnimalsNatureScreen();
}

class _AnimalsNatureScreen extends State<AnimalsNatureScreen> {
  final PageController _controller = PageController(viewportFraction: 0.65);
  int _currentPageIndex = 0;

 
  final List<Map<String, dynamic>> _books = [
    {"image": "assets/circles.PNG", "title": "دوائر", "color": const Color.fromARGB(172, 72, 55, 37)},
    {"image": "assets/tiger.jpg", "title": "صديقة النمور الصغيرة", "color": const Color.fromARGB(255, 228, 143, 6)},
    {"image": "assets/white bear.jpg", "title": "الدببة البيضاء", "color": const Color.fromARGB(255, 227, 222, 216)},
    {"image": "assets/Elephants.jpg", "title": "الفيل الصغير وأسرار الغابة", "color": const Color.fromARGB(255, 120, 85, 26)},
    {"image": "assets/sea.jpg", "title": "أسرار المحيط", "color": const Color.fromARGB(255, 170, 227, 236)},  
    {"image": "assets/g.jpg", "title": "مغامرة الزرافة والأطفال", "color": const Color.fromARGB(255, 217, 209, 99)},  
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
                            fontFamily: 'Zain-Regular',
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