import 'dart:async';
import 'dart:math';

import 'package:flutter/material.dart';
import 'package:qissatty/Screens/homescreen.dart';


class ChatBotScreen extends StatefulWidget {
  const ChatBotScreen({super.key});

  @override
  State<ChatBotScreen> createState() => _ChatBotScreenState();
}

class _ChatBotScreenState extends State<ChatBotScreen> {
  @override
  Widget build(BuildContext context) {
    return MaterialApp(
      debugShowCheckedModeBanner: false,
      builder: (context, child) {
        return Directionality(
          textDirection: TextDirection.rtl,
          child: child!,
        );
      },
      home: const StoryBotScreen(),
    );
  }
}

class StoryBotScreen extends StatefulWidget {
  const StoryBotScreen({super.key});

  @override
  State<StoryBotScreen> createState() => _StoryBotScreenState();
}

class _StoryBotScreenState extends State<StoryBotScreen> {
  final TextEditingController controller = TextEditingController();
  final ScrollController _scrollController = ScrollController();
  final Random random = Random();
  final List<Map<String, dynamic>> messages = [];
  
  bool isBotTyping = false; 

  List<int> availableAnimal = [];
  List<int> availableAdventure = [];
  List<int> availableSleep = [];
  List<int> availableFunny = [];

  // =========================================
  // قصص الحيوانات
  // =========================================
  List<List<String>> animalStories = [
    [
      "🐰 كان لولو يجري بسرعة في الغابة 🌳",
      "وفجأة رأى سلحفاة صغيرة 🐢",
      "قال لولو:\n— أنتِ بطيئة جدًا 😂",
      "ابتسمت السلحفاة وقالت:\n— المهم أن أصل إلى النهاية 😌",
      "قرر الاثنان إقامة سباق صغير 🏁",
      "ركض لولو بسرعة كبيرة 😍",
      "لكنه شعر بالتعب ونام تحت الشجرة 😴",
      "أما السلحفاة فاستمرت بالمشي بهدوء 👣",
      "وفي النهاية وصلت أولًا 🎉",
      "تعلم لولو أن الاستمرار أهم من السرعة 💙",
      "هل ترغب في قصة أخرى؟ 👀",
    ],
    [
      "🐻 وجد مشمش جرة عسل كبيرة 🍯",
      "وقال بسعادة:\n— سآكلها كلها 😋",
      "وفجأة ظهرت نحلة صغيرة 🐝",
      "وقالت:\n— لقد تعبنا كثيرًا لصنع هذا العسل 😢",
      "شعر مشمش بالحزن 😔",
      "ثم ساعد النحل في جمع الأزهار 🌸",
      "فرحت النحلات كثيرًا 😍",
      "وتعلم مشمش أن المشاركة أمر جميل 💛",
      "هل نكمل بطلة جديدة؟ ✨",
    ],
    [
      "🐘 كان الفيل فلفل يبكي بجوار النهر 💧",
      "سأله القرد ميمو:\n— لماذا تبكي يا فلفل؟ 🐒",
      "قال فلفل:\n— لا أستطيع التقاط التفاحة من الشجرة العالية 🍎",
      "فكر ميمو قليلاً وقال:\n— أنا سأساعدك! 💡",
      "تسلق ميمو الشجرة بسرعة 🌳",
      "ورمى التفاحة لفلفل 🍏",
      "فرح فلفل وشكر صديقه ميمو 💖",
      "التعاون يجعل الصعاب سهلة 😍",
      "هل تريد قصة حيوانات أخرى؟ 👀",
    ],
    [
      "🐱 كان القط سمسم ينظر للطيور في السماء 🕊️",
      "وقال:\n— أتمنى أن أطير مثلهم 🥺",
      "صنع سمسم أجنحة من الورق ✂️",
      "وقفز من فوق صخرة صغيرة 🪨",
      "لكنه سقط على الأرض برفق 😆",
      "ضحكت الطيور وقالت:\n— أنت قط، والقطط تركض وتقفز بمهارة! 🐈",
      "اكتشف سمسم أنه مميز بطريقته الخاصة ✨",
      "هل أعجبتك القصة؟ 👀",
    ],
    [
      "🦜 الببغاء كوكو كان يحب تقليد الأصوات 🎶",
      "سمع صوت نباح كلب، فقلده: هو هو! 🐶",
      "سمع صوت قطة، فقلده: مياو مياو! 🐱",
      "حتى جاء أسد الغابة وزأر بصوت مخيف 🦁",
      "حاول كوكو تقليده فخرج صوته مضحكاً جداً 😂",
      "ضحك الأسد ولم يغضب 😆",
      "وصار كوكو مهرج الغابة المفضل 🎪",
      "هل نحكي قصة أخرى؟ 👀",
    ],
    [
      "🦒 الزرافة زوزو كانت حزينة لأن رقبتها طويلة 😔",
      "وكانت لا تستطيع اللعب مع الأرانب في الجحور 🐰",
      "وفي يوم، علقت طائرة ورقية في أعلى شجرة 🪁",
      "حزنت الحيوانات لأنهم لم يصلوا إليها 😢",
      "مدت زوزو رقبتها الطويلة وأحضرت الطائرة بسهولة 😍",
      "صفق الجميع لزوزو شكراً لها 👏",
      "وعرفت أن اختلافها هو ميزتها 💛",
      "قصة جديدة؟ ✨",
    ],
    [
      "🐶 الكلب بودي كان يخاف من الظلام 🌙",
      "وفي ليلة، سمع صوت قطة صغيرة تبكي في الخارج 🐈",
      "شعر بالخوف لكنه أراد مساعدتها 🥺",
      "أخذ مصباحه الصغير وخرج بشجاعة 🔦",
      "ووجد القطة وأحضرها للدفء 🏡",
      "ومن يومها لم يعد يخاف الظلام أبداً 💪",
      "الشجاعة تصنع المعجزات! 😍",
      "هل ترغب في قصة أخرى؟ 👀",
    ],
    [
      "🐿️ السنجاب سوسو خبأ البندق لفصل الشتاء 🌰",
      "لكنه نسي أين خبأه! 😯",
      "أخذ يبحث تحت الأشجار وفي الحفر 🌳",
      "رأته البومة الحكيمة وقالت:\n— اتبع العلامات التي وضعتها يا سوسو 🦉",
      "تذكر سوسو أنه وضع حجارة بيضاء كعلامات 🪨",
      "ووجد طعامه أخيراً وفرح كثيراً 🎉",
      "التنظيم يسهل حياتنا 💙",
      "هل نكمل؟ ✨",
    ],
    [
      "🐸 الضفدع تيتي كان يحب الغناء بصوت عالٍ 🎶",
      "لكن صوته كان يزعج الأسماك في البركة 🐟",
      "قالت له سمكة:\n— غناؤك جميل لكنه مرتفع جداً 🙉",
      "فكر تيتي وقرر الغناء بصوت أهدأ 😌",
      "فأصبح صوته يشبه موسيقى المساء الهادئة 🌙",
      "ونامت الأسماك بسعادة 💤",
      "احترام الآخرين شيء رائع 💖",
      "قصة أخرى؟ 👀",
    ],
    [
      "🦊 الثعلب فكسو أراد أن يخدع الدجاجات 🐔",
      "فتنكر بزي طائر كبير 🦩",
      "لكن الديك الذكي لاحظ ذيله الفروي 🐓",
      "فصاح الديك بصوت عالٍ ليوقظ المزارع 👨‍🌾",
      "هرب فكسو مسرعاً ولم يعد للقرية أبداً 🏃‍♂️",
      "الذكاء يهزم المكر دائماً 💪",
      "هل نبدأ قصة جديدة؟ 👀",
    ]
  ];

