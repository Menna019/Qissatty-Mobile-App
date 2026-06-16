import 'package:flutter/material.dart';
import 'package:qissatty/Screens/interests_screen.dart';
import 'package:qissatty/Screens/signinscreen.dart';
import 'package:flutter/services.dart';
import 'package:shared_preferences/shared_preferences.dart';

class SignUpScreen extends StatefulWidget {
  const SignUpScreen({super.key});

  @override
  State<SignUpScreen> createState() => _SignUpScreenState();
}

class _SignUpScreenState extends State<SignUpScreen> {
Future<void> saveUserData() async {
  final prefs = await SharedPreferences.getInstance();

  await prefs.setString(
    'userName',
    nameController.text,
  );

  await prefs.setString(
    'userEmail',
    emailController.text,
  );

  await prefs.setString(
    'userPassword',
    passwordController.text,
  );

  await prefs.setInt(
    'userAge',
    selectedAge ?? 0,
  );
}


  bool hidePassword = true;

  String selectedLanguage = 'العربية';

  final TextEditingController nameController =
      TextEditingController();

  final TextEditingController emailController =
      TextEditingController();

  final TextEditingController passwordController =
      TextEditingController();

  int? selectedAge;

  void createAccount() {
    if (nameController.text.trim().isEmpty) {
      showMessage('يرجى إدخال الاسم');
      return;
    }

    if (emailController.text.trim().isEmpty) {
      showMessage('يرجى إدخال البريد الإلكتروني');
      return;
    }

    if (passwordController.text.trim().isEmpty) {
      showMessage('يرجى إدخال كلمة المرور');
      return;
    }

    if (selectedAge == null) {
      showMessage('يرجى اختيار العمر');
      return;
    }

    ScaffoldMessenger.of(context).showSnackBar(
      SnackBar(
        backgroundColor: Colors.green,
        behavior: SnackBarBehavior.floating,
        shape: RoundedRectangleBorder(
          borderRadius: BorderRadius.circular(15),
        ),
        content: const Text(
          '🎉 مرحباً بك في قصتي! تم إنشاء حسابك بنجاح',
          textAlign: TextAlign.center,
          style: TextStyle(
            fontWeight: FontWeight.bold,
          ),
        ),
      ),
    );
  }

  void showMessage(String text) {
    ScaffoldMessenger.of(context).showSnackBar(
      SnackBar(
        backgroundColor: Colors.red,
        behavior: SnackBarBehavior.floating,
        content: Text(
          text,
          textAlign: TextAlign.center,
        ),
      ),
    );
  }

