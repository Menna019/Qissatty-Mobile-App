import 'package:flutter/material.dart';
import 'package:qissatty/Models/story models.dart';
import 'package:audioplayers/audioplayers.dart';

class StoryReaderScreen extends StatefulWidget {
  final StoryModel story;

  const StoryReaderScreen({
    super.key,
    required this.story,
  });

  @override
  State<StoryReaderScreen> createState() => _StoryReaderScreenState();
}

class _StoryReaderScreenState extends State<StoryReaderScreen> {
  final AudioPlayer player = AudioPlayer();
  final PageController pageController = PageController();

  int currentIndex = 0;
  bool isPlaying = false;
  Duration position = Duration.zero;
  Duration duration = Duration.zero;

  @override
  void initState() {
    super.initState();

    // الاستماع لحالة تشغيل الصوت (شغال ولا واقف)
    player.onPlayerStateChanged.listen((state) {
      if (!mounted) return;
      setState(() {
        isPlaying = state == PlayerState.playing;
      });
    });

    // معرفة المدة الكلية للصوت
    player.onDurationChanged.listen((d) {
      if (!mounted) return;
      setState(() {
        duration = d;
      });
    });

    // معرفة الوقت الحالي المشغل من الصوت
    player.onPositionChanged.listen((p) {
      if (!mounted) return;
      setState(() {
        position = p;
      });
    });

    // لمحاولة تشغيل الصوت الأول عند فتح الشاشة (قد يتم حظره في الـ Web حتى يتم التفاعل)
    WidgetsBinding.instance.addPostFrameCallback((_) {
      playAudio(0);
    });
  }

  // دالة تشغيل الصوت المعدلة للـ Web والـ Assets معاً
  Future<void> playAudio(int index) async {
    try {
      if (widget.story.scenes.isEmpty || index >= widget.story.scenes.length) return;
      
      String audioPath = widget.story.scenes[index].audio;
      
      // الـ Web والنسخ الحديثة تحتاج المسار بدون كلمة assets/ في البداية عند استخدام AssetSource
      if (audioPath.startsWith('assets/')) {
        audioPath = audioPath.replaceFirst('assets/', '');
      }

      debugPrint("🔊 محاولة تشغيل الصوت من المسار: $audioPath");

      await player.stop();
      await player.setReleaseMode(ReleaseMode.stop);
      
      setState(() {
        position = Duration.zero;
        duration = Duration.zero;
      });

      await player.play(AssetSource(audioPath));
    } catch (e) {
      debugPrint("❌ خطأ في تشغيل الصوت: $e");
    }
  }

  @override
  void dispose() {
    player.dispose();
    pageController.dispose();
    super.dispose();
  }

  String formatTime(Duration d) {
    String twoDigits(int n) => n.toString().padLeft(2, '0');
    return "${twoDigits(d.inMinutes)}:${twoDigits(d.inSeconds % 60)}";
  }

  void nextScene() {
    if (currentIndex < widget.story.scenes.length - 1) {
      pageController.nextPage(
        duration: const Duration(milliseconds: 500),
        curve: Curves.easeInOut,
      );
    }
  }