  // =========================================
  // قصص المغامرات
  // =========================================
  List<List<String>> adventureStories = [
    [
      "🚀 كان زين يحب الفضاء كثيرًا ✨",
      "وفي إحدى الليالي رأى نجمة تسقط من السماء 🌠",
      "اقترب منها بحماس 😍",
      "وفجأة ظهر روبوت صغير 🤖",
      "قال الروبوت:\n— ساعدني في العودة إلى كوكبي 🥺",
      "قال زين:\n— بالطبع يا صديقي 😄",
      "وبدآ في بناء صاروخ صغير 🚀",
      "ثم انطلقا نحو السماء 🌌",
      "ووصل الروبوت إلى منزله بأمان 🪐",
      "وقال:\n— شكرًا لك يا زين 💙",
      "هل ترغب في مغامرة جديدة؟ 👀",
    ],
    [
      "🏴‍☠️ وجد عمر خريطة كنز قديمة 🗺️",
      "وكان متحمسًا جدًا 😍",
      "دخل الغابة بهدوء 🌳",
      "وفجأة سمع صوتًا غريبًا 😯",
      "لكنه لم يشعر بالخوف 💪",
      "واستمر في السير خلف الأسهم 👣",
      "وفجأة وجد صندوق كنز صغير ✨",
      "فتح الصندوق بسرعة 😄",
      "فوجد بداخله الكثير من الشوكولاتة 🍫",
      "فرح عمر كثيرًا 😂",
      "هل نبدأ مغامرة أخرى؟ 👀",
    ],
    [
      "🌲 دخلت سلمى الغابة السحرية لأول مرة 🧚‍♀️",
      "كانت الأشجار تضيء بألوان زاهية ✨",
      "قابلت أرنباً يتحدث لغة البشر 🐰",
      "وقال:\n— مرحباً بك في أرض العجائب 😍",
      "أعطاها الأرنب زهرة سحرية تمنح الأمنيات 🌸",
      "تمنت سلمى أن يسعد كل أطفال العالم 💖",
      "لمعت الزهرة وطارت في السماء 🌟",
      "كانت مغامرة لا تُنسى! هل تريد المزيد؟ 👀",
    ],
    [
      "⏱️ صنع يوسف آلة زمن في غرفته 🛠️",
      "ضغط على الزر الأحمر الكبير 🔴",
      "وفجأة وجد نفسه بين الديناصورات! 🦖",
      "كان ديناصور صغير يبكي ضائعاً عن أمه 😢",
      "أرشده يوسف للطريق باستخدام بوصلته 🧭",
      "فرحت الأم وشكرت يوسف 🦕",
      "وعاد يوسف لغرفته بسلام 🏡",
      "مغامرة جديدة؟ 👀",
    ],
    [
      "🧞‍♀️ وجدت ندى سجادة قديمة في السطح 🧶",
      "جلست عليها لتمسح الغبار عنها 🧹",
      "وفجأة ارتفعت السجادة في الهواء! ☁️",
      "طارت ندى فوق مدينتها الجميلة 🏙️",
      "ورأت السحب عن قرب والطيور تحلق بجوارها 🕊️",
      "كانت رحلة مذهلة وممتعة 😍",
      "عادت ندى وقررت إبقاء الأمر سراً ✨",
      "هل نكمل المغامرات؟ 👀",
    ],
    [
      "🌊 ارتدى كريم بدلة الغوص ونزل للبحر 🤿",
      "اكتشف مدينة كاملة تحت الماء 🧜‍♂️",
      "بيوت من المرجان وأسماك مضيئة 🐠",
      "طلب منه ملك الأسماك مساعدة في العثور على لؤلؤة مفقودة 👑",
      "بحث كريم بين الصخور ووجدها 🐚",
      "أقاموا له حفلاً كبيراً تحت الماء 🎉",
      "مغامرة رائعة أليس كذلك؟ 👀",
    ],
    [
      "🐉 تسلقت ليلى الجبل العالي 🧗‍♀️",
      "وفي القمة وجدت تنيناً صغيراً يبكي 😢",
      "كان التنين لا يعرف كيف ينفث النار 🔥",
      "أعطته ليلى فلفلاً حاراً ليأكله 🌶️",
      "عطس التنين فخرجت نار قوية وجميلة! 😍",
      "شكر التنين ليلى وطار بسعادة في السماء 🐲",
      "هل نذهب في مغامرة أخرى؟ 👀",
    ],
    [
      "⛰️ اكتشف سامي كهفاً سرياً خلف الشلال 💦",
      "كان الكهف مليئاً بالكريستال اللامع 💎",
      "لكنه سمع صوتاً يطلب المساعدة 🗣️",
      "كان عصفوراً عالقاً بين الصخور 🐦",
      "حرر سامي العصفور برفق 💖",
      "أهداه العصفور ريشة سحرية تضيء في الظلام ✨",
      "يا لها من شجاعة! قصة أخرى؟ 👀",
    ],
    [
      "🎈 طار طارق بمنطاد الهواء الساخن الملون 🌤️",
      "وصل إلى جزيرة تطفو في السماء ☁️",
      "أهل الجزيرة كانوا أقزاماً لطفاء 🧑‍🤝‍🧑",
      "لعب معهم طارق طوال اليوم ⚽",
      "وعند الغروب عاد إلى الأرض مبتسماً 😊",
      "أجمل مغامرة في السحاب! 💙",
      "هل تريد مغامرة جديدة؟ 👀",
    ],
    [
      "🛸 وجد رامي مركبة فضائية صغيرة في الحديقة 👽",
      "خرج منها كائن فضائي أخضر لطيف 👾",
      "قال الكائن:\n— لقد نفد مني الوقود ⛽",
      "أعطاه رامي عصير تفاح، فاشتغلت المركبة! 🧃",
      "ودع الكائن رامي وطار للفضاء بسرعة 🚀",
      "الصداقة تتجاوز الكواكب 😍",
      "مغامرة أخرى؟ 👀",
    ]
  ];

