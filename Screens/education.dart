import 'package:flutter/material.dart';

class EducationSelfcareScreen extends StatefulWidget {
  const EducationSelfcareScreen({super.key});

  @override
  State<EducationSelfcareScreen> createState() => _EducationSelfcareScreen();
}

class _EducationSelfcareScreen extends State<EducationSelfcareScreen> {
  final PageController _controller = PageController(viewportFraction: 0.65);
  int _currentPageIndex = 0;

 
  final List<Map<String, dynamic>> _books = [
    {"image": "assets/scenerabbit.png", "title": "أرنوب والجزرة المفقودة", "color": const Color.fromARGB(172, 72, 55, 37)},
    {"image": "assets/fish.png", "title": "السمكة سوسو والزعانف الصغيرة", "color": const Color(0xffFFF3E0)},
    {"image": "assets/sengab.png", "title": "السنجاب جوجو وحفلة الشاي", "color": const Color.fromARGB(112, 145, 78, 1)},
    {"image": "assets/bird.png", "title": "العصفور كوكو ووقت النوم", "color": const Color(0xffF8D7DA)},
    {"image": "assets/cat.png", "title": "القطة مشمشة والشعر الناعم", "color": const Color(0xff9FA8DA)},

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