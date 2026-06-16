import 'package:flutter/material.dart';
import 'package:qissatty/Screens/favotitesscreen.dart';
import 'package:qissatty/Screens/homescreen.dart';
import 'package:qissatty/Screens/searchscreen.dart';
import 'package:qissatty/Widgets/custom_bottom_nav.dart';
import 'package:shared_preferences/shared_preferences.dart';
import 'dart:io';
import 'package:image_picker/image_picker.dart';

class ProfileScreen extends StatefulWidget {
   ProfileScreen({super.key});

  @override
  State<ProfileScreen> createState() => _ProfileScreenState();
}

class _ProfileScreenState extends State<ProfileScreen> {
  File? selectedImage;
  final ImagePicker picker = ImagePicker();
   void showDeleteDialog() {
    showDialog(
      context: context,
      builder: (context) {
        return AlertDialog(
          shape: RoundedRectangleBorder(
            borderRadius: BorderRadius.circular(20),
          ),
          content: const Text(
            'هل أنت متأكد من رغبتك في حذف حسابك؟',
            textAlign: TextAlign.center,
            style: TextStyle(fontSize: 18),
          ),
          actionsAlignment: MainAxisAlignment.center,
          actions: [
            TextButton(
              onPressed: () => Navigator.pop(context),
              child: const Text(
                'لا',
                style: TextStyle(color: Colors.black, fontSize: 18),
              ),
            ),
            ElevatedButton(
              style: ElevatedButton.styleFrom(
                backgroundColor: Colors.red,
                shape: RoundedRectangleBorder(
                  borderRadius: BorderRadius.circular(20),
                ),
              ),
              onPressed: () {
                Navigator.pop(context);
              },
              child: const Padding(
                padding: EdgeInsets.symmetric(horizontal: 20),
                child: Text(
                  'نعم',
                  style: TextStyle(color: Colors.white, fontSize: 18),
                ),
              ),
            ),
          ],
        );
      },
    );
  }

  String userName = '';
String userEmail = '';
String userPassword = '';
int userAge = 0;

@override
void initState() {
  super.initState();
  loadUserData();
}

Future<void> loadUserData() async {
  final prefs = await SharedPreferences.getInstance();

  setState(() {
    userName = prefs.getString('userName') ?? '';
    userEmail = prefs.getString('userEmail') ?? '';
    userPassword = prefs.getString('userPassword') ?? '';
    userAge = prefs.getInt('userAge') ?? 0;
  });
}

Future<void> pickImage() async {
  final XFile? image = await picker.pickImage(
    source: ImageSource.gallery,
  );

  if (image != null) {
    setState(() {
      selectedImage = File(image.path);
    });
  }
}

   Widget profileRow(IconData icon, String text) {
  
    return Row(
      children: [
        Expanded(
          child: Text(
            text,
            textAlign: TextAlign.right,
            style: const TextStyle(
              fontSize: 15,
              color: Colors.black87,
              fontFamily: 'BalooBhaijaan2',
            ),
          ),
        ),
        const SizedBox(width: 10),
        Icon(
          icon,
          color: Colors.grey.shade700,
          size: 28,
        ),
      ],
    );
  }

  

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: const Color(0xfff5f5f5),