  // =========================================
  // قصص مضحكة
  // =========================================
  List<List<String>> funnyStories = [
    [
      "🐵 كان ميمو القرد يحمل موزة كبيرة 🍌",
      "لكن الموزة طارت من يده فجأة 😂",
      "فركض خلفها بسرعة 🏃",
      "ثم اصطدم بشجرة كبيرة 😆",
      "وسقطت الموزة فوق رأس الأسد 🦁",
      "قال الأسد بدهشة:\n— ما هذا؟ 😯",
      "فضحكت الحيوانات كلها 😂",
      "وظل ميمو يضحك بصوت عالٍ 😄",
      "هل ترغب في قصة مضحكة أخرى؟ 👀",
    ],
    [
      "🐔 ارتدت الدجاجة الصغيرة حذاءً كبيرًا 👟",
      "وحاولت المشي بسرعة 😆",
      "لكنها انزلقت فجأة 😂",
      "وسقطت داخل سلة تفاح 🍎",
      "فتطاير التفاح في كل مكان 😯",
      "ضحك الأطفال كثيرًا 😂",
      "وقالت الدجاجة:\n— الحذاء كبير جدًا 😆",
      "هل نكمل الضحك؟ 😂",
    ],
    [
      "🐄 البقرة سوسن قررت أن تتعلم الرقص 💃",
      "وقفت على قدمين وبدأت تتمايل 🎶",
      "وفجأة تعثرت في ذيلها وسقطت في الطين! 😆",
      "نظرت إليها الخراف وبدأت تضحك بصوت عالٍ 🐑",
      "وقالت سوسن:\n— حسناً، رقصة الطين هي المفضلة لدي الآن! 😂",
      "الكل ضحك في المزرعة 🚜",
      "هل تريد قصة مضحكة أخرى؟ 👀",
    ],
    [
      "🐧 البطريق طارق أراد شرب شاي ساخن في الثلج ☕",
      "كلما أحضر كوبه، تجمد الشاي وأصبح آيس كريم! 🍦",
      "حاول تدفئته بوشاح صوف أحمر 🧣",
      "لكن الكوب انزلق وتزحلق على الجليد 🧊",
      "طارق ركض خلف الكوب وهو ينزلق ويقع 😆",
      "في النهاية أكل طارق آيس كريم الشاي واستمتع 😂",
      "قصة مضحكة جديدة؟ 👀",
    ],
    [
      "🐕 الكلب روي ظل يطارد ظله طوال اليوم ☀️",
      "يدور ويدور ويدور 🔄",
      "حتى شعر بالدوار وسقط على الأرض 😵",
      "نظر إلى ظله وقال:\n— لقد فزت هذه المرة أيها الظل! 😂",
      "القطة بوسي كانت تراقب وتضحك حتى دمعت عيناها 🐈",
      "هل نضحك من جديد؟ 😂",
    ],
    [
      "🐈 القطة بوسي أدخلت رأسها في كيس ورقي 🛍️",
      "ولم تعرف كيف تخرجه! 😯",
      "بدأت تمشي في البيت وتصطدم بالأثاث 🛋️",
      "حسبها الكلب وحشاً غريباً وهرب! 🐕",
      "وعندما سقط الكيس أخيراً... 😆",
      "تظاهرت بوسي بأنها كانت تفعل ذلك عمداً بذكاء 😎",
      "يا لها من قطة مضحكة! قصة أخرى؟ 👀",
    ],
    [
      "🐘 الفيل فلفل شم زهرة قوية الرائحة 🌸",
      "أخذ شهيقاً عميقاً... عميقاً جداً... 😯",
      "ثم عطس عطسة قوية جداً! 🤧",
      "طارت خيمة السيرك في الهواء من قوة العطسة 🎪",
      "وطار معها قبعة الحارس 😂",
      "اعتذر فلفل بوجه بريء 🥺",
      "وضحك الجميع على هذا الموقف 😆",
      "قصة جديدة؟ 👀",
    ],
    [
      "🐸 الضفدع حاول القفز ليلمس القمر في المساء 🌕",
      "قفز وقفز عالياً جداً 🦘",
      "لكنه هبط في منتصف بركة طين 💦",
      "صار لونه بنياً بالكامل! 💩",
      "لم تعرفه أمه وقالت:\n— من أنت أيها الكائن البني؟ 😂",
      "قال:\n— أنا قفاز الفضاء الفاشل! 😆",
      "هل نكمل الضحك؟ 😂",
    ],
    [
      "🐻 الدب حاول ممارسة الجمباز في الغابة 🤸‍♂️",
      "تعلق بفرع شجرة ليقوم بحركة بهلوانية 🌳",
      "لكن الفرع انكسر بوزنه الثقيل 💥",
      "وسقط الدب في بحيرة البط 🦆",
      "هرب البط وهو يصرخ:\n— زلزال في البحيرة! 😂",
      "خرج الدب مبتلًا ومبتسمًا بخجل 😆",
      "المزيد من الضحك؟ 👀",
    ],
    [
      "🦆 البطة فرفوشة لبست نظارة شمسية 🕶️",
      "ومشت بثقة وكأنها نجمة سينما 🌟",
      "لكنها لم ترَ الصخرة أمامها فتعثرت 🪨",
      "وتدحرجت حتى سقطت في النهر 🌊",
      "قالت وهي تسبح:\n— كنت أريد السباحة على أي حال! 😎😂",
      "الثقة بالنفس أهم شيء! قصة مضحكة؟ 👀",
    ]
  ];

