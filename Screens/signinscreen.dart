import 'package:flutter/material.dart';
import 'package:flutter/services.dart';
import 'package:qissatty/Screens/forget_password.dart';
import 'package:qissatty/Screens/homescreen.dart';
import 'package:qissatty/Screens/signupscreen.dart';

class SignInScreen extends StatefulWidget {
  const SignInScreen({super.key});

  @override
  State<SignInScreen> createState() => _SignInScreenState();
}

class _SignInScreenState extends State<SignInScreen> {
  bool hidePassword = true;
 

  String selectedLanguage = 'العربية';

  final TextEditingController nameSigninController =
      TextEditingController();

  final TextEditingController emailSigninController =
      TextEditingController();

  final TextEditingController passwordSigninController =
      TextEditingController();

  int? selectedAge;

  void createAccount() {
    if (nameSigninController.text.trim().isEmpty) {
      showMessage('يرجى إدخال الاسم');
      return;
    }

    if (emailSigninController.text.trim().isEmpty) {
      showMessage('يرجى إدخال البريد الإلكتروني');
      return;
    }

    if (passwordSigninController.text.trim().isEmpty) {
      showMessage('يرجى إدخال كلمة المرور');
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
          'مرحباً بك في قصتي! تم تسجيل الدخول',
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
                image: AssetImage('assets/sign in.png'),
                
                fit: BoxFit.cover,
              ),
            ),
          ),

Container(
  // ignore: deprecated_member_use
  color: Colors.black.withOpacity(0.4),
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
                      Text('تسجيل دخول',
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

      signInField(
        hint: 'اكتب اسمك',
        controller: nameSigninController,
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

     signInField(
  hint: 'اكتب بريدك الإلكتروني',
  controller: emailSigninController,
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
          controller: passwordSigninController,
          obscureText: hidePassword,
          

          inputFormatters: [
            FilteringTextInputFormatter.allow(
              RegExp(r'[a-zA-Z0-9@#\$%\^&\*\(\)_\+\-=!.]'),
            ),
          ],

          decoration: InputDecoration(
            hintText: 'اكتب كلمة المرور',
            hintStyle: const TextStyle(
              color: Color.fromARGB(255, 204, 204, 204),
              fontSize: 13,
              fontFamily: 'BalooBhaijaan2',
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

      const SizedBox(height: 10),
      Row(
        mainAxisAlignment: MainAxisAlignment.end,
        children: [
          TextButton(
            child: const Text(
              'نسيت كلمة المرور؟',
              style: TextStyle(
                color: Color.fromARGB(255, 0, 0, 0),
                fontSize: 15,
                fontWeight: FontWeight.bold,
              ),
            ),
            onPressed:(){
              Navigator.pushReplacement(
              context,
              MaterialPageRoute(
          builder: (context) => const ForgotPasswordScreen(),
              ),
            );
            }
          ),
        ],
      )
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
                          onPressed:() {
  if (nameSigninController.text.trim().isEmpty) {
    showMessage('يرجى إدخال الاسم');
    return;
  }

  if (emailSigninController.text.trim().isEmpty) {
    showMessage('يرجى إدخال البريد الإلكتروني');
    return;
  }

  if (passwordSigninController.text.trim().isEmpty) {
    showMessage('يرجى إدخال كلمة المرور');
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
         '🎉تم تسجيل الدخول',
        textAlign: TextAlign.center,
        style: TextStyle(fontWeight: FontWeight.bold),
      ),
    ),
  );

  Navigator.pushReplacement(
    context,
    MaterialPageRoute(
      builder: (context) => const HomeScreen(),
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
                            'تسجيل دخول',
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
                                  const HomeScreen(),
                            ),
                          );
                        },
  


 child: Row(
  mainAxisAlignment: MainAxisAlignment.center,
  children: [
    Text('ليس لديك حساب؟',
      style: const TextStyle(
        color: Colors.white70,
      ),
    ),

    TextButton(
      onPressed: () {
        Navigator.push(
          context,
          MaterialPageRoute(
            builder: (context) => SignUpScreen(),
          ),
        );
      },
      child: Text(
        'أنشئ حسابًا',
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
      ),
    );
  }



  Widget signInField({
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