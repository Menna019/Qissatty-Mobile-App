import 'package:flutter/material.dart';
import 'package:carousel_slider/carousel_slider.dart';
import 'package:qissatty/Data/stories_data.dart';
import 'package:qissatty/Screens/animals_natrue.dart';
import 'package:qissatty/Screens/bedtime_stories_screen.dart';
import 'package:qissatty/Screens/chatbot_screen.dart';
import 'package:qissatty/Screens/favorites_manager.dart';
import 'package:qissatty/Screens/favotitesscreen.dart';
import 'package:qissatty/Screens/profilescreen.dart';
import 'package:qissatty/Screens/searchscreen.dart';
import 'package:qissatty/Screens/story_reader_screen.dart';
import 'package:qissatty/Screens/valuesEthicsStories.dart' as values_ethics;
import 'package:qissatty/Widgets/category_title.dart';
import 'package:qissatty/Widgets/custom_bottom_nav.dart';
import 'package:qissatty/Widgets/story_card.dart';

class HomeScreen extends StatefulWidget {
  final List<String> selectedInterests;

  const HomeScreen({
    super.key,
    this.selectedInterests = const [],
  });

  @override
  State<HomeScreen> createState() => _HomeScreenState();
}

class _HomeScreenState extends State<HomeScreen> {

final Map<String, List> interestData = {
  "قصص ما قبل النوم": bedtimeStories,
  "الحيوانات والطبيعة": animalStories,
  "مغامرات واستكشاف": adventureStories,
  "القيم والأخلاق": valuesEthicsStories,
  "تربية واعتناء بالنفس": educationselfcare,
};
  

  /// NAVBAR
  int selectedNavIndex = 0;

  final List<Widget> pages = [
    //const ProfileScreen(),   // 0
    const FavoritesScreen(), // 1
    const HomeScreen(selectedInterests: [],),     // 2 
    const SearchPage(),      // 3
    //const SettingsScreen(),  // 4
  ];

  /// SLIDER
  final List<Map<String, String>> sliderItems = [

    {
      "image": "assets/anotherworld.png",
      "title": "عالم آخر خلف الجدار",
    },

    {
      "image": "assets/Rema.jpg",
      "title": "ريما الرسامة الشجاعة",
    },
    {
      "image": "assets/values2.png",
     "title": "الكتكوت الأصفر وكلمة(من فضلك)",

    }

  ];