  // =========================================
  // قصص قبل النوم
  // =========================================
  List<List<String>> sleepStories = [
    [
      "🌙 نظرت ليلى إلى السماء قبل النوم ✨",
      "وكان القمر يضيء بهدوء 🌕",
      "والنجوم تلمع في السماء 🌟",
      "ابتسمت ليلى وقالت:\n— ما أجمل السماء 😍",
      "ثم استمعت إلى صوت المطر الجميل 🌧️",
      "واحتضنت لعبتها الصغيرة 🧸",
      "وأغلقت عينيها بهدوء 😴",
      "تصبح على خير 💙",
    ],
    [
      "🧸 شعر الدب الصغير بالنعاس 😴",
      "فشرب كوبًا من الحليب الدافئ 🥛",
      "ثم استمع إلى صوت الرياح الهادئة 🍃",
      "وغطته أمه بالبطانية 💖",
      "فنام بسرعة وهو مبتسم 😊",
      "أحلام سعيدة 🌙",
    ],
    [
      "⭐ النجمة الصغيرة شعرت بالتعب من اللمعان طوال الليل 🥱",
      "سألت القمر:\n— هل يمكنني أن أرتاح قليلاً؟ 🌕",
      "ابتسم القمر وغطاها بسحابة بيضاء ناعمة ☁️",
      "أغمضت النجمة عينيها ونامت بهدوء ✨",
      "لتستيقظ غداً أكثر إشراقاً 💖",
      "تصبح على خير 🌙",
    ],
    [
      "☁️ الغيمة البيضاء أرادت أن ترتاح بعد رحلة طويلة 🌬️",
      "بحثت عن مكان هادئ فوق جبل مرتفع ⛰️",
      "توقفت هناك وبدأت تنزل قطرات مطر خفيفة 🌧️",
      "صوت المطر كان مثل تهويدة لطيفة للأشجار 🌲",
      "ونامت الغيمة بسلام 😴",
      "أحلام سعيدة 💙",
    ],
    [
      "🦉 البومة الحكيمة وقفت على غصن الشجرة 🌳",
      "نظرت للغابة وهي تنام بهدوء 🌙",
      "الكل نام... العصافير والأرانب 🐰",
      "أغمضت البومة عينيها الواسعتين أخيراً 🥱",
      "ووضعت رأسها بين أجنحتها الناعمة 🪽",
      "ليلة هادئة وجميلة ✨",
      "تصبح على خير 💖",
    ],
    [
      "🌕 القمر غنى أغنية هادئة لكل الأطفال 🎶",
      "نور القمر تسلل من الشباك لغرفة يوسف 🪟",
      "مسح على شعره برفق ليطمئنه 💛",
      "يوسف احتضن وسادته الناعمة 🛌",
      "وسافر في أحلام سعيدة وجميلة ⛵",
      "تصبح على خير 🌙",
    ],
    [
      "⛵ قارب الأحلام السحري جاء لزيارة أحمد ✨",
      "ركب أحمد القارب وبحر في نهر النجوم 🌌",
      "الأسماك كانت تلمع بألوان هادئة 🐟",
      "شعر أحمد بالاسترخاء والسلام 😌",
      "أغمض عينيه وترك القارب يأخذه لعالم الأحلام 😴",
      "أحلام سعيدة 💙",
    ],
    [
      "🐈 القطة الصغيرة نامت بجوار المدفأة 🔥",
      "كانت تسمع طقطقة الخشب الدافئة 🪵",
      "أخذت تصدر صوت خرير ناعم (طحن) 🎶",
      "تمددت واسترخت تماماً 🥱",
      "غطت في نوم عميق وجميل 💤",
      "ليلة هادئة وسعيدة 🌙",
    ],
    [
      "🌲 الغابة الهادئة أطفأت كل أنوارها 🌙",
      "الرياح تهمس بين الأوراق بهدوء 🍃",
      "كل حيوان صغير نام في سريره الدافئ 🦔",
      "هدوء تام... وراحة للجميع 😌",
      "أغمض عينيك وشاركهم هذا الهدوء 😴",
      "تصبح على خير 💙",
    ],
    [
      "🐑 الطفل ماجد لم يستطع النوم 🥱",
      "قالت له أمه:\n— أغمض عينيك وعد الخراف البيضاء ☁️",
      "خروف يقفز... اثنان... ثلاثة... 🐑",
      "مع كل خروف كان ماجد يشعر بالنعاس أكثر 💤",
      "حتى غط في نوم عميق قبل الخروف العاشر 😊",
      "أحلام سعيدة 🌙",
    ]
  ];

