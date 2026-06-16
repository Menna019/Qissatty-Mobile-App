import 'package:flutter/material.dart';
import 'package:qissatty/Screens/signinscreen.dart';

class ForgotPasswordScreen extends StatefulWidget {
  const ForgotPasswordScreen({super.key});

  @override
  State<ForgotPasswordScreen> createState() =>
      _ForgotPasswordScreenState();
}

class _ForgotPasswordScreenState
    extends State<ForgotPasswordScreen> {
   final TextEditingController passwordController =
    TextEditingController();

final TextEditingController confirmPasswordController =
    TextEditingController();

  bool hidePassword1 = true;
  bool hidePassword2 = true;
    String selectedLanguage = 'العربية';
  bool get isArabic => selectedLanguage == 'العربية';

  @override
  
  Widget build(BuildContext context) {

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
                      Text('نسيت كلمة المرور',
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
                        children: [


                          const SizedBox(height: 26),

  passwordField(
  hint: 'كلمة المرور الجديدة',
  controller: passwordController,
  hidden: hidePassword1,
  onTap: () {
    setState(() {
      hidePassword1 = !hidePassword1;
    });
  },
),

    const SizedBox(height: 14),

  passwordField(
  hint: 'تأكيد كلمة المرور',
  controller: confirmPasswordController,
  hidden: hidePassword2,
  onTap: () {
    setState(() {
      hidePassword2 = !hidePassword2;
    });
  },
),
                        ],
                      ),
                    ),

                    const SizedBox(height: 18),

                    SizedBox(
                      width: 300,
                      height: 50,

                      child: ElevatedButton(
                        onPressed: () {
                          if(passwordController.text.isEmpty||
                          confirmPasswordController.text.isEmpty){
                            ScaffoldMessenger.of(context).showSnackBar(
                              const SnackBar(
    content: Center(child: Text('يُرجى إدخال كلمة المرور الجديدة')),
                          backgroundColor: Colors.red,
                              ),
                            );
                            return;
                          } 
                          if(passwordController.text != confirmPasswordController.text){
                            ScaffoldMessenger.of(context).showSnackBar(
                              const SnackBar(
     content: Center(child: Text('تأكيد كلمة المرور غير صحيحة'),),
        backgroundColor: Colors.red,
        ),
                            );
                            return;
                          }
                          ScaffoldMessenger.of(context).showSnackBar(
    const SnackBar(
      content: Center(child: Text('تم حفظ كلمة المرور بنجاح')),
      backgroundColor: Colors.green,
    ),
  );

  Future.delayed(const Duration(seconds: 1), () {
    Navigator.pushReplacement(
      // ignore: use_build_context_synchronously
      context,MaterialPageRoute(
        builder: (context) => const SignInScreen(),
      ),
    );
  });
},

                        style: ElevatedButton.styleFrom(
                          backgroundColor:
                              const Color(0xff42C5F5),

                          shape:
                              RoundedRectangleBorder(
                            borderRadius:
                                BorderRadius.circular(
                                    30),
                          ),
                        ),

                        child: const Text(
                          'تغيير كلمة المرور',

                          style: TextStyle(
                            color: Colors.white,
                            fontFamily: 'BalooBhaijaan2',
                            fontSize: 17,
                          ),
                        ),
                      ),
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

  Widget passwordField({
  required String hint,
  required bool hidden,
  required VoidCallback onTap,
  required TextEditingController controller,
}) {
  return Container(
    height: 50,
    decoration: BoxDecoration(
      color: Colors.white,
      borderRadius: BorderRadius.circular(16),
    ),
    child: TextField(
      controller: controller,
      obscureText: hidden,
      textAlign: TextAlign.right,
      decoration: InputDecoration(
        hintText: hint,
      
        hintStyle: const TextStyle(
          color: Colors.grey,
          fontSize: 12,
          fontFamily: 'BalooBhaijaan2',
        ),
        border: InputBorder.none,
         contentPadding: const EdgeInsets.only(
    right: 16,
    left: 18,
    top: 13,
    bottom: 13,
  ),
        suffixIcon: IconButton(
          onPressed: onTap,
          icon: Icon(
            hidden
                ? Icons.visibility_off
                : Icons.visibility,
          ),
        ),
      ),
    ),
  );
}
  }