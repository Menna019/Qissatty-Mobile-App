import 'package:flutter/material.dart';
import 'package:qissatty/Screens/favorites_manager.dart';
import 'package:qissatty/Screens/homescreen.dart';
import 'package:qissatty/Screens/story_reader_screen.dart';

class FavoritesScreen extends StatefulWidget {
  const FavoritesScreen({super.key});

  @override
  State<FavoritesScreen> createState() =>
      _FavoritesScreenState();
}

class _FavoritesScreenState
    extends State<FavoritesScreen> {
  @override
  Widget build(BuildContext context) {
    return Scaffold(
    appBar: AppBar(
  automaticallyImplyLeading: false,
  backgroundColor: Colors.transparent,
  elevation: 0,
  

  title: const Row(
    mainAxisAlignment: MainAxisAlignment.end,
    children: [
      Text(
        "المفضلة",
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
      body:
          FavoritesManager.favoriteStories.isEmpty
              ? const Center(
                child: Text(
                  "لا توجد قصص في المفضلة",
                  style: TextStyle(
                    fontSize: 18,
                    fontFamily:
                        'BalooBhaijaan2',
                  ),
                ),
              )
              : ListView.builder(
                padding:
                    const EdgeInsets.all(12),
                itemCount:
                    FavoritesManager
                        .favoriteStories
                        .length,
                itemBuilder: (
                  context,
                  index,
                ) {
                  final story =
                      FavoritesManager
                          .favoriteStories[index];

                  return Card(
                    elevation: 4,
                    margin:
                        const EdgeInsets.only(
                          bottom: 12,
                        ),
                    shape: RoundedRectangleBorder(
                      borderRadius:
                          BorderRadius.circular(
                            15,
                          ),
                    ),
                    child: InkWell(
                      borderRadius:
                          BorderRadius.circular(
                            15,
                          ),
                      onTap: () {
                        Navigator.push(
                          context,
                          MaterialPageRoute(
                            builder:
                                (_) =>
                                    StoryReaderScreen(
                                      story:
                                          story,
                                    ),
                          ),
                        ).then((_) {
                          setState(() {});
                        });
                      },
                      child: Padding(
                        padding:
                            const EdgeInsets.all(
                              10,
                            ),
                        child: Row(
                          children: [
                            ClipRRect(
                              borderRadius:
                                  BorderRadius.circular(
                                    12,
                                  ),
                              child: Image.asset(
                                story.coverImage,
                                width: 90,
                                height: 90,
                                fit:
                                    BoxFit.cover,
                              ),
                            ),

                            const SizedBox(
                              width: 12,
                            ),

                            Expanded(
                              child: Text(
                                story.title,
                                style: const TextStyle(
                                  fontSize: 18,
                                  fontWeight:
                                      FontWeight
                                          .bold,
                                  fontFamily:
                                      'BalooBhaijaan2',
                                ),
                              ),
                            ),

                            IconButton(
                              onPressed: () {
                                setState(() {
                                  FavoritesManager
                                      .toggleFavorite(
                                        story,
                                      );
                                });
                              },
                              icon: const Icon(
                                Icons.favorite,
                                color:
                                    Colors.red,
                              ),
                            ),
                          ],
                        ),
                      ),
                    ),
                  );
                },
              ),
    );
  }
}