  @override
  void initState() {
    super.initState();
    messages.add({
      "isBot": true,
      "text": "👋 مرحبًا\nأنا فيلو\nاختر نوع القصة من الأزرار بالأعلى 👇",
    });
  }

  @override
  void dispose() {
    _scrollController.dispose();
    super.dispose();
  }

  void _scrollToBottom() {
    if (_scrollController.hasClients) {
      Future.delayed(const Duration(milliseconds: 100), () {
        _scrollController.animateTo(
          _scrollController.position.maxScrollExtent + 150,
          duration: const Duration(milliseconds: 300),
          curve: Curves.easeOut,
        );
      });
    }
  }

  List<String> getUniqueStory(
      List<List<String>> categoryStories, List<int> availableIndices) {
    if (availableIndices.isEmpty) {
      availableIndices.addAll(List.generate(categoryStories.length, (i) => i));
    }
    int randomIndex = random.nextInt(availableIndices.length);
    int storyIndex = availableIndices[randomIndex];
    availableIndices.removeAt(randomIndex);
    return categoryStories[storyIndex];
  }

  Future<void> sendStory(List<String> storyParts) async {
    for (String part in storyParts) {
      setState(() {
        isBotTyping = true;
      });
      _scrollToBottom();

      await Future.delayed(const Duration(milliseconds: 1500));

      setState(() {
        isBotTyping = false;
        messages.add({
          "isBot": true,
          "text": part,
        });
      });
      _scrollToBottom();
    }
  }