  @override
  Widget build(BuildContext context) {
    bool isArabic = selectedLanguage == 'العربية';

    return Scaffold(
      body: Stack(
        children: [
          Container(
            width: double.infinity,
            height: double.infinity,
            decoration: const BoxDecoration(
              image: DecorationImage(
                image: AssetImage('assets/signup.png'),
                fit: BoxFit.cover,
              ),
            ),
          ),
Container(
  // ignore: deprecated_member_use
  color: Colors.black.withOpacity(0.4),
),
          

          SafeArea(
            child: Padding(
              padding: const EdgeInsets.only(
                top: 18,
                left: 18,
              ),
              child: Align(
                alignment: Alignment.topLeft,
                child: PopupMenuButton<String>(
                  icon: const Icon(
                    Icons.language,
                    color: Colors.white,
                    size: 28,
                  ),
                  onSelected: (value) {
                    setState(() {
                      selectedLanguage = value;
                    });
                  },
                  itemBuilder: (context) => const [
                    PopupMenuItem(
                      value: 'العربية',
                      child: Text('العربية'),
                    ),
                    PopupMenuItem(
                      value: 'English',
                      child: Text('English'),
                    ),
                  ],
                ),
              ),
            ),
          ),

          SafeArea(
            child: Center(
              child: SingleChildScrollView(
                child: Directionality(
                  textDirection: isArabic
                      ? TextDirection.rtl
                      : TextDirection.ltr,
                  child: Column(
                    children: [
                      Text(
                        isArabic
                            ? 'إنشاء حساب'
                            : 'Create Account',
                        style: const TextStyle(
                          color: Colors.white,
                          fontFamily:'BalooBhaijaan2',
                          fontSize: 25,
                        ),
                      ),

                      const SizedBox(height: 20),

                     Container(
  width: MediaQuery.of(context).size.width * 0.88,
  padding: const EdgeInsets.all(20),
  decoration: BoxDecoration(
    // ignore: deprecated_member_use
    color: const Color(0xffD7F1FF).withOpacity(0.85),
    borderRadius: BorderRadius.circular(30),
  ),
  child: Column(
    crossAxisAlignment: CrossAxisAlignment.stretch,
    children: [

      const Align(
        alignment: Alignment.centerRight,
        child: Text(
          'الاسم',
          style: TextStyle(
            fontSize: 18,
            fontFamily: 'BalooBhaijaan2',
          ),
        ),
      ),

      const SizedBox(height: 8),

      signUpField(
        hint: 'اكتب اسمك',
        controller: nameController,
        color: Colors.white,
        hintStyle: const TextStyle(
          color: Color.fromARGB(255, 204, 204, 204),
          fontSize: 13,
          fontFamily: 'BalooBhaijaan2',
        ),
        inputFormatters: [
          FilteringTextInputFormatter.allow(
            RegExp(r'[\u0600-\u06FF\s]'),
          ),
        ],
      ),

      const SizedBox(height: 18),

      const Align(
        alignment: Alignment.centerRight,
        child: Text(
          'البريد الإلكتروني',
          style: TextStyle(
            fontSize: 18,
            fontFamily: 'BalooBhaijaan2',
          ),
        ),
      ),

      const SizedBox(height: 8),

     signUpField(
  hint: 'اكتب بريدك الإلكتروني',
  controller: emailController,
  color: Colors.white,
  hintStyle: const TextStyle(
    color: Color.fromARGB(255, 204, 204, 204),
    fontSize: 13,
    fontFamily: 'BalooBhaijaan2',
    
  ),
   inputFormatters: [
    FilteringTextInputFormatter.allow(
      RegExp(r'[a-zA-Z0-9@._\-]'),
    ),
  ],
 
),

      const SizedBox(height: 18),

      const Align(
        alignment: Alignment.centerRight,
        child: Text(
          'كلمة المرور',
          style: TextStyle(
            fontSize: 18,
            fontFamily: 'BalooBhaijaan2',
          ),
        ),
      ),

      const SizedBox(height: 8),

      Container(
        height: 50,
        decoration: BoxDecoration(
          color: Colors.white,
          borderRadius: BorderRadius.circular(12),
        ),
        child: TextField(
          controller: passwordController,
          obscureText: hidePassword,
          

          inputFormatters: [
            FilteringTextInputFormatter.allow(
              RegExp(r'[a-zA-Z0-9@#\$%\^&\*\(\)_\+\-=!.]'),
            ),
          ],

          decoration: InputDecoration(
            hintText: 'أنشئ كلمة مرور',
            hintStyle: const TextStyle(
              color: Color.fromARGB(255, 204, 204, 204),
              fontSize: 13,
              fontFamily: 'Zain-Regular',
            ),

            border: InputBorder.none,

            suffixIcon: IconButton(
              onPressed: () {
                setState(() {
                  hidePassword = !hidePassword;
                });
              },
              icon: Icon(
                hidePassword
                    ? Icons.visibility_off
                    : Icons.visibility,
              ),
            ),

            contentPadding: const EdgeInsets.symmetric(
              horizontal: 16,
              vertical: 14,
            ),
          ),
        ),
      ),

      const SizedBox(height: 18),

      const Align(
        alignment: Alignment.centerRight,
        child: Text(
          'السن',
          style: TextStyle(
            fontSize: 18,
            fontFamily: 'BalooBhaijaan2',
          ),
        ),
      ),

      const SizedBox(height: 8),

      Container(
        height: 50,
        padding: const EdgeInsets.symmetric(horizontal: 12),
        decoration: BoxDecoration(
          color: Colors.white,
          borderRadius: BorderRadius.circular(12),
        ),
        child: DropdownButtonHideUnderline(
          child: DropdownButton<int>(
            value: selectedAge,
            isExpanded: true,
            hint: const Align(
              alignment: Alignment.centerRight,
              child: Text('اختر سنك',
                  style: TextStyle(
                    color: Color.fromARGB(255, 204, 204, 204),
                    fontSize: 13,
                    fontFamily: 'BalooBhaijaan2',
                  )),
            ),

            items: List.generate(
              7,
              (index) {
                int age = index + 2;

                return DropdownMenuItem(
                  value: age,
                  child: Text('$age'),
                );
              },
            ),

            onChanged: (value) {
              setState(() {
                selectedAge = value;
              });
            },
          ),
        ),
      ),
    ],
  ),
),

                      const SizedBox(height: 25),

                      SizedBox(
                        width:
                            MediaQuery.of(context)
                                    .size
                                    .width *
                                0.72,
                        height: 55,
                        child: ElevatedButton(
                          onPressed: () async {
  if (nameController.text.trim().isEmpty) {
    showMessage('يرجى إدخال الاسم');
    return;
  }

  if (emailController.text.trim().isEmpty) {
    showMessage('يرجى إدخال البريد الإلكتروني');
    return;
  }

  if (passwordController.text.trim().isEmpty) {
    showMessage('يرجى إدخال كلمة المرور');
    return;
  }

  if (selectedAge == null) {
    showMessage('يرجى اختيار العمر');
    return;
  }

  await saveUserData();

  Navigator.pushReplacement(
    // ignore: use_build_context_synchronously
    context,
    MaterialPageRoute(
      builder: (context) => const InterestsScreen(),
    ),
  );
},
                          style:
                              ElevatedButton
                                  .styleFrom(
                            backgroundColor:
                                const Color(0xFF4FC3F7),
                            shape:
                                RoundedRectangleBorder(
                              borderRadius:
                                  BorderRadius
                                      .circular(30),
                            ),
                          ),
                          child: Text(
                            'إنشاء حساب',
                            style:
                                const TextStyle(
                              color:
                                  Colors.white,
                                  fontFamily:'BalooBhaijaan2',
                              fontSize: 18,
                              fontWeight:
                                  FontWeight
                                      .bold,
                            ),
                          ),
                        ),
                      ),

                      const SizedBox(height: 15 ),
                      GestureDetector(
                        onTap: () {
                          Navigator.pushReplacement(
                            context,
                            MaterialPageRoute(
                              builder: (context) =>
                                  const InterestsScreen(),
                            ),
                          );
                        },

                     
                        child: Row(
  mainAxisAlignment: MainAxisAlignment.center,
  children: [
    Text('لديك حساب بالفعل؟',
      style: const TextStyle(
        color: Colors.white70,
      ),
    ),

    TextButton(
      onPressed: () {
        Navigator.push(
          context,
          MaterialPageRoute(
            builder: (context) => SignInScreen(),
          ),
        );
      },
      child: Text(
        'سجل دخول',
        style: const TextStyle(
          color: Color(0xFF4FC3F7),
          fontSize: 18,
          fontWeight: FontWeight.bold,
        ),
      ),
    ),
  ],
)
                      ),
                   
                  
                   ],
                ),
              ),
            ),
          ),
        
      ),
        ],
      )
    );
  }



  Widget signUpField({
  required String hint,
  required TextEditingController controller,
  Color? color,
  TextStyle? hintStyle,
  List<TextInputFormatter>? inputFormatters,
}) {
  return Container(
    height: 50,
    decoration: BoxDecoration(
      color: color ?? Colors.white,
      borderRadius: BorderRadius.circular(16),
    ),
    child: TextField(
      controller: controller,
      textAlign: TextAlign.right,
      inputFormatters: inputFormatters,
      decoration: InputDecoration(
        hintText: hint,
        hintStyle: hintStyle ??
            const TextStyle(
              color: Color.fromARGB(255, 204, 204, 204),
            ),
        border: InputBorder.none,
        contentPadding: const EdgeInsets.symmetric(
          horizontal: 16,
          vertical: 13,
        ),
      ),
    ),
  );
}
}