  @override
  Widget build(BuildContext context) {

    return Scaffold(

      backgroundColor: const Color(0xffFFFDF7),

appBar: PreferredSize(
    preferredSize: const Size.fromHeight(80),
    child: AppBar(
      automaticallyImplyLeading: false,
      
      elevation: 0,
      centerTitle: true,
      flexibleSpace: Container(
        decoration: const BoxDecoration(
          color: Color(0xFF56B4E3),
          borderRadius: BorderRadius.only(
            bottomLeft: Radius.circular(40),
            bottomRight: Radius.circular(40),
          ),
        ),
        child: const Center(
          child: Padding(
            padding: EdgeInsets.only(top:27),
            child: Text(
              'قِصَّتي',
              style: TextStyle(
                fontSize: 42,
                fontWeight: FontWeight.bold,
                color: Colors.white,
                fontFamily: 'PlaypenSansArabic',
              ),
            ),
          ),
        ),
      ),
    ),
  ),


      body: SafeArea(
        child: SingleChildScrollView(
          child: Column(
            crossAxisAlignment: CrossAxisAlignment.start,
            children: [
              const SizedBox(height: 5),
              /// HEADER
         

              /// TITLE
              const Padding(

                padding: EdgeInsets.symmetric(horizontal: 20),

                child: Align(

                  alignment: Alignment.centerRight,

                  child: Text(

                    "الأكثر تفضيلاً",

                    style: TextStyle(

                      fontSize: 22,

                      fontFamily: 'BalooBhaijaan2',
                    ),
                  ),
                ),
              ),

              const SizedBox(height: 15),

              /// SLIDER
              Padding(

                padding: const EdgeInsets.symmetric(horizontal: 4),

                child: CarouselSlider(

                  options: CarouselOptions(

                    height: 185,

                    autoPlay: true,

                    enlargeCenterPage: true,

                    viewportFraction: 0.88,

                    autoPlayAnimationDuration:
                    const Duration(milliseconds: 800),
                  ),

                  items: sliderItems.map((item) {

                    return Stack(
                      children: [

                        /// IMAGE
                        ClipRRect(

                          borderRadius: BorderRadius.circular(22),

                          child: Image.asset(

                            item["image"]!,

                            width: double.infinity,

                            fit: BoxFit.cover,
                          ),
                        ),

                        /// DARK OVERLAY
                        Positioned.fill(

                          child: Container(

                            decoration: BoxDecoration(

                              borderRadius: BorderRadius.circular(22),

                              // ignore: deprecated_member_use
                              color: Colors.black.withOpacity(0.32),
                            ),
                          ),
                        ),

                        /// TITLE
                        Positioned(

                          bottom: 18,
                          right: 18,

                          child: Text(

                            item["title"]!,

                            style: const TextStyle(

                              color: Colors.white,

                              fontSize: 21,

                              fontWeight: FontWeight.bold,

                              fontFamily: 'BalooBhaijaan2',
                            ),
                          ),
                        ),
                      ],
                    );

                  }).toList(),
                ),
              ),

              const SizedBox(height: 30),

           ...widget.selectedInterests.map((interest) {
  final stories = interestData[interest];

  if (stories == null) return const SizedBox.shrink();

  return Column(
    crossAxisAlignment: CrossAxisAlignment.start,
    children: [
      CategoryTitle(
  title: interest,
  onTap: () {
    if (interest == "قصص ما قبل النوم") {
      Navigator.push(
        context,
        MaterialPageRoute(
          builder: (_) => BedtimeStoriesScreen(),
        ),
      );
    } else if (interest == "قصص الحيوانات") {
      Navigator.push(
        context,
        MaterialPageRoute(
          builder: (_) => AnimalsNatureScreen(),
        ),
      );
    } else if (interest == "القيم والأخلاق") {
      Navigator.push(
        context,
        MaterialPageRoute(
          builder: (_) =>  values_ethics.ValuesScreen(),
        ),
      );
    }
  },
),
      const SizedBox(height: 16),
      SizedBox(
        height: 225,
        child: ListView.builder(
          reverse: true,
          scrollDirection: Axis.horizontal,
          padding: const EdgeInsets.symmetric(horizontal: 10),
          itemCount: stories.length > 4 ? 4 : stories.length,
          itemBuilder: (context, index) {
            return Padding(
              padding: const EdgeInsets.symmetric(horizontal: 4),
              child: GestureDetector(
                onTap: () {
                  Navigator.push(
                    context,
                    MaterialPageRoute(
                      builder: (_) => StoryReaderScreen(
                        story: stories[index],
                      ),
                    ),
                  );
                },
                child: StoryCard(
                  story: stories[index],
                  onFavorite: () {
                    setState(() {
                      FavoritesManager.toggleFavorite(stories[index]);
                    });
                  },
                ),
              ),
            );
          },
        ),
      ),
      const SizedBox(height: 20),
      
    ],
  );
}),

              /// SPACE FOR FLOATING NAVBAR
              const SizedBox(height: 120),

              
            ],

            
          ),
        ),
      ),

      

      /// FLOATING NAVBAR
floatingActionButton: SizedBox(
  width: MediaQuery.of(context).size.width,
  height: 170,
  child: Stack(
    clipBehavior: Clip.none,
    children: [

      /// ChatBot
      Positioned(
        left: 15,
        bottom: 80,
        child: GestureDetector(
          onTap: () {
            Navigator.push(
              context,
              MaterialPageRoute(
                builder: (_) => const ChatBotScreen(),
              ),
            );
          },
          child: Container(
            width: 65,
            height: 65,
            decoration: BoxDecoration(
              shape: BoxShape.circle,
              border: Border.all(
                color: Colors.white,
                width: 3,
              ),
              boxShadow: const [
                BoxShadow(
                  color: Colors.black12,
                  blurRadius: 8,
                ),
              ],
            ),
            child: ClipOval(
              child: Image.asset(
                "assets/chatbot.png",
                fit: BoxFit.cover,
              ),
            ),
          ),
        ),
      ),

      /// Floating Navbar
      Positioned(
        bottom: 0,
        left: 0,
        right: 0,
        child: CustomBottomNav(
          selectedIndex: 2,

          onProfileTap: () {
    Navigator.push(
    context,
    MaterialPageRoute(
      builder: (_) =>  ProfileScreen(),
    ),
  );
},


          onFavoriteTap: () {
          Navigator.push(
    context,
    MaterialPageRoute(
      builder: (_) => const FavoritesScreen(),
    ),
  );
},

          onHomeTap: () {
                  Navigator.push(
    context,
    MaterialPageRoute(
      builder: (_) => const HomeScreen(selectedInterests: [],),
    ),
  );
},

          onSearchTap: () {
               Navigator.push(
    context,
    MaterialPageRoute(
      builder: (_) => const SearchPage(),
    ),
  );
},

          onSettingsTap: () {
           
          },
        ),
      ),
    ],
  ),
),
    );
  }
}