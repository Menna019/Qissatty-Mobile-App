import 'package:flutter/material.dart';
import 'package:qissatty/Models/story%20models.dart';

class StoryCard extends StatefulWidget {
  final StoryModel story;
  final VoidCallback onFavorite;

  const StoryCard({
    super.key,
    required this.story,
    required this.onFavorite,
  });

  @override
  State<StoryCard> createState() => _StoryCardState();
}

class _StoryCardState extends State<StoryCard> {
  late final VoidCallback onFavorite;
  @override
  Widget build(BuildContext context) {
    return Container(
      width: 120,
      margin: const EdgeInsets.symmetric(horizontal: 6),
      child: Column(
        children: [
          Stack(
            children: [
              ClipRRect(
                borderRadius: BorderRadius.circular(18),
                child: Image.asset(
                  widget.story. coverImage,
                  height: 160,
                  width: 120,
                  fit: BoxFit.cover,
                ),
              ),

             Positioned(
  left: 77,
  child: IconButton(
    onPressed: widget.onFavorite,
    icon: Icon(
      widget.story.isFavorite
          ? Icons.favorite
          : Icons.favorite_border,
      color: Colors.red,
    ),
  ),
),
            ],
          ),

          const SizedBox(height: 8),

          Text(
            widget.story.title,
            textAlign: TextAlign.center,
            style: const TextStyle(
              color: Colors.black87,
              fontSize: 11,
              fontFamily: 'BalooBhaijaan2',
            ),
          ),
        ],
      ),
    );
  }
}