  appBar: AppBar(
  automaticallyImplyLeading: false,
  backgroundColor: Colors.transparent,
  elevation: 0,

  title: const Row(
    mainAxisAlignment: MainAxisAlignment.end,
    children: [
      Text(
        "الحساب الشخصي",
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




      body: SafeArea(
        child: Column(
          children: [
            Expanded(
              child: SingleChildScrollView(
                child: Padding(
                  padding: const EdgeInsets.symmetric(horizontal: 20),
                  child: Column(
                    children: [

                    

                      const SizedBox(height: 35),

                      Stack(
                        clipBehavior: Clip.none,
                        children: [
                          Container(
                            width: 170,
                            height: 170,
                            decoration: BoxDecoration(
                              border: Border.all(
                                color: const Color(0xff53C1F9),
                                width: 10,
                              ),
                              borderRadius: BorderRadius.circular(40),
                              
                            ),
                          ),

                          Positioned(
                            bottom: -5,
                            right: -5,
                            child: InkWell(
                              onTap: ()  async {
                                await pickImage();
                              },
                            
                              borderRadius: BorderRadius.circular(50),
                              child: Container(
                                padding: const EdgeInsets.all(10),
                                decoration: const BoxDecoration(
                                  color: Color(0xffBFEAFF),
                                  shape: BoxShape.circle,
                                ),
                                child: const Icon(
                                  Icons.camera_alt_outlined,
                                  size: 30,
                                ),
                              ),
                            ),
                          ),
                        ],
                      ),

                      const SizedBox(height: 40),

                      Container(
                        width: double.infinity,
                        padding: const EdgeInsets.all(20),
                        decoration: BoxDecoration(
                          color: const Color(0xffBFEAFF),
                          borderRadius: BorderRadius.circular(20),
                        ),
                        child: Column(
                          children: [
                            Align(
                              alignment: Alignment.topLeft,
                              child: InkWell(
                                onTap: () {
                                  print('تعديل البيانات');
                                },
                                child: const Icon(
                                  Icons.edit,
                                  color: Colors.red,
                                  size: 30,
                                ),
                              ),
                            ),

                            const SizedBox(height: 15),

  profileRow(
  Icons.person_outline,
  userName,
),

profileRow(
  Icons.email_outlined,
  userEmail,
),

profileRow(
  Icons.lock_outline,
  userPassword,
),

                            const SizedBox(height: 22),

                            Row(
                              children: [
                                Expanded(
                                  child: RichText(
                                    textAlign: TextAlign.right,
                                    text: TextSpan(
                                      style: const TextStyle(
                                        fontSize: 18,
                                        color: Colors.black87,
                                      ),
                                      children: [
TextSpan(
  text: '$userAge ',
  style: const TextStyle(
    fontFamily: 'BalooBhaijaan2',
    fontSize: 15,
  ),
), 
                      
                                        
                      TextSpan(text: 'سنوات', style: TextStyle(
                                        fontFamily: 'BalooBhaijaan2',
                                        fontSize: 15,
                                      )),
                                      ],
                                    ),
                                  ),
                                ),
                                const SizedBox(width: 10),
                                Icon(Icons.calendar_month_outlined,
                                    color: Colors.grey.shade700),
                              ],
                            ),
                          ],
                        ),
                      ),

                      const SizedBox(height: 23),

                      InkWell(
                        onTap: showDeleteDialog,
                        child: Row(
                          mainAxisAlignment: MainAxisAlignment.end,
                          children: const [
                            Text(
                              'حذف حسابي',
                              style: TextStyle(
                                color: Colors.red, fontSize: 17
                                ,fontFamily: 'BalooBhaijaan2',),
                            ),
                            SizedBox(width: 5),
                            Icon(Icons.close, 
                            color: Colors.red, size: 32),
                          ],
                        ),
                      ),

                      const SizedBox(height: 18),

                      Row(
                        mainAxisAlignment: MainAxisAlignment.end,
                        children: const [
                          Text(
                            'الخروج',
                            style: TextStyle(color: Colors.red,
                             fontSize: 17, fontFamily: 'BalooBhaijaan2',),
                          ),
                          SizedBox(width: 8),
                          Icon(Icons.logout, color: Colors.red, size: 32),
                        ],
                      ),

                      const SizedBox(height: 25),
                    ],
                  ),
                ),
              ),
            ),
          ],
        ),
      ),



            /// FLOATING NAVBAR
floatingActionButtonLocation:
    FloatingActionButtonLocation.centerFloat,

floatingActionButton: CustomBottomNav(
  selectedIndex: 2,

  onProfileTap: () {
    Navigator.pushReplacement(
      context,
      MaterialPageRoute(
        builder: (_) =>  ProfileScreen(),
      ),
    );
  },

  onFavoriteTap: () {
    Navigator.pushReplacement(
      context,
      MaterialPageRoute(
        builder: (_) => const FavoritesScreen(),
      ),
    );
  },

  onHomeTap: () {},

  onSearchTap: () {
    Navigator.pushReplacement(
      context,
      MaterialPageRoute(
        builder: (_) => const SearchPage(),
      ),
    );
  },

  onSettingsTap: () {},
),
    );
  }
}
