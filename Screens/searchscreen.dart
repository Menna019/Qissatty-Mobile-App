import 'package:flutter/material.dart';
import 'package:qissatty/Data/stories_data.dart' show allStories;
import 'package:qissatty/Models/story models.dart';
import 'package:qissatty/Screens/homescreen.dart';

class SearchPage extends StatefulWidget {
  const SearchPage({super.key});

  @override
  State<SearchPage> createState() => _SearchPageState();
}

class _SearchPageState extends State<SearchPage> {
 
  
  List<StoryModel> displayedStories = [];


  @override
  void initState() {
  super.initState();
  displayedStories = List<StoryModel>.from(allStories);
}

  void filterSearch(String query) {
    setState(() {
      if (query.isEmpty) {
        displayedStories = List<StoryModel>.from(allStories);
      } else {
        displayedStories = allStories
            .where((story) => (story).title.contains(query))
            .cast<StoryModel>()
            .toList();
      }
    });
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: const Color(0xffF1EFE9),
      appBar: AppBar(
  backgroundColor: Colors.transparent,
  elevation: 0,
  

  title: const Row(
    mainAxisAlignment: MainAxisAlignment.end,
    children: [
      Text(
        "البحث",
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
          padding: const EdgeInsets.symmetric(horizontal: 16.0),
          child: Column(
            crossAxisAlignment: CrossAxisAlignment.start,
            children: [
              const SizedBox(height: 8),
              Container(
                decoration: BoxDecoration(
                  color: Colors.white,
                  borderRadius: BorderRadius.circular(30),
                  boxShadow: [
                    BoxShadow(
                      // ignore: deprecated_member_use
                      color: Colors.black.withOpacity(0.05),
                      blurRadius: 10,
                      offset: const Offset(0, 4),
                    ),
                  ],
                ),
                child: TextField(
                  onChanged: (value) => filterSearch(value),
                  decoration: const InputDecoration(

                    hintText: "اكتب اسم القصة التي تبحث عنها....",
                    hintStyle: TextStyle(
                      fontFamily: 'BalooBhaijaan2',
                      color: Color.fromARGB(255, 198, 198, 198), 
                      fontSize: 11),
  suffixIcon: Icon(Icons.search, color: Colors.black54),
   border: InputBorder.none,
      contentPadding: EdgeInsets.symmetric(vertical: 14, horizontal: 15),
                  ),
                ),
              ),
              const SizedBox(height: 24),
              const Padding(
                padding: EdgeInsets.only(right: 4.0),
                child: Text(
                  "القصص",
                  style: TextStyle(
                    color: Colors.black87,
                    fontSize: 18,
                    fontWeight: FontWeight.bold,
                  ),
                ),
              ),
              const SizedBox(height: 16),
              Expanded(
                child: displayedStories.isEmpty
                    ? const Center(
                        child: Text(
                          "لم نجد قصة بهذا الاسم! جرب كلمة أخرى 🔍",
                          style: TextStyle(fontSize: 16, color: Colors.grey, fontWeight: FontWeight.bold),
                        ),
                      )
                    : GridView.builder(
                        gridDelegate: const SliverGridDelegateWithFixedCrossAxisCount(
                          crossAxisCount: 2,
                          crossAxisSpacing: 16,
                          mainAxisSpacing: 16,
                          childAspectRatio: 0.68, 
                        ),
                        itemCount: displayedStories.length,
                        itemBuilder: (context, index) {
                          return Column(
                            crossAxisAlignment: CrossAxisAlignment.start,
                            children: [
                              Expanded(
                                child: Stack(
                                  children: [
                                    Container(
                                      decoration: BoxDecoration(
                                        color: const Color(0xffE2DFD2),
                                        borderRadius: BorderRadius.circular(16),
                                      ),
                                      child: ClipRRect(
                                        borderRadius: BorderRadius.circular(16),
                                        child: Image.asset(
                                          displayedStories[index]. coverImage,
                                          fit: BoxFit.cover,
                                          width: double.infinity,
                                          height: double.infinity,
                                          errorBuilder: (context, error, stackTrace) {
                                            return const Center(
                                              child: Column(
                                                mainAxisAlignment: MainAxisAlignment.center,
                                                children: [
                                                  Icon(Icons.book_rounded, size: 50, color: Colors.grey),
                                                  SizedBox(height: 4),
                                                  Text("جاري التحميل...", style: TextStyle(fontSize: 12, color: Colors.grey)),
                                                ],
                                              ),
                                            );
                                          },
                                        ),
                                      ),
                                    ),
                                    const Positioned(
                                      top: 10,
                                      left: 10,
                                      child: Icon(
                                        Icons.favorite_border,
                                        color: Colors.red,
                                        size: 26,
                                      ),
                                    ),
                                  ],
                                ),
                              ),
                              const SizedBox(height: 8),
                              Padding(
                                padding: const EdgeInsets.only(right: 4.0),
                                child: Text(
                                  displayedStories[index].title,
                                  maxLines: 2, 
                                  overflow: TextOverflow.ellipsis,
                                  style: const TextStyle(
                                    color: Colors.black87,
                                    fontSize: 13, 
                                    fontFamily: 'BalooBhaijaan2',
                                  ),
                                ),
                              ),
                            ],
                          );
                        },
                      ),
              ),
            ],
          ),
        ),
      ),
    );
  }
}