  void sendMessage() {
    String text = controller.text.trim();
    if (text.isEmpty) return;

    setState(() {
      messages.add({
        "isBot": false,
        "text": text,
      });
    });

    controller.clear();
    _scrollToBottom();

    setState(() {
      isBotTyping = true;
    });
    _scrollToBottom();

    Future.delayed(
      const Duration(milliseconds: 1500),
      () {
        setState(() {
          isBotTyping = false;
          messages.add({
            "isBot": true,
            "text": "اختر نوع القصة من الأزرار بالأعلى",
          });
        });
        _scrollToBottom();
      },
    );
  }

 
  Widget buildMessage(Map<String, dynamic> message) {
    bool isBot = message["isBot"];

    if (isBot) {
      // 🌟 رسالة فيلو: تظهر على اليمين 
      return Padding(
        padding: const EdgeInsets.symmetric(horizontal: 14, vertical: 10),
        child: Row(
          mainAxisAlignment: MainAxisAlignment.start, // start في تطبيق RTL تعني البداية من اليمين
          crossAxisAlignment: CrossAxisAlignment.end,
          children: [
            const CircleAvatar(
              radius: 22,
              backgroundImage: AssetImage("assets/chatbot.png"),
            ),
            const SizedBox(width: 8),
            Flexible(
              child: Container(
                padding: const EdgeInsets.symmetric(horizontal: 20, vertical: 16),
                decoration: BoxDecoration(
                  color: Colors.white,
                  borderRadius: BorderRadius.circular(25),
                  boxShadow: [
                    BoxShadow(
                      // ignore: deprecated_member_use
                      color: Colors.black.withOpacity(0.06),
                      blurRadius: 5,
                      offset: const Offset(0, 2),
                    ),
                  ],
                ),
                child: Text(
                  message["text"],
                  style: const TextStyle(
                    fontSize: 22,
                    height: 2,
                    color: Colors.black87,
                  ),
                ),
              ),
            ),
          ],
        ),
      );
    } else {
      return Padding(
        padding: const EdgeInsets.symmetric(horizontal: 14, vertical: 10),
        child: Row(
          mainAxisAlignment: MainAxisAlignment.end,
          crossAxisAlignment: CrossAxisAlignment.end,
          children: [
            Flexible(
              child: Container(
                padding: const EdgeInsets.symmetric(horizontal: 20, vertical: 16),
                decoration: BoxDecoration(
                  color: const Color(0xff53C1F9),
                  borderRadius: BorderRadius.circular(25),
                  boxShadow: [
                    BoxShadow(
                      // ignore: deprecated_member_use
                      color: Colors.black.withOpacity(0.06),
                      blurRadius: 5,
                      offset: const Offset(0, 2),
                    ),
                  ],
                ),
                child: Text(
                  message["text"],
                  style: const TextStyle(
                    fontSize: 22,
                    height: 2,
                    color: Colors.white,
                  ),
                ),
              ),
            ),
            const SizedBox(width: 8),
            const CircleAvatar(
              radius: 22,
              backgroundImage: AssetImage("assets/download.jpg"),
            ),
          ],
        ),
      );
    }
  }

  
  Widget buildTypingIndicator() {
    return Padding(
      padding: const EdgeInsets.symmetric(horizontal: 14, vertical: 10),
      child: Row(
        mainAxisAlignment: MainAxisAlignment.start, 
        crossAxisAlignment: CrossAxisAlignment.end,
        children: [
          const CircleAvatar(
            radius: 22,
            backgroundImage: AssetImage("assets/chatbot.png"),
          ),
          const SizedBox(width: 8),
          Container(
            padding: const EdgeInsets.symmetric(horizontal: 20, vertical: 16),
            decoration: BoxDecoration(
              color: Colors.white,
              borderRadius: BorderRadius.circular(25),
              boxShadow: [
                BoxShadow(
                  // ignore: deprecated_member_use
                  color: Colors.black.withOpacity(0.06),
                  blurRadius: 5,
                  offset: const Offset(0, 2),
                ),
              ],
            ),
            child: const Row(
              mainAxisSize: MainAxisSize.min,
              children: [
                Text(
                  "فيلو يكتب...",
                  style: TextStyle(fontSize: 16, color: Colors.grey),
                ),
                SizedBox(width: 10),
                SizedBox(
                  width: 15,
                  height: 15,
                  child: CircularProgressIndicator(
                    strokeWidth: 2,
                    color: Color(0xff53C1F9),
                  ),
                ),
              ],
            ),
          ),
        ],
      ),
    );
  }