  void previousScene() {
    if (currentIndex > 0) {
      pageController.previousPage(
        duration: const Duration(milliseconds: 500),
        curve: Curves.easeInOut,
      );
    }
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      extendBodyBehindAppBar: true,
      body: Stack(
        children: [
          
          PageView.builder(
            controller: pageController,
            itemCount: widget.story.scenes.length,
            onPageChanged: (index) {
              setState(() {
                currentIndex = index;
              });
              playAudio(index);
            },
            itemBuilder: (context, index) {
              final imagePath = widget.story.scenes[index].image;
              
              return Image.asset(
                imagePath,
                fit: BoxFit.cover,
                errorBuilder: (context, error, stackTrace) {
                  return Container(
                    color: Colors.grey[900],
                    child: Center(
                      child: Padding(
                        padding: const EdgeInsets.all(20.0),
                        child: Text(
                          "❌ خطأ في تحميل الصورة!\nالمسار: $imagePath\nالسبب: $error\n\nتأكدي من مطابقتها لملف pubspec.yaml",
                          textAlign: TextAlign.center,
                          style: const TextStyle(color: Colors.redAccent, fontSize: 16, fontWeight: FontWeight.bold),
                        ),
                      ),
                    ),
                  );
                },
              );
            },
          ),

          /// 2. الطبقة الثانية: تدرج ظلي (Gradient Overlay) عشان النصوص تبان
          Container(
            decoration: BoxDecoration(
              gradient: LinearGradient(
                begin: Alignment.topCenter,
                end: Alignment.bottomCenter,
                colors: [
                  Colors.black.withOpacity(0.2),
                  Colors.transparent,
                  Colors.transparent,
                  Colors.black.withOpacity(0.6),
                ],
              ),
            ),
          ),

          /// 3. الطبقة الثالثة: زر العودة العلوي
          Positioned(
            top: MediaQuery.of(context).padding.top + 10,
            right: 16, 
            child: CircleAvatar(
              backgroundColor: Colors.black.withOpacity(0.4),
              child: IconButton(
                icon: const Icon(Icons.arrow_forward, color: Colors.white), 
                onPressed: () {
                  player.stop();
                  Navigator.pop(context);
                },
              ),
            ),
          ),

          /// 4. الطبقة الرابعة: واجهة القراءة والتحكم بالصوت (أسفل الشاشة)
          Align(
            alignment: Alignment.bottomCenter,
            child: SafeArea(
              child: Padding(
                padding: const EdgeInsets.symmetric(horizontal: 20.0, vertical: 10.0),
                child: Column(
                  mainAxisSize: MainAxisSize.min,
                  children: [
                    
                    /// صندوق نص المشهد الحالي
                    if (widget.story.scenes.isNotEmpty)
                      Container(
                        width: double.infinity,
                        padding: const EdgeInsets.all(18),
                        decoration: BoxDecoration(
                          color: Colors.black.withOpacity(0.55),
                          borderRadius: BorderRadius.circular(20),
                          border: Border.all(color: Colors.white.withOpacity(0.2), width: 1),
                        ),
                        child: Text(
                          widget.story.scenes[currentIndex].text,
                          textAlign: TextAlign.center,
                          style: const TextStyle(
                            color: Colors.white,
                            fontSize: 22,
                            fontWeight: FontWeight.bold,
                            height: 1.5,
                          ),
                        ),
                      ),
                    const SizedBox(height: 20),

                    /// لوحة التحكم بالصوت والتنقل
                    Container(
                      padding: const EdgeInsets.symmetric(vertical: 12, horizontal: 16),
                      decoration: BoxDecoration(
                        color: Colors.white.withOpacity(0.92),
                        borderRadius: BorderRadius.circular(24),
                        boxShadow: [
                          BoxShadow(
                            color: Colors.black.withOpacity(0.15),
                            blurRadius: 10,
                            offset: const Offset(0, 5),
                          )
                        ],
                      ),
                      child: Column(
                        children: [
                          // الـ Slider الملون
                          SliderTheme(
                            data: SliderTheme.of(context).copyWith(
                              activeTrackColor: const Color(0xFF8B5CF6),
                              inactiveTrackColor: const Color(0xFFE2E8F0),
                              thumbColor: const Color(0xFF8B5CF6),
                              trackHeight: 6,
                              thumbShape: const RoundSliderThumbShape(enabledThumbRadius: 8),
                            ),
                            child: Slider(
                              min: 0,
                              max: duration.inSeconds.toDouble().clamp(1, 999999),
                              value: position.inSeconds
                                  .toDouble()
                                  .clamp(0, duration.inSeconds.toDouble().clamp(1, 999999)),
                              onChanged: (value) async {
                                await player.seek(Duration(seconds: value.toInt()));
                              },
                            ),
                          ),
                          
                          // العداد الزمني
                          Padding(
                            padding: const EdgeInsets.symmetric(horizontal: 10),
                            child: Row(
                              mainAxisAlignment: MainAxisAlignment.spaceBetween,
                              children: [
                                Text(formatTime(position), style: const TextStyle(color: Colors.grey, fontSize: 13)),
                                Text(formatTime(duration), style: const TextStyle(color: Colors.grey, fontSize: 13)),
                              ],
                            ),
                          ),
                          const SizedBox(height: 5),

                          // أزرار التحكم (السابق - تشغيل/إيقاف - التالي)
                          Row(
                            mainAxisAlignment: MainAxisAlignment.spaceEvenly,
                            children: [
                              IconButton(
                                icon: Icon(
                                  Icons.skip_previous_rounded,
                                  color: currentIndex > 0 ? const Color(0xFF56B4E3) : Colors.grey.shade400,
                                  size: 36,
                                ),
                                onPressed: previousScene,
                              ),
                              GestureDetector(
                                onTap: () async {
                                  if (isPlaying) {
                                    await player.pause();
                                  } else {
                                    // إذا كان الـ Web يحظر التشغيل التلقائي، هذه الضغطة ستقوم بتفعيل الصوت فوراً
                                    if (position == Duration.zero && duration == Duration.zero) {
                                      await playAudio(currentIndex);
                                    } else {
                                      await player.resume();
                                    }
                                  }
                                },
                                child: Container(
                                  height: 55,
                                  width: 55,
                                  decoration: const BoxDecoration(
                                    color: Color(0xFF56B4E3),
                                    shape: BoxShape.circle,
                                  ),
                                  child: Icon(
                                    isPlaying ? Icons.pause_rounded : Icons.play_arrow_rounded,
                                    color: Colors.white,
                                    size: 36,
                                  ),
                                ),
                              ),
                              IconButton(
                                icon: Icon(
                                  Icons.skip_next_rounded,
                                  color: currentIndex < widget.story.scenes.length - 1
                                      ? const Color(0xFF56B4E3)
                                      : Colors.grey.shade400,
                                  size: 36,
                                ),
                                onPressed: nextScene,
                              ),
                            ],
                          ),
                        ],
                      ),
                    ),
                    const SizedBox(height: 10),

                    // مؤشر الصفحات
                    Container(
                      padding: const EdgeInsets.symmetric(horizontal: 14, vertical: 4),
                      decoration: BoxDecoration(
                        color: Colors.black.withOpacity(0.4),
                        borderRadius: BorderRadius.circular(12),
                      ),
                      child: Text(
                        "${currentIndex + 1} / ${widget.story.scenes.length}",
                        style: const TextStyle(
                          color: Colors.white,
                          fontSize: 14,
                          fontWeight: FontWeight.bold,
                        ),
                      ),
                    ),
                  ],
                ),
              ),
            ),
          ),
        ],
      ),
    );
  }
}