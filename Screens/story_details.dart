import 'package:flutter/material.dart';
import 'package:qissatty/Models/story models.dart';
import 'package:qissatty/Screens/homescreen.dart';

class StoryDetailsScreen extends StatelessWidget {
  final StoryModel story;

  const StoryDetailsScreen({
    super.key,
    required this.story,
  });

  @override
  Widget build(BuildContext context) {

    final firstScene = story.scenes.first;
//title: Text(story.title),
    return Scaffold(
       appBar: AppBar(
  backgroundColor: Colors.transparent,
  elevation: 0,

  title: Row(
    mainAxisAlignment: MainAxisAlignment.end,
    children: [
      Text(
        story.title,
        style: const TextStyle(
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

      body: SingleChildScrollView(
        child: Column(
          children: [

            Image.asset(
              story.coverImage,
              width: double.infinity,
              height: 250,
              fit: BoxFit.cover,
            ),

            const SizedBox(height: 20),

            Text(
              story.title,
              style: const TextStyle(
                fontSize: 26,
                fontWeight: FontWeight.bold,
                fontFamily: "BalooBhaijaan2",
              ),
            ),

            const SizedBox(height: 20),

            ElevatedButton.icon(
              onPressed: () {
                // تشغيل أول صوت
              },
              icon: const Icon(Icons.play_arrow),
              label: const Text("ابدأ القصة"),
            ),

            const SizedBox(height: 20),

            Padding(
              padding: const EdgeInsets.all(20),
              child: Text(
                firstScene.text,
                textAlign: TextAlign.right,
                style: const TextStyle(
                  fontSize: 18,
                  height: 2,
                  fontFamily: "BalooBhaijaan2",
                ),
              ),
            ),
          ],
        ),
      ),
    );
  }
}