  Widget storyButton(
    String text,
    List<List<String>> categoryStories,
    List<int> availableIndices,
  ) {
    return Padding(
      padding: const EdgeInsets.symmetric(horizontal: 4),
      child: ElevatedButton(
        onPressed: () {
          if (isBotTyping) return;

          setState(() {
            messages.add({
              "isBot": false,
              "text": text,
            });
          });
          _scrollToBottom();

          List<String> newStory =
              getUniqueStory(categoryStories, availableIndices);

          sendStory(newStory);
        },
        style: ElevatedButton.styleFrom(
          backgroundColor: const Color(0xff53C1F9),
          shape: RoundedRectangleBorder(
            borderRadius: BorderRadius.circular(20),
          ),
        ),
        child: Text(
          text,
          style: const TextStyle(
            color: Colors.white,
            fontSize: 16,
          ),
        ),
      ),
    );
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: const Color(0xffF5F5F5),
 appBar: AppBar(
  automaticallyImplyLeading: false,
  backgroundColor: Colors.transparent,
  elevation: 0,
  // نضع كلاً من النص والسهم في الـ leading لضمان وجودهما في جهة البداية (اليمين)
  leadingWidth: 200, // نزيد العرض ليتمكن النص والسهم من الظهور
  leading: Row(
    children: [
      IconButton(
        icon: const Icon(
          Icons.arrow_back_ios,
          color: Colors.black,
        ),
        onPressed: () {
          Navigator.pushReplacement(
            context,
            MaterialPageRoute(
              builder: (_) => HomeScreen(),
            ),
          );
        },
      ),
      const Text(
        "دردشة فيلو",
        style: TextStyle(
          color: Colors.black,
          fontSize: 22,
          fontFamily: "BalooBhaijaan2",
        ),
      ),
    ],
  ),
),
      body: Column(
        children: [
          const SizedBox(height: 10),

          // الأزرار
          SingleChildScrollView(
            scrollDirection: Axis.horizontal,
            child: Row(
              children: [
                storyButton("قصص الحيوانات", animalStories, availableAnimal),
                storyButton("المغامرات", adventureStories, availableAdventure),
                storyButton("قبل النوم", sleepStories, availableSleep),
                storyButton("قصص مضحكة", funnyStories, availableFunny),
              ],
            ),
          ),

          const SizedBox(height: 10),

          // الرسائل
          Expanded(
            child: ListView.builder(
              controller: _scrollController,
              padding: const EdgeInsets.all(10),
              itemCount: messages.length + (isBotTyping ? 1 : 0),
              itemBuilder: (context, index) {
                if (index == messages.length && isBotTyping) {
                  return buildTypingIndicator();
                }
                return buildMessage(messages[index]);
              },
            ),
          ),

          // شريط الكتابة 
          Container(
            padding: const EdgeInsets.all(12),
            color: Colors.white,
            child: Row(
              children: [
                Expanded(
                  child: Container(
                    padding: const EdgeInsets.symmetric(horizontal: 18),
                    decoration: BoxDecoration(
                      color: const Color(0xffEEEEEE),
                      borderRadius: BorderRadius.circular(30),
                    ),
                    child: TextField(
                      controller: controller,
                      decoration: const InputDecoration(
                        border: InputBorder.none,
                        hintText: "اكتب...",
                      ),
                      enabled: !isBotTyping,
                    ),
                  ),
                ),
                const SizedBox(width: 12),
                InkWell(
                  onTap: isBotTyping ? null : sendMessage,
                  borderRadius: BorderRadius.circular(50),
                  child: Container(
                    width: 58,
                    height: 58,
                    decoration: BoxDecoration(
                      color: isBotTyping ? Colors.grey : const Color(0xff53C1F9),
                      shape: BoxShape.circle,
                    ),
                    child: const Icon(
                      Icons.send,
                      color: Colors.white,
                    ),
                  ),
                ),
              ],
            ),
          ),
        ],
      ),
    );
  }
}