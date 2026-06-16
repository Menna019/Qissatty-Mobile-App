import 'package:flutter/material.dart';
import 'package:qissatty/Screens/settingscreen.dart';

class AboutappScreen extends StatefulWidget {
  const AboutappScreen({super.key});

  @override
  State<AboutappScreen> createState() => _AboutappScreenState();
}

class _AboutappScreenState extends State<AboutappScreen> {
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
              "حول التطبيق",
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
                  builder: (_) => SettingsPage(
                    isDarkMode: false,
                    onDarkModeChanged: (val) {},
                  ),
                ),
              );
            },
          ),
        ],
      ),
      
     body: SingleChildScrollView(
  child: Padding(
    padding: const EdgeInsets.all(16.0),
    child: Column(
      crossAxisAlignment: CrossAxisAlignment.stretch,
      children: [

        const SizedBox(height: 10),

        const Text(
          " مرحباً بكم في عالم(قصتي)🎧",
          textAlign: TextAlign.right,
          style: TextStyle(
            fontSize: 20,
            fontWeight: FontWeight.bold,
          ),
        ),

        const SizedBox(height: 12),

        const Text(
          "في زحام الشاشات والأجهزة الرقمية، تضيع أحياناً مخيلة أطفالنا الصغار"
          "من هنا وُلد تطبيق (قصتي)؛ تطبيق قصصي صوتي مبتكر، صُمم خصيصاً ليأخذ طفلك"
          "في رحلات ساحرة تفوق حدود الخيال، وتنمي مهاراته اللغوية والذهنية دون إجهاد لعينيه",
          textAlign: TextAlign.right,
          style: TextStyle(fontSize: 16, height: 1.6),
        ),

        const SizedBox(height: 20),

        const Text(
          "لماذا (قصتي)؟",
          textAlign: TextAlign.right,
          style: TextStyle(
            fontSize: 18,
            fontWeight: FontWeight.bold,
          ),
        ),

        const SizedBox(height: 10),

        const Text(
          "بديل ذكي للشاشات: نعتمد على الإبهار السمعي والمؤثرات الصوتية الجاذبة، مما يساعد الطفل على التركيز والاسترخاء وبناء الصور في خياله\n\n"
          "مغامرات وقيم: كل قصة ليست مجرد حكاية، بل رحلة تزرع القيم النبيلة وحب الاستكشاف والشجاعة\n\n"
          "أصوات دافئة وقريبة: نختار أصواتاً مريحة ومحببة للأطفال لتكون رفيقهم قبل النوم أو أثناء الهدوء\n\n"
          " بيئة آمنة 100%: محتوى منتقى بعناية مناسب لجميع الأعمار الصغيرة ويمنح راحة البال للآباء والأمهات",
          textAlign: TextAlign.right,
          style: TextStyle(fontSize: 16, height: 1.6),
        ),

        const SizedBox(height: 20),

        const Text(
          "🚀 رؤيتنا",
          textAlign: TextAlign.right,
          style: TextStyle(
            fontSize: 18,
            fontWeight: FontWeight.bold,
          ),
        ),

        const SizedBox(height: 10),

        const Text(
          "أن نعيد إحياء الحكايات بأسلوب عصري يواكب جيل اليوم، ونقدم محتوى عربي ملهم يبني عقولاً مبدعة وخيالاً لا يعرف الحدود",
          textAlign: TextAlign.right,
          style: TextStyle(fontSize: 16, height: 1.6),
        ),

        const SizedBox(height: 25),

        const Text(
          "قصتي.. حيث تبدأ كل مغامرة بكلمة، وتكتمل في خيال طفلك",
          textAlign: TextAlign.center,
          style: TextStyle(
            fontSize: 16,
            fontStyle: FontStyle.italic,
            fontFamily: "BalooBhaijaan2",
          ),
        ),

      ],
    ),
  ),
),
    );
  }
}