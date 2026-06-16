import 'package:flutter/material.dart';
import 'package:qissatty/Screens/welcomscreen.dart';

class InterestsScreen extends StatefulWidget {
  const InterestsScreen({super.key});

  @override
  State<InterestsScreen> createState() => _InterestsScreenState();
}

class _InterestsScreenState extends State<InterestsScreen> {
  List<String> selectedItems = [];

  Widget buildInterestButton(String label) {
    bool isSelected = selectedItems.contains(label);
    const Color themeColor = Color(0xff4FC3F7);
    Text(label, style: const TextStyle(
    fontFamily: 'BalooBhaijaan2',
    fontSize: 16,
  ),);

    return GestureDetector(
      onTap: () {
        setState(() {
          if (isSelected) {
            selectedItems.remove(label); // إلغاء الاختيار
          } else {
            selectedItems.add(label); // تفعيل الاختيار
          }
        });
      },
      child: Container(
        padding: const EdgeInsets.symmetric(horizontal: 16, vertical: 10),
        margin: const EdgeInsets.symmetric(vertical: 6),
        decoration: BoxDecoration(
          color: isSelected ? themeColor : Colors.transparent,
          borderRadius: BorderRadius.circular(15),
          border: Border.all(
            color: themeColor,
            width: 2.2,
          ),
        ),
        child: Text(
          label,
          style: const TextStyle(
            color: Colors.white,
            fontSize: 14,
            fontFamily: 'BalooBhaijaan2',
          ),
        ),
      ),
    );
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      body: Stack(
        children: [
          Positioned.fill(
            child: Image.asset(
              "assets/Interests ar.png",
              fit: BoxFit.cover,
            ),
          ),
          Container(
  // ignore: deprecated_member_use
  color: Colors.black.withOpacity(0.4),
),
          
          SafeArea(
            child: Column(
              children: [
                const SizedBox(height: 25),
                const Text(
                  "الاهتمامات",
                  style: TextStyle(
                    fontFamily: 'BalooBhaijaan2',
                    fontSize: 30,
                    color: Colors.white,
                    
                  ),
                ),
                
                const SizedBox(height: 20),

                
                Expanded(
                  child: SingleChildScrollView(
                    child: Column(
                      children: [
                        
                        Padding(
    padding: const EdgeInsets.symmetric(horizontal: 20, vertical: 5),
                          child: Row(
                            mainAxisAlignment: MainAxisAlignment.spaceBetween,
                            children: [
                              buildInterestButton("الحيوانات والطبيعة"),
                              buildInterestButton("السحر والخيال"),
                            ],
                          ),
                        ),
                        
                        
                        buildInterestButton("مغامرات واستكشاف"),
                        
                       
                        Padding(
                          padding: const EdgeInsets.symmetric(horizontal: 20,
                          vertical: 5),
                          child: Row(
                            mainAxisAlignment: MainAxisAlignment.spaceBetween,
                            children: [
                              buildInterestButton("القيم والأخلاق"),
                              buildInterestButton("قصص مضحكة"),
                            ],
                          ),
                        ),
                        
                        buildInterestButton("العلوم والاختراعات"),
                        
                        Padding(
                          padding: const EdgeInsets.symmetric(horizontal: 20,
                          vertical: 5),
                          child: Row(
                            mainAxisAlignment: MainAxisAlignment.spaceBetween,
                            children: [
                              buildInterestButton("قصص ما قبل النوم"),
                              buildInterestButton("أعماق البحار"),
                            ],
                          ),
                        ),
                        
                        
                        buildInterestButton("التاريخ والحضارات"),
                        
                        
                        Padding(
                          padding: const EdgeInsets.symmetric(horizontal: 20,
                           vertical: 5),
                          child: Row(
                            mainAxisAlignment: MainAxisAlignment.spaceBetween,
                            children: [
                              buildInterestButton("أفراد العائلة"),
                              buildInterestButton("الألوان والأشكال"),
                            ],
                          ),
                        ),
                        
                        
                        buildInterestButton("التعلم والتعليم"),
                        
                        
                        Padding(
                          padding: const EdgeInsets.symmetric(horizontal: 20
                          , vertical: 5),
                          child: Row(
                            mainAxisAlignment: MainAxisAlignment.spaceBetween,
                            children: [
                              buildInterestButton("الفضاء والكواكب"),
                              buildInterestButton("تربية واعتناء بالنفس"),
                            ],
                          ),
                        ),
                        const SizedBox(height: 100), 
                      ],
                    ),
                  ),
                ),
              ],
            ),
          ),
          
        
          Positioned(
            bottom: 30,
            left: 0,
            right: 0,
            child: Center(
              child: GestureDetector(
                onTap: () {
                  Navigator.pushReplacement(
  context,
  MaterialPageRoute(
    builder: (context) => WelcomeScreen(
      selectedInterests: selectedItems,
    ),
  ),
);
                        },
                child: Container(
                  width: 65,
                  height: 65,
                  decoration: const BoxDecoration(
                    color: Color(0xff4FC3F7),
                    shape: BoxShape.circle,
                  ),
                  child: const Icon(
                    Icons.arrow_back,
                    color: Colors.white,
                    size: 35,
                  ),
                ),
              ),
            ),
          ),
        ],
      ),
      
    ); 
  }
 
}
