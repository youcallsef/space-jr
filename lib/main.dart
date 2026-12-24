// ============================================================================
//  SPACE LANDING  —  لعبة هبوط المركبات الفضائية
//  ملف واحد كامل. Flutter 3.47.x  /  Dart 3.x
//  كل الرسومات مرسومة بالكود (مفيش أي صور أو أصول).
// ============================================================================
import 'dart:async';
import 'dart:convert';
import 'dart:math' as math;
import 'dart:typed_data';

import 'package:flutter/material.dart';
import 'package:flutter/scheduler.dart';
import 'package:flutter/services.dart';
import 'package:shared_preferences/shared_preferences.dart';
import 'package:audioplayers/audioplayers.dart';

// ---------------------------------------------------------------------------
//  الألوان الأساسية (لغة التصميم: كحلي غامق + رسم مسطح + جلو ناعم)
// ---------------------------------------------------------------------------
class P {
  static const navy = Color(0xFF070B1A);
  static const navy2 = Color(0xFF0C1329);
  static const card = Color(0xFF141D38);
  static const card2 = Color(0xFF1B2549);
  static const line = Color(0xFF2B3A66);
  static const ink = Color(0xFFE9F0FF);
  static const dim = Color(0xFF93A3C9);
  static const cyan = Color(0xFF63E0FF);
  static const gold = Color(0xFFFFC65C);
  static const green = Color(0xFF4FE39A);
  static const red = Color(0xFFFF6B6B);
  static const violet = Color(0xFF9B8CFF);
  static const orange = Color(0xFFFF9A4D);
}

// ---------------------------------------------------------------------------
//  الترجمة (عربي افتراضي + إنجليزي من الإعدادات)
// ---------------------------------------------------------------------------
class L {
  static const Map<String, String> _ar = {
    'app': 'هبوط فضائي',
    'play': 'إلعب',
    'settings': 'الإعدادات',
    'shop': 'شراء سفن وبدل فضائية',
    'back': 'رجوع',
    'coins': 'كوينز',
    'score': 'سكور',
    'planets': 'الكواكب',
    'moons': 'الأقمار',
    'exo': 'كواكب برّه مجموعتنا الشمسية',
    'rockets': 'الصواريخ',
    'suits': 'البدل',
    'buy': 'إشترى',
    'owned': 'متلكها',
    'use': 'إستخدم',
    'selected': 'مختار',
    'price': 'السعر',
    'insufficient': 'معاكش كفاية',
    'introTitle': 'قبل ما تنزل',
    'introBody':
        'إنت على محطة الفضاء الدولية، والمركبة تحت منك.\nكل عالم له جاذبيته وهواه وحرارته الحقيقية.\nنزّل بالراحة، خلّي بالك من الحرارة والوقود، وإوعى تنزل بسرعة.\nبعد ما تهبط، إطلع حط العلم.',
    'start': 'يلا بينا',
    'chooseDest': 'إختار وجهتك',
    'chooseTime': 'وقت النزول',
    'day': 'نهار',
    'night': 'ليل',
    'sunset': 'غروب',
    'dayD': 'نهار: سخن، رؤية عالية',
    'nightD': 'ليل: برد شديد، رؤية ضعيفة',
    'sunsetD': 'غروب: معتدل، رؤية متوسطة',
    'launch': 'إبدأ النزول',
    'pause': 'إيقاف',
    'resume': 'كمل',
    'restart': 'من الأول',
    'menu': 'القائمة',
    'fuel': 'وقود',
    'heat': 'حرارة',
    'speed': 'السرعة',
    'altitude': 'المسافة للسطح',
    'tilt': 'الميل',
    'landed': 'هبطت!',
    'plantFlag': 'اطلع حط العلم',
    'flagPlanted': 'العلم ثابت',
    'win': 'مهمة ناجحة',
    'fail': 'المهمة فشلت',
    'failSpeed': 'نزلت بسرعة زيادة',
    'failTilt': 'المركبة كانت مايلة',
    'failFuel': 'الوقود خلص',
    'failHeat': 'الحرارة كانت عالية زيادة',
    'failDrift': 'كان فيه إنحراف كبير',
    'failSurface': 'الغلاف الجوي سحق المركبة',
    'failSuit': 'البدلة مشيت على الآخر',
    'coinsEarned': 'كوينز كسبتها',
    'scoreEarned': 'سكور كسبته',
    'retry': 'حاول تاني',
    'reset': 'مسح التقدّم',
    'resetQ': 'هتمسح كل التقدّم: الكوينز، السكور، الصواريخ والبدل. متأكد؟',
    'yes': 'أيوة',
    'no': 'لأ',
    'language': 'اللغة',
    'arabic': 'عربي',
    'english': 'English',
    'realism': 'مستوى الواقعية',
    'realistic': 'واقعي',
    'balanced': 'متوازن',
    'easy': 'مسامح',
    'realisticD': 'أرقام حقيقية وصعبة',
    'balancedD': 'أرقام حقيقية بهامش بسيط',
    'easyD': 'أرقام حقيقية ومسامحة أكتر',
    'music': 'الموسيقى',
    'sound': 'المؤثرات',
    'haptics': 'الإهتزاز',
    'on': 'شغال',
    'off': 'مقفول',
    'bestScore': 'أحسن سكور',
    'landings': 'مرات الهبوط',
    'never': 'ولا مرة',
    'noSurface': 'مفيش سطح',
    'challenge': 'تحدي',
    'noSurfaceHint': 'كوكب غازي/جليدي — إنزل لعمق معيّن قبل ما الضغط يسحقك',
    'depthGoal': 'العمق المطلوب',
    'depth': 'العمق',
    'gravity': 'الجاذبية',
    'pressure': 'الضغط',
    'temp': 'الحرارة',
    'radiation': 'الإشعاع',
    'thrust': 'الدفع',
    'heatTol': 'تحمّل الحرارة',
    'thermal': 'حراري',
    'pressRate': 'ضغط',
    'radRate': 'إشعاع',
    'oxygen': 'أكسجين',
    'left': 'شمال',
    'right': 'يمين',
    'jump': 'نطة',
    'suitSystems': 'أنظمة البدلة',
    'evа': 'خارج المركبة',
    'evaHint': 'وصل العلم وحطه',
    'go': 'روح',
    'tapToContinue': 'دوس تكمل',
    'selectedRocket': 'الصاروخ',
    'selectedSuit': 'البدلة',
    'change': 'غيّر',
    'close': 'قفل',
    'stats': 'الأرقام',
    'landingMethod': 'طريقة الهبوط',
    'scoreNow': 'سكور',
    'coinsNow': 'كوينز',
    'noFuel': 'الوقود خلص',
    'totalTime': 'وقت النزول',
    'hint': 'إسحب بإيدك اليمين للميل — دوس بإيدك الشمال للمحرك',
    'engine': 'محرك',
  };

  static const Map<String, String> _en = {
    'app': 'Space Landing',
    'play': 'Play',
    'settings': 'Settings',
    'shop': 'Ships & Suits Shop',
    'back': 'Back',
    'coins': 'Coins',
    'score': 'Score',
    'planets': 'Planets',
    'moons': 'Moons',
    'exo': 'Beyond Our Solar System',
    'rockets': 'Rockets',
    'suits': 'Suits',
    'buy': 'Buy',
    'owned': 'Owned',
    'use': 'Use',
    'selected': 'Selected',
    'price': 'Price',
    'insufficient': 'Not enough',
    'introTitle': 'Before You Descend',
    'introBody':
        'You are on the ISS and your ship is below you.\nEvery world has its real gravity, air and heat.\nGo down gently, watch the heat and the fuel, never hit hard.\nAfter you land, go out and plant the flag.',
    'start': 'Let\'s go',
    'chooseDest': 'Pick a destination',
    'chooseTime': 'Time of descent',
    'day': 'Day',
    'night': 'Night',
    'sunset': 'Sunset',
    'dayD': 'Day: hot, best visibility',
    'nightD': 'Night: freezing, poor visibility',
    'sunsetD': 'Sunset: mild, medium visibility',
    'launch': 'Start descent',
    'pause': 'Pause',
    'resume': 'Resume',
    'restart': 'Restart',
    'menu': 'Menu',
    'fuel': 'Fuel',
    'heat': 'Heat',
    'speed': 'Speed',
    'altitude': 'Distance to surface',
    'tilt': 'Tilt',
    'landed': 'Touchdown!',
    'plantFlag': 'Go plant the flag',
    'flagPlanted': 'Flag planted',
    'win': 'Mission complete',
    'fail': 'Mission failed',
    'failSpeed': 'You came in too fast',
    'failTilt': 'The ship was tilted',
    'failFuel': 'Out of fuel',
    'failHeat': 'Overheated',
    'failDrift': 'Too much drift',
    'failSurface': 'The atmosphere crushed the ship',
    'failSuit': 'The suit ran out',
    'coinsEarned': 'Coins earned',
    'scoreEarned': 'Score earned',
    'retry': 'Try again',
    'reset': 'Reset progress',
    'resetQ': 'This erases coins, score, rockets and suits. Sure?',
    'yes': 'Yes',
    'no': 'No',
    'language': 'Language',
    'arabic': 'عربي',
    'english': 'English',
    'realism': 'Realism level',
    'realistic': 'Realistic',
    'balanced': 'Balanced',
    'easy': 'Forgiving',
    'realisticD': 'True numbers, hard',
    'balancedD': 'True numbers, small margin',
    'easyD': 'True numbers, more forgiving',
    'music': 'Music',
    'sound': 'Sound FX',
    'haptics': 'Haptics',
    'on': 'On',
    'off': 'Off',
    'bestScore': 'Best score',
    'landings': 'Landings',
    'never': 'Never',
    'noSurface': 'No surface',
    'challenge': 'Challenge',
    'noSurfaceHint': 'Gas/ice giant: reach the target depth before pressure crushes you',
    'depthGoal': 'Target depth',
    'depth': 'Depth',
    'gravity': 'Gravity',
    'pressure': 'Pressure',
    'temp': 'Temp',
    'radiation': 'Radiation',
    'thrust': 'Thrust',
    'heatTol': 'Heat tolerance',
    'thermal': 'Thermal',
    'pressRate': 'Pressure',
    'radRate': 'Radiation',
    'oxygen': 'Oxygen',
    'left': 'Left',
    'right': 'Right',
    'jump': 'Jump',
    'suitSystems': 'Suit systems',
    'evа': 'EVA',
    'evaHint': 'Reach the flag spot and plant it',
    'go': 'Go',
    'tapToContinue': 'Tap to continue',
    'selectedRocket': 'Rocket',
    'selectedSuit': 'Suit',
    'change': 'Change',
    'close': 'Close',
    'stats': 'Stats',
    'landingMethod': 'Landing method',
    'scoreNow': 'Score',
    'coinsNow': 'Coins',
    'noFuel': 'Out of fuel',
    'totalTime': 'Descent time',
    'hint': 'Drag with your right thumb to tilt — hold the left button for the engine',
    'engine': 'Engine',
  };

  static String t(String k) => Save.i.ar ? (_ar[k] ?? k) : (_en[k] ?? k);
}

// ---------------------------------------------------------------------------
//  الحفظ والتقدّم
// ---------------------------------------------------------------------------
class Save extends ChangeNotifier {
  static final Save i = Save._();
  Save._();

  int coins = 900;
  int score = 0;
  bool introSeen = false;
  bool ar = true;
  int realism = 1; // 0 مسامح / 1 متوازن / 2 واقعي
  bool music = true;
  bool sfx = true;
  bool haptics = true;
  String rocket = 'v2';
  String suit = 'mark4';
  String flag = 'EG';
  final Set<String> rockets = {'v2'};
  final Set<String> suits = {'mark4'};
  final Map<String, List<int>> history = {}; // id -> [landings, bestScore]

  SharedPreferences? _sp;

  Future<void> load() async {
    try {
      _sp = await SharedPreferences.getInstance();
      final raw = _sp!.getString('save_v1');
      if (raw == null) return;
      final m = jsonDecode(raw) as Map<String, dynamic>;
      coins = (m['coins'] as num?)?.toInt() ?? coins;
      score = (m['score'] as num?)?.toInt() ?? score;
      introSeen = m['introSeen'] as bool? ?? false;
      ar = m['ar'] as bool? ?? true;
      realism = (m['realism'] as num?)?.toInt() ?? 1;
      music = m['music'] as bool? ?? true;
      sfx = m['sfx'] as bool? ?? true;
      haptics = m['haptics'] as bool? ?? true;
      rocket = m['rocket'] as String? ?? 'v2';
      suit = m['suit'] as String? ?? 'mark4';
      flag = m['flag'] as String? ?? 'EG';
      final rl = m['rockets'];
      if (rl is List) {
        rockets
          ..clear()
          ..addAll(rl.map((e) => e.toString()));
      }
      final sl = m['suits'];
      if (sl is List) {
        suits
          ..clear()
          ..addAll(sl.map((e) => e.toString()));
      }
      final h = m['history'];
      if (h is Map) {
        history.clear();
        h.forEach((k, v) {
          if (v is List && v.length >= 2) {
            history[k.toString()] = [
              (v[0] as num).toInt(),
              (v[1] as num).toInt(),
            ];
          }
        });
      }
      if (rockets.isEmpty) rockets.add('v2');
      if (suits.isEmpty) suits.add('mark4');
      if (!rockets.contains(rocket)) rocket = rockets.first;
      if (!suits.contains(suit)) suit = suits.first;
    } catch (_) {
      // لو أي حاجة في الحفظ بايظة، بنكمل بالإعدادات الافتراضية
    }
  }

  Future<void> persist() async {
    try {
      _sp ??= await SharedPreferences.getInstance();
      final m = <String, dynamic>{
        'coins': coins,
        'score': score,
        'introSeen': introSeen,
        'ar': ar,
        'realism': realism,
        'music': music,
        'sfx': sfx,
        'haptics': haptics,
        'rocket': rocket,
        'suit': suit,
        'flag': flag,
        'rockets': rockets.toList(),
        'suits': suits.toList(),
        'history': history,
      };
      await _sp!.setString('save_v1', jsonEncode(m));
    } catch (_) {}
  }

  void touch() {
    notifyListeners();
    unawaited(persist());
  }

  double get forgiveness => realism == 0 ? 0.6 : (realism == 1 ? 0.85 : 1.0);
  double get fuelBonus => realism == 0 ? 1.35 : (realism == 1 ? 1.12 : 1.0);
  double get heatShield => realism == 0 ? 1.5 : (realism == 1 ? 1.18 : 1.0);

  void resetAll() {
    coins = 900;
    score = 0;
    realism = 1;
    rocket = 'v2';
    suit = 'mark4';
    rockets
      ..clear()
      ..add('v2');
    suits
      ..clear()
      ..add('mark4');
    history.clear();
    introSeen = false;
    touch();
  }

  Rocket get curRocket => kRockets.firstWhere(
        (r) => r.id == rocket,
        orElse: () => kRockets.first,
      );
  Country get curFlag => kCountries.firstWhere(
        (c) => c.iso == flag,
        orElse: () => kCountries.first,
      );
  Suit get curSuit => kSuits.firstWhere(
        (s) => s.id == suit,
        orElse: () => kSuits.first,
      );

  void addResult(String destId, int addScore, int addCoins) {
    score += addScore;
    coins += addCoins;
    final h = history[destId] ?? [0, 0];
    h[0] = h[0] + 1;
    if (addScore > h[1]) h[1] = addScore;
    history[destId] = h;
    touch();
  }
}

// ---------------------------------------------------------------------------
//  موديل الوجهات
// ---------------------------------------------------------------------------
enum DestType { planet, moon, exo }

class Dest {
  final String id;
  final String ar;
  final String en;
  final DestType type;
  final double gravity; // m/s^2
  final double pressureKpa; // الضغط عند السطح
  final double density; // كثافة الهوا kg/m^3 عند السطح
  final double scaleH; // إرتفاع المقياس بالمتر
  final double tempDay; // كلفن
  final double tempNight;
  final double radiation; // جرعة نسبية
  final Color skyDay;
  final Color skyNight;
  final Color skySunset;
  final Color groundA;
  final Color groundB;
  final int look;
  final bool hasSurface;
  final double startAlt; // متر
  final double entry; // سرعة الدخول m/s
  final double hardness; // 1..10
  final double cloudTop; // متر (0 = مفيش سحاب)
  final String methodAr;
  final String methodEn;
  final int coinBase;
  final int scoreBase;

  const Dest({
    required this.id,
    required this.ar,
    required this.en,
    required this.type,
    required this.gravity,
    required this.pressureKpa,
    required this.density,
    required this.scaleH,
    required this.tempDay,
    required this.tempNight,
    required this.radiation,
    required this.skyDay,
    required this.skyNight,
    required this.skySunset,
    required this.groundA,
    required this.groundB,
    required this.look,
    required this.hasSurface,
    required this.startAlt,
    required this.entry,
    required this.hardness,
    required this.cloudTop,
    required this.methodAr,
    required this.methodEn,
    required this.coinBase,
    required this.scoreBase,
  });

  String get name => Save.i.ar ? ar : en;
  String get method => Save.i.ar ? methodAr : methodEn;
  bool get gasGiant => !hasSurface;
  double tempFor(int tod) => tod == 0 ? tempDay : (tod == 1 ? tempNight : (tempDay + tempNight) / 2);
  Color skyFor(int tod) => tod == 0 ? skyDay : (tod == 1 ? skyNight : skySunset);
}

const List<Dest> kDests = [
  // ---------------------------- الكواكب ----------------------------
  Dest(
    id: 'mercury', ar: 'عطارد', en: 'Mercury', type: DestType.planet,
    gravity: 3.7, pressureKpa: 0.0001, density: 0.0, scaleH: 0, tempDay: 700, tempNight: 100,
    radiation: 1.2, skyDay: Color(0xFF05070F), skyNight: Color(0xFF03040A), skySunset: Color(0xFF0A0A12),
    groundA: Color(0xFF8C8479), groundB: Color(0xFF5A544D), look: 0, hasSurface: true,
    startAlt: 5200, entry: 120, hardness: 4, cloudTop: 0,
    methodAr: 'محرك بس — مفيش هوا يهدّي', methodEn: 'Engine only — no air to slow you',
    coinBase: 120, scoreBase: 160,
  ),
  Dest(
    id: 'venus', ar: 'الزهرة', en: 'Venus', type: DestType.planet,
    gravity: 8.87, pressureKpa: 92000, density: 65.0, scaleH: 15900, tempDay: 737, tempNight: 737,
    radiation: 0.05, skyDay: Color(0xFFDFA23C), skyNight: Color(0xFF5E3F12), skySunset: Color(0xFFF3C463),
    groundA: Color(0xFFD9A54A), groundB: Color(0xFF9C6B22), look: 1, hasSurface: true,
    startAlt: 1500, entry: 62, hardness: 6, cloudTop: 1100,
    methodAr: 'هوا تخين جداً: نزول بطيء وطويل', methodEn: 'Very thick air: slow, long descent',
    coinBase: 260, scoreBase: 300,
  ),
  Dest(
    id: 'earth', ar: 'الأرض', en: 'Earth', type: DestType.planet,
    gravity: 9.807, pressureKpa: 101.3, density: 1.225, scaleH: 8500, tempDay: 288, tempNight: 265,
    radiation: 0.3, skyDay: Color(0xFF3E86D6), skyNight: Color(0xFF0A1730), skySunset: Color(0xFFF0A05C),
    groundA: Color(0xFF3C6E4A), groundB: Color(0xFF234534), look: 2, hasSurface: true,
    startAlt: 9000, entry: 330, hardness: 3, cloudTop: 2600,
    methodAr: 'مظلة + إحتراق بطيء', methodEn: 'Chute + gentle burn',
    coinBase: 140, scoreBase: 180,
  ),
  Dest(
    id: 'mars', ar: 'المريخ', en: 'Mars', type: DestType.planet,
    gravity: 3.721, pressureKpa: 0.636, density: 0.020, scaleH: 11100, tempDay: 210, tempNight: 140,
    radiation: 0.7, skyDay: Color(0xFFC9A177), skyNight: Color(0xFF241408), skySunset: Color(0xFF8E6A8A),
    groundA: Color(0xFFB4643C), groundB: Color(0xFF753A22), look: 3, hasSurface: true,
    startAlt: 12000, entry: 420, hardness: 5, cloudTop: 3800,
    methodAr: 'هوا خفيف: لازم تحرق بدري', methodEn: 'Thin air: burn early',
    coinBase: 200, scoreBase: 230,
  ),
  Dest(
    id: 'jupiter', ar: 'المشتري', en: 'Jupiter', type: DestType.planet,
    gravity: 24.79, pressureKpa: 100, density: 0.16, scaleH: 27000, tempDay: 165, tempNight: 165,
    radiation: 20, skyDay: Color(0xFFD8B98A), skyNight: Color(0xFF4A3A24), skySunset: Color(0xFFE8C79A),
    groundA: Color(0xFFD6B183), groundB: Color(0xFF8A6642), look: 4, hasSurface: false,
    startAlt: 3000, entry: 300, hardness: 7, cloudTop: 2600,
    methodAr: 'تحدي: إنزل 6 كم قبل ما الضغط يسحقك', methodEn: 'Challenge: reach 6 km depth before crush',
    coinBase: 300, scoreBase: 340,
  ),
  Dest(
    id: 'saturn', ar: 'زحل', en: 'Saturn', type: DestType.planet,
    gravity: 10.44, pressureKpa: 100, density: 0.19, scaleH: 59500, tempDay: 134, tempNight: 134,
    radiation: 1.5, skyDay: Color(0xFFE3CE9A), skyNight: Color(0xFF44391F), skySunset: Color(0xFFEFD9A6),
    groundA: Color(0xFFDCC48E), groundB: Color(0xFF8C7748), look: 5, hasSurface: false,
    startAlt: 3000, entry: 280, hardness: 6, cloudTop: 2600,
    methodAr: 'تحدي: إنزل 6 كم قبل ما الضغط يسحقك', methodEn: 'Challenge: reach 6 km depth before crush',
    coinBase: 290, scoreBase: 320,
  ),
  Dest(
    id: 'uranus', ar: 'أورانوس', en: 'Uranus', type: DestType.planet,
    gravity: 8.87, pressureKpa: 100, density: 0.42, scaleH: 27700, tempDay: 76, tempNight: 76,
    radiation: 0.9, skyDay: Color(0xFF9FE3E6), skyNight: Color(0xFF123C42), skySunset: Color(0xFFAEEAEC),
    groundA: Color(0xFF8FD6DA), groundB: Color(0xFF4E8C93), look: 6, hasSurface: false,
    startAlt: 3000, entry: 260, hardness: 6, cloudTop: 2400,
    methodAr: 'تحدي: إنزل 6 كم قبل ما الضغط يسحقك', methodEn: 'Challenge: reach 6 km depth before crush',
    coinBase: 290, scoreBase: 320,
  ),
  Dest(
    id: 'neptune', ar: 'نبتون', en: 'Neptune', type: DestType.planet,
    gravity: 11.15, pressureKpa: 100, density: 0.45, scaleH: 19700, tempDay: 72, tempNight: 72,
    radiation: 1.1, skyDay: Color(0xFF4E7BE0), skyNight: Color(0xFF0C1B4A), skySunset: Color(0xFF6C93E8),
    groundA: Color(0xFF4368C4), groundB: Color(0xFF22376E), look: 7, hasSurface: false,
    startAlt: 3000, entry: 280, hardness: 7, cloudTop: 2400,
    methodAr: 'تحدي: إنزل 6 كم قبل ما الضغط يسحقك', methodEn: 'Challenge: reach 6 km depth before crush',
    coinBase: 310, scoreBase: 340,
  ),
  Dest(
    id: 'pluto', ar: 'بلوتو', en: 'Pluto', type: DestType.planet,
    gravity: 0.62, pressureKpa: 0.001, density: 0.00001, scaleH: 50000, tempDay: 44, tempNight: 33,
    radiation: 0.6, skyDay: Color(0xFF04050C), skyNight: Color(0xFF020309), skySunset: Color(0xFF0A0A14),
    groundA: Color(0xFFC9B79A), groundB: Color(0xFF7E7060), look: 8, hasSurface: true,
    startAlt: 4200, entry: 80, hardness: 5, cloudTop: 0,
    methodAr: 'جاذبية ضعيفة جداً: بطة خفيفة', methodEn: 'Tiny gravity: feather down',
    coinBase: 220, scoreBase: 250,
  ),
  // ---------------------------- الأقمار ----------------------------
  Dest(
    id: 'moon', ar: 'القمر', en: 'The Moon', type: DestType.moon,
    gravity: 1.62, pressureKpa: 0.0, density: 0.0, scaleH: 0, tempDay: 250, tempNight: 100,
    radiation: 0.5, skyDay: Color(0xFF03040A), skyNight: Color(0xFF010205), skySunset: Color(0xFF06070E),
    groundA: Color(0xFF9C9C9C), groundB: Color(0xFF666666), look: 9, hasSurface: true,
    startAlt: 5000, entry: 100, hardness: 2, cloudTop: 0,
    methodAr: 'محرك بس — زي أبولو', methodEn: 'Engine only — like Apollo',
    coinBase: 90, scoreBase: 120,
  ),
  Dest(
    id: 'titan', ar: 'تيتان', en: 'Titan', type: DestType.moon,
    gravity: 1.352, pressureKpa: 146.7, density: 5.3, scaleH: 40000, tempDay: 94, tempNight: 90,
    radiation: 0.4, skyDay: Color(0xFFD08A3A), skyNight: Color(0xFF3A2208), skySunset: Color(0xFFC87A2E),
    groundA: Color(0xFFA8763A), groundB: Color(0xFF63411C), look: 10, hasSurface: true,
    startAlt: 1500, entry: 60, hardness: 4, cloudTop: 1000,
    methodAr: 'هوا تخين وبردان: نزول هادي', methodEn: 'Thick cold air: calm descent',
    coinBase: 200, scoreBase: 240,
  ),
  Dest(
    id: 'europa', ar: 'أوروبا', en: 'Europa', type: DestType.moon,
    gravity: 1.315, pressureKpa: 0.0, density: 0.0, scaleH: 0, tempDay: 102, tempNight: 86,
    radiation: 4.0, skyDay: Color(0xFF03040A), skyNight: Color(0xFF010205), skySunset: Color(0xFF07060E),
    groundA: Color(0xFFDCE8F2), groundB: Color(0xFF9CBACC), look: 11, hasSurface: true,
    startAlt: 4000, entry: 90, hardness: 3, cloudTop: 0,
    methodAr: 'تلج ناعم: إحترس من الإنزلاق', methodEn: 'Soft ice: watch the slide',
    coinBase: 170, scoreBase: 210,
  ),
  Dest(
    id: 'ganymede', ar: 'جانيميد', en: 'Ganymede', type: DestType.moon,
    gravity: 1.428, pressureKpa: 0.0, density: 0.0, scaleH: 0, tempDay: 110, tempNight: 90,
    radiation: 6.0, skyDay: Color(0xFF03040A), skyNight: Color(0xFF010205), skySunset: Color(0xFF06070E),
    groundA: Color(0xFF8E8577), groundB: Color(0xFF575146), look: 12, hasSurface: true,
    startAlt: 4000, entry: 90, hardness: 3, cloudTop: 0,
    methodAr: 'محرك بس — سطح محفور', methodEn: 'Engine only — grooved surface',
    coinBase: 160, scoreBase: 200,
  ),
  Dest(
    id: 'io', ar: 'آيو', en: 'Io', type: DestType.moon,
    gravity: 1.796, pressureKpa: 0.0, density: 0.0, scaleH: 0, tempDay: 110, tempNight: 90,
    radiation: 20, skyDay: Color(0xFF05040A), skyNight: Color(0xFF020105), skySunset: Color(0xFF0A0608),
    groundA: Color(0xFFE3C24A), groundB: Color(0xFF8C5C14), look: 13, hasSurface: true,
    startAlt: 4000, entry: 90, hardness: 4, cloudTop: 0,
    methodAr: 'براكين: إشعاع عالي على السطح', methodEn: 'Volcanoes: heavy radiation',
    coinBase: 180, scoreBase: 220,
  ),
  Dest(
    id: 'enceladus', ar: 'إنسيلادوس', en: 'Enceladus', type: DestType.moon,
    gravity: 0.113, pressureKpa: 0.0, density: 0.0, scaleH: 0, tempDay: 75, tempNight: 60,
    radiation: 1.0, skyDay: Color(0xFF03040A), skyNight: Color(0xFF010205), skySunset: Color(0xFF06070E),
    groundA: Color(0xFFF0F6FA), groundB: Color(0xFFB9CFDD), look: 14, hasSurface: true,
    startAlt: 3000, entry: 40, hardness: 3, cloudTop: 0,
    methodAr: 'جاذبية ضعيفة جداً + نافورات تلج', methodEn: 'Very low gravity + ice geysers',
    coinBase: 210, scoreBase: 250,
  ),
  Dest(
    id: 'triton', ar: 'تريتون', en: 'Triton', type: DestType.moon,
    gravity: 0.779, pressureKpa: 0.0001, density: 0.0001, scaleH: 20000, tempDay: 38, tempNight: 30,
    radiation: 0.8, skyDay: Color(0xFF04050C), skyNight: Color(0xFF020309), skySunset: Color(0xFF0A0812),
    groundA: Color(0xFFE3CFCF), groundB: Color(0xFF9C848C), look: 15, hasSurface: true,
    startAlt: 3500, entry: 70, hardness: 4, cloudTop: 0,
    methodAr: 'تلج وردي وبرد قاتل', methodEn: 'Pink ice, deadly cold',
    coinBase: 230, scoreBase: 260,
  ),
  Dest(
    id: 'charon', ar: 'شارون', en: 'Charon', type: DestType.moon,
    gravity: 0.288, pressureKpa: 0.0, density: 0.0, scaleH: 0, tempDay: 53, tempNight: 40,
    radiation: 0.7, skyDay: Color(0xFF03040A), skyNight: Color(0xFF010205), skySunset: Color(0xFF05060C),
    groundA: Color(0xFF9A948C), groundB: Color(0xFF615C56), look: 16, hasSurface: true,
    startAlt: 3000, entry: 50, hardness: 3, cloudTop: 0,
    methodAr: 'جاذبية صغيرة: إحترس من الطفو', methodEn: 'Small gravity: watch the float',
    coinBase: 200, scoreBase: 230,
  ),
  // -------------------- كواكب برّه مجموعتنا الشمسية --------------------
  Dest(
    id: 'proximab', ar: 'بروكسيما سنتوري b', en: 'Proxima Centauri b', type: DestType.exo,
    gravity: 10.4, pressureKpa: 12, density: 0.4, scaleH: 8000, tempDay: 234, tempNight: 200,
    radiation: 5.0, skyDay: Color(0xFFB4432E), skyNight: Color(0xFF2A0C06), skySunset: Color(0xFFC85A34),
    groundA: Color(0xFF6B3A2E), groundB: Color(0xFF3A1F18), look: 17, hasSurface: true,
    startAlt: 6000, entry: 200, hardness: 7, cloudTop: 2000,
    methodAr: 'نجم أحمر شرس: إشعاع عالي', methodEn: 'Fierce red dwarf: high radiation',
    coinBase: 320, scoreBase: 360,
  ),
  Dest(
    id: 'trappist1e', ar: 'ترابيست-1e', en: 'TRAPPIST-1e', type: DestType.exo,
    gravity: 9.1, pressureKpa: 60, density: 0.8, scaleH: 7000, tempDay: 251, tempNight: 240,
    radiation: 2.5, skyDay: Color(0xFFC4622E), skyNight: Color(0xFF2E1408), skySunset: Color(0xFFD07A3C),
    groundA: Color(0xFF5E4A3A), groundB: Color(0xFF332620), look: 17, hasSurface: true,
    startAlt: 6000, entry: 200, hardness: 7, cloudTop: 1800,
    methodAr: 'قفل مدّي: نهار دايم', methodEn: 'Tidally locked: endless day',
    coinBase: 330, scoreBase: 370,
  ),
  Dest(
    id: 'kepler452b', ar: 'كبلر-452b', en: 'Kepler-452b', type: DestType.exo,
    gravity: 18.6, pressureKpa: 180, density: 1.9, scaleH: 8000, tempDay: 265, tempNight: 250,
    radiation: 1.2, skyDay: Color(0xFF6FA8E0), skyNight: Color(0xFF0A1A34), skySunset: Color(0xFFE8A868),
    groundA: Color(0xFF3F6B4A), groundB: Color(0xFF203A26), look: 18, hasSurface: true,
    startAlt: 8000, entry: 300, hardness: 8, cloudTop: 2200,
    methodAr: 'جاذبية قوية: وزنك تقيل هنا', methodEn: 'Strong gravity: you are heavy here',
    coinBase: 360, scoreBase: 400,
  ),
  Dest(
    id: 'kepler16b', ar: 'كبلر-16b', en: 'Kepler-16b', type: DestType.exo,
    gravity: 8.4, pressureKpa: 100, density: 0.25, scaleH: 20000, tempDay: 188, tempNight: 188,
    radiation: 0.6, skyDay: Color(0xFFB8A6C8), skyNight: Color(0xFF221A2C), skySunset: Color(0xFFE0A87A),
    groundA: Color(0xFFC2A98C), groundB: Color(0xFF6E5C48), look: 19, hasSurface: false,
    startAlt: 3000, entry: 250, hardness: 7, cloudTop: 2400,
    methodAr: 'شمسين في السما — تحدي عمق', methodEn: 'Two suns above — depth challenge',
    coinBase: 350, scoreBase: 390,
  ),
  Dest(
    id: 'hd189733b', ar: 'HD 189733b', en: 'HD 189733b', type: DestType.exo,
    gravity: 21.2, pressureKpa: 100, density: 0.7, scaleH: 15000, tempDay: 1200, tempNight: 1200,
    radiation: 12, skyDay: Color(0xFF2E4FD6), skyNight: Color(0xFF08103A), skySunset: Color(0xFF4468E0),
    groundA: Color(0xFF3A5AE0), groundB: Color(0xFF1A2A78), look: 20, hasSurface: false,
    startAlt: 3000, entry: 300, hardness: 8, cloudTop: 2200,
    methodAr: 'مطر زجاج ورياح 8000 كم/س', methodEn: 'Glass rain, 8000 km/h winds',
    coinBase: 380, scoreBase: 420,
  ),
  Dest(
    id: 'kelt9b', ar: 'KELT-9b', en: 'KELT-9b', type: DestType.exo,
    gravity: 21.9, pressureKpa: 100, density: 0.5, scaleH: 20000, tempDay: 4600, tempNight: 4600,
    radiation: 30, skyDay: Color(0xFFB9C8FF), skyNight: Color(0xFF141E4A), skySunset: Color(0xFFCBD6FF),
    groundA: Color(0xFF9FB0F0), groundB: Color(0xFF4A5890), look: 21, hasSurface: false,
    startAlt: 3000, entry: 320, hardness: 9, cloudTop: 2000,
    methodAr: 'أسخن كوكب معروف — تحدي عمق', methodEn: 'Hottest known planet — depth challenge',
    coinBase: 400, scoreBase: 450,
  ),
  Dest(
    id: '55cnc', ar: '55 كانكري e', en: '55 Cancri e', type: DestType.exo,
    gravity: 20.6, pressureKpa: 90, density: 1.5, scaleH: 6000, tempDay: 2700, tempNight: 2600,
    radiation: 25, skyDay: Color(0xFF8E2B12), skyNight: Color(0xFF300A04), skySunset: Color(0xFFB03A16),
    groundA: Color(0xFFB33A16), groundB: Color(0xFFFF7A2E), look: 22, hasSurface: true,
    startAlt: 4000, entry: 250, hardness: 9, cloudTop: 1500,
    methodAr: 'أرض من الحمم — إنزل على الرقعة الصلبة', methodEn: 'Lava world — land on solid ground',
    coinBase: 380, scoreBase: 430,
  ),
  Dest(
    id: 'wasp12b', ar: 'WASP-12b', en: 'WASP-12b', type: DestType.exo,
    gravity: 20.5, pressureKpa: 100, density: 0.6, scaleH: 18000, tempDay: 2900, tempNight: 2900,
    radiation: 28, skyDay: Color(0xFF5B2A6B), skyNight: Color(0xFF1E0A26), skySunset: Color(0xFF7A3A8C),
    groundA: Color(0xFF6B3A80), groundB: Color(0xFF2E1440), look: 23, hasSurface: false,
    startAlt: 3000, entry: 300, hardness: 9, cloudTop: 2000,
    methodAr: 'الكوكب بيتاكل من نجمه — تحدي عمق', methodEn: 'Being eaten by its star — depth challenge',
    coinBase: 400, scoreBase: 460,
  ),
];


// ---------------------------------------------------------------------------
//  موديل الصواريخ — 40 صاروخ حقيقي
//  thrust: بالكيلو نيوتن (أرقام حقيقية)   heatK: تحمّل الحرارة بالكلفن
//  style: شكل الرسم بالكود
// ---------------------------------------------------------------------------
class Rocket {
  final String id;
  final String ar;
  final String en;
  final int year;
  final double height; // متر
  final Color body;
  final Color accent;
  final int style;
  final int boosters;
  final double thrust; // kN
  final double heatK;
  final int price; // كوينز
  final String noteAr;
  final String noteEn;

  const Rocket({
    required this.id,
    required this.ar,
    required this.en,
    required this.year,
    required this.height,
    required this.body,
    required this.accent,
    required this.style,
    required this.boosters,
    required this.thrust,
    required this.heatK,
    required this.price,
    required this.noteAr,
    required this.noteEn,
  });

  String get name => Save.i.ar ? ar : en;
  String get note => Save.i.ar ? noteAr : noteEn;

  // كتلة اللعبة مشتقة من الدفع: نسبة الدفع للوزن ≈ 3 على الأرض
  double get mass => thrust * 1000.0 / 29.43;
  // مساحة المقطع الأمامي
  double get area => 2.2 * math.pow(mass / 1000.0, 0.66).toDouble();
  // وقود كافي لحوالي 55 ثانية دفع كامل
  double get fuel => mass * 0.55;
  // معدل الحرق kg/s عند دفع كامل (سرعة عادم 3000 م/ث)
  double get burn => thrust * 1000.0 / 3000.0;
}

const Color _w = Color(0xFFEDEFF2);
const Color _g = Color(0xFFB9BEC6);
const Color _k = Color(0xFF1B1E24);
const Color _o = Color(0xFFE07A34);
const Color _gn = Color(0xFF7C8B5A);

const List<Rocket> kRockets = [
  Rocket(id: 'v2', ar: 'V-2', en: 'V-2', year: 1942, height: 14, body: _w, accent: _k, style: 0, boosters: 0, thrust: 245, heatK: 800, price: 500, noteAr: 'أول صاروخ باليستي', noteEn: 'First ballistic missile'),
  Rocket(id: 'redstone', ar: 'ريدستون', en: 'Redstone', year: 1953, height: 25, body: _w, accent: Color(0xFFC0392B), style: 1, boosters: 0, thrust: 350, heatK: 900, price: 800, noteAr: 'أول رحلة أمريكية مأهولة', noteEn: 'First US crewed flight'),
  Rocket(id: 'vanguard', ar: 'فانجارد', en: 'Vanguard', year: 1957, height: 23, body: _g, accent: _k, style: 1, boosters: 0, thrust: 134, heatK: 850, price: 1000, noteAr: 'أول قمر صناعي أمريكي', noteEn: 'First US satellite'),
  Rocket(id: 'juno1', ar: 'جونو 1', en: 'Juno I', year: 1958, height: 21, body: _w, accent: _k, style: 1, boosters: 0, thrust: 370, heatK: 800, price: 1200, noteAr: 'إكسبلورر 1', noteEn: 'Explorer 1'),
  Rocket(id: 'r7', ar: 'R-7 سيوميوركا', en: 'R-7 Semyorka', year: 1957, height: 34, body: _g, accent: _gn, style: 2, boosters: 4, thrust: 4860, heatK: 1000, price: 1500, noteAr: 'سبوتنيك وياوري', noteEn: 'Sputnik and Vostok'),
  Rocket(id: 'atlas', ar: 'أطلس', en: 'Atlas', year: 1957, height: 29, body: _g, accent: _k, style: 1, boosters: 0, thrust: 1630, heatK: 950, price: 1800, noteAr: 'مركبة ميركوري', noteEn: 'Mercury flights'),
  Rocket(id: 'titan2', ar: 'تايتان II', en: 'Titan II', year: 1962, height: 33, body: _g, accent: _k, style: 1, boosters: 0, thrust: 1900, heatK: 1000, price: 2100, noteAr: 'جميناي', noteEn: 'Gemini'),
  Rocket(id: 'scout', ar: 'سكاوت', en: 'Scout', year: 1960, height: 23, body: _w, accent: _k, style: 1, boosters: 0, thrust: 513, heatK: 900, price: 2400, noteAr: 'صاروخ صلب بسيط', noteEn: 'Simple solid rocket'),
  Rocket(id: 'thordelta', ar: 'ثور-دلتا', en: 'Thor-Delta', year: 1960, height: 31, body: _w, accent: Color(0xFF2E5EA8), style: 1, boosters: 0, thrust: 760, heatK: 950, price: 2700, noteAr: 'شغّال لسنين طويلة', noteEn: 'Workhorse for decades'),
  Rocket(id: 'kosmos', ar: 'كوزموس', en: 'Kosmos', year: 1964, height: 32, body: _gn, accent: _k, style: 1, boosters: 0, thrust: 1500, heatK: 950, price: 3000, noteAr: 'أكتر من 400 إطلاق', noteEn: 'Over 400 launches'),
  Rocket(id: 'saturn1', ar: 'ساترن I', en: 'Saturn I', year: 1961, height: 55, body: _w, accent: _k, style: 3, boosters: 0, thrust: 6700, heatK: 1100, price: 3600, noteAr: 'أول مرحلة من عيلة ساترن', noteEn: 'First of the Saturn family'),
  Rocket(id: 'soyuz', ar: 'سيوز', en: 'Soyuz', year: 1966, height: 45, body: _w, accent: _gn, style: 2, boosters: 4, thrust: 4900, heatK: 1050, price: 4200, noteAr: 'أكتر صاروخ موثوق', noteEn: 'Most reliable launcher'),
  Rocket(id: 'voskhod', ar: 'فوسخود', en: 'Voskhod', year: 1963, height: 30, body: _w, accent: _gn, style: 2, boosters: 4, thrust: 4900, heatK: 1000, price: 4600, noteAr: 'أول خروج للفضاء', noteEn: 'First spacewalk'),
  Rocket(id: 'molniya', ar: 'مولنيا', en: 'Molniya', year: 1960, height: 43, body: _w, accent: _gn, style: 2, boosters: 4, thrust: 5000, heatK: 1000, price: 5000, noteAr: 'مدارات عالية بيضاوية', noteEn: 'High elliptical orbits'),
  Rocket(id: 'zenit', ar: 'زينيت', en: 'Zenit', year: 1985, height: 57, body: _gn, accent: _k, style: 3, boosters: 0, thrust: 7900, heatK: 1100, price: 5400, noteAr: 'مرحلة أولى من إنيرجيا', noteEn: 'Energia first stage'),
  Rocket(id: 'tsyklon', ar: 'تسيكلون', en: 'Tsyklon', year: 1967, height: 39, body: _g, accent: _k, style: 1, boosters: 0, thrust: 3000, heatK: 1000, price: 5700, noteAr: 'من عيلة R-36', noteEn: 'From the R-36 family'),
  Rocket(id: 'proton', ar: 'بروتون', en: 'Proton', year: 1965, height: 53, body: _g, accent: _k, style: 2, boosters: 6, thrust: 10470, heatK: 1150, price: 6200, noteAr: 'حامل المحطات الروسية', noteEn: 'Carried Russian stations'),
  Rocket(id: 'saturn1b', ar: 'ساترن IB', en: 'Saturn IB', year: 1966, height: 56, body: _w, accent: _k, style: 3, boosters: 0, thrust: 7100, heatK: 1200, price: 4000, noteAr: 'حامل أبولو وسكاي لاب', noteEn: 'Apollo and Skylab launcher'),
  Rocket(id: 'n1', ar: 'N1', en: 'N1', year: 1969, height: 105, body: _g, accent: _k, style: 3, boosters: 0, thrust: 45000, heatK: 1200, price: 7000, noteAr: 'منافس ساترن السوفيتي', noteEn: 'Soviet Saturn rival'),
  Rocket(id: 'saturn5', ar: 'ساترن V', en: 'Saturn V', year: 1967, height: 110, body: _w, accent: _k, style: 3, boosters: 0, thrust: 35100, heatK: 1300, price: 9000, noteAr: 'اللي ودّى الإنسان للقمر', noteEn: 'Took humans to the Moon'),
  Rocket(id: 'shuttle', ar: 'سبيس شاتل', en: 'Space Shuttle', year: 1981, height: 56, body: _w, accent: _o, style: 4, boosters: 2, thrust: 30000, heatK: 1800, price: 10500, noteAr: 'مكوك قابل لإعادة الإستخدام', noteEn: 'Reusable orbiter'),
  Rocket(id: 'energia', ar: 'إنيرجيا', en: 'Energia', year: 1987, height: 58, body: _w, accent: _g, style: 2, boosters: 4, thrust: 35000, heatK: 1400, price: 11500, noteAr: 'حامل بوران', noteEn: 'Carried Buran'),
  Rocket(id: 'ariane1', ar: 'أريان 1', en: 'Ariane 1', year: 1979, height: 47, body: _w, accent: _g, style: 5, boosters: 0, thrust: 2400, heatK: 1100, price: 6000, noteAr: 'أول صاروخ أوروبي', noteEn: 'First European launcher'),
  Rocket(id: 'ariane4', ar: 'أريان 4', en: 'Ariane 4', year: 1988, height: 59, body: _w, accent: _g, style: 5, boosters: 2, thrust: 4900, heatK: 1150, price: 7200, noteAr: 'نجم التسعينات التجاري', noteEn: '90s commercial star'),
  Rocket(id: 'h2', ar: 'H-II', en: 'H-II', year: 1994, height: 49, body: _w, accent: _g, style: 5, boosters: 2, thrust: 5700, heatK: 1200, price: 7600, noteAr: 'ياباني بالكامل', noteEn: 'All-Japanese'),
  Rocket(id: 'pslv', ar: 'PSLV', en: 'PSLV', year: 1993, height: 44, body: _w, accent: _g, style: 5, boosters: 6, thrust: 4800, heatK: 1100, price: 6400, noteAr: 'حامل مسبار المريخ الهندي', noteEn: 'Carried India\'s Mars orbiter'),
  Rocket(id: 'gslv', ar: 'GSLV', en: 'GSLV', year: 2001, height: 49, body: _w, accent: _g, style: 5, boosters: 4, thrust: 4900, heatK: 1150, price: 6800, noteAr: 'مرحلة كريوجينية هندية', noteEn: 'Indian cryogenic stage'),
  Rocket(id: 'longmarch2f', ar: 'لونج مارش 2F', en: 'Long March 2F', year: 1999, height: 62, body: _w, accent: _k, style: 5, boosters: 4, thrust: 5900, heatK: 1200, price: 7800, noteAr: 'حامل شينزو', noteEn: 'Shenzhou launcher'),
  Rocket(id: 'electron', ar: 'إلكترون', en: 'Electron', year: 2017, height: 18, body: _k, accent: _w, style: 5, boosters: 0, thrust: 224, heatK: 1400, price: 5200, noteAr: 'صاروخ صغير بمحرك مطبوع', noteEn: 'Small rocket, printed engines'),
  Rocket(id: 'antares', ar: 'أنتاريس', en: 'Antares', year: 2013, height: 42, body: _w, accent: _g, style: 5, boosters: 0, thrust: 3800, heatK: 1150, price: 7000, noteAr: 'إمداد المحطة الدولية', noteEn: 'ISS resupply'),
  Rocket(id: 'falcon1', ar: 'فالكون 1', en: 'Falcon 1', year: 2006, height: 21, body: _w, accent: _k, style: 5, boosters: 0, thrust: 450, heatK: 1250, price: 4800, noteAr: 'أول صاروخ خاص يوصل مدار', noteEn: 'First private orbital rocket'),
  Rocket(id: 'ariane5', ar: 'أريان 5', en: 'Ariane 5', year: 1996, height: 53, body: _w, accent: _g, style: 5, boosters: 2, thrust: 11400, heatK: 1300, price: 8600, noteAr: 'حامل جيمس ويب', noteEn: 'Launched James Webb'),
  Rocket(id: 'ariane6', ar: 'أريان 6', en: 'Ariane 6', year: 2024, height: 63, body: _w, accent: _g, style: 5, boosters: 2, thrust: 13000, heatK: 1350, price: 10500, noteAr: 'الجيل الجديد الأوروبي', noteEn: 'Europe\'s new generation'),
  Rocket(id: 'delta4h', ar: 'دلتا IV هيفي', en: 'Delta IV Heavy', year: 2004, height: 72, body: _w, accent: _k, style: 8, boosters: 2, thrust: 9500, heatK: 1350, price: 11000, noteAr: 'تلات قلوب في صف', noteEn: 'Three cores side by side'),
  Rocket(id: 'longmarch5', ar: 'لونج مارش 5', en: 'Long March 5', year: 2016, height: 57, body: _w, accent: _g, style: 5, boosters: 4, thrust: 10500, heatK: 1300, price: 8800, noteAr: 'حامل مهام القمر الصينية', noteEn: 'Chinese Moon missions'),
  Rocket(id: 'h3', ar: 'H3', en: 'H3', year: 2023, height: 63, body: _w, accent: _g, style: 5, boosters: 2, thrust: 14000, heatK: 1400, price: 10000, noteAr: 'الجيل الجديد الياباني', noteEn: 'Japan\'s new generation'),
  Rocket(id: 'falcon9', ar: 'فالكون 9', en: 'Falcon 9', year: 2010, height: 70, body: _w, accent: _k, style: 5, boosters: 0, thrust: 7600, heatK: 1500, price: 12500, noteAr: 'مرحلة أولى بترجع تنزل', noteEn: 'First stage lands back'),
  Rocket(id: 'falconheavy', ar: 'فالكون هيفي', en: 'Falcon Heavy', year: 2018, height: 70, body: _w, accent: _k, style: 8, boosters: 2, thrust: 22800, heatK: 1500, price: 16000, noteAr: '27 محرك في الإقلاع', noteEn: '27 engines at liftoff'),
  Rocket(id: 'sls', ar: 'SLS', en: 'SLS', year: 2022, height: 98, body: _o, accent: _w, style: 7, boosters: 2, thrust: 39000, heatK: 1600, price: 22000, noteAr: 'أقوى صاروخ ناسا الحالي', noteEn: 'NASA\'s current heavy lifter'),
  Rocket(id: 'starship', ar: 'ستارشيب', en: 'Starship', year: 2023, height: 121, body: Color(0xFFC7CBD1), accent: _k, style: 6, boosters: 0, thrust: 74400, heatK: 1900, price: 30000, noteAr: 'أكبر صاروخ في التاريخ', noteEn: 'Largest rocket ever flown'),
];

// ---------------------------------------------------------------------------
//  موديل البدل — 20 بدلة حقيقية
// ---------------------------------------------------------------------------
class Suit {
  final String id;
  final String ar;
  final String en;
  final int year;
  final Color main;
  final Color accent;
  final Color visor;
  final int style;
  final double thermal; // 0..100
  final double pressure; // 0..100
  final double radiation; // 0..100
  final double oxygen; // 0..100
  final int price; // سكور
  final String noteAr;
  final String noteEn;

  const Suit({
    required this.id,
    required this.ar,
    required this.en,
    required this.year,
    required this.main,
    required this.accent,
    required this.visor,
    required this.style,
    required this.thermal,
    required this.pressure,
    required this.radiation,
    required this.oxygen,
    required this.price,
    required this.noteAr,
    required this.noteEn,
  });

  String get name => Save.i.ar ? ar : en;
  String get note => Save.i.ar ? noteAr : noteEn;
}

const Color _gold = Color(0xFFE0B23C);
const Color _blue = Color(0xFF2F5DA8);
const Color _orange = Color(0xFFE2622A);
const Color _green = Color(0xFF8D9C6E);
const Color _dark = Color(0xFF3A3F46);

const List<Suit> kSuits = [
  Suit(id: 'mark4', ar: 'نافي مارك IV', en: 'Navy Mark IV', year: 1959, main: _w, accent: _g, visor: _k, style: 0, thermal: 22, pressure: 30, radiation: 12, oxygen: 30, price: 500, noteAr: 'بدلة مشروع ميركوري', noteEn: 'Mercury program suit'),
  Suit(id: 'sk1', ar: 'SK-1', en: 'SK-1', year: 1961, main: _orange, accent: _k, visor: _k, style: 1, thermal: 20, pressure: 28, radiation: 10, oxygen: 28, price: 700, noteAr: 'بدلة جاجارين', noteEn: 'Gagarin\'s suit'),
  Suit(id: 'berkut', ar: 'بيركوت', en: 'Berkut', year: 1965, main: _w, accent: _g, visor: _gold, style: 0, thermal: 30, pressure: 34, radiation: 14, oxygen: 34, price: 900, noteAr: 'أول خروج للفضاء', noteEn: 'First spacewalk suit'),
  Suit(id: 'gemini', ar: 'جميناي G4C', en: 'Gemini G4C', year: 1965, main: _w, accent: _g, visor: _k, style: 0, thermal: 28, pressure: 32, radiation: 13, oxygen: 32, price: 1100, noteAr: 'بدلة جميناي', noteEn: 'Gemini suit'),
  Suit(id: 'yastreb', ar: 'ياستريب', en: 'Yastreb', year: 1969, main: _w, accent: _g, visor: _gold, style: 0, thermal: 32, pressure: 34, radiation: 15, oxygen: 36, price: 1300, noteAr: 'خروج سيوز 4/5', noteEn: 'Soyuz 4/5 EVA'),
  Suit(id: 'krechet', ar: 'كريشيت', en: 'Krechet', year: 1967, main: Color(0xFFE8DCC0), accent: _orange, visor: _gold, style: 0, thermal: 40, pressure: 36, radiation: 16, oxygen: 40, price: 1500, noteAr: 'بدلة القمر السوفيتية', noteEn: 'Soviet lunar suit'),
  Suit(id: 'a7l', ar: 'أبولو A7L', en: 'Apollo A7L', year: 1969, main: _w, accent: Color(0xFFC0392B), visor: _gold, style: 0, thermal: 45, pressure: 38, radiation: 18, oxygen: 45, price: 1700, noteAr: 'بدلة أبولو 11', noteEn: 'Apollo 11 suit'),
  Suit(id: 'a7lb', ar: 'أبولو A7LB', en: 'Apollo A7LB', year: 1971, main: _w, accent: Color(0xFFC0392B), visor: _gold, style: 0, thermal: 50, pressure: 40, radiation: 20, oxygen: 50, price: 1900, noteAr: 'بدلة أبولو 15', noteEn: 'Apollo 15 suit'),
  Suit(id: 'skylab', ar: 'سكاي لاب A7LB', en: 'Skylab A7LB', year: 1973, main: _w, accent: Color(0xFF2E5EA8), visor: _gold, style: 0, thermal: 52, pressure: 42, radiation: 22, oxygen: 52, price: 2100, noteAr: 'بدلة سكاي لاب', noteEn: 'Skylab suit'),
  Suit(id: 'sokol', ar: 'سوكول', en: 'Sokol', year: 1973, main: _blue, accent: _w, visor: _k, style: 2, thermal: 30, pressure: 30, radiation: 14, oxygen: 34, price: 2250, noteAr: 'بدلة إطلاق سيوز', noteEn: 'Soyuz launch suit'),
  Suit(id: 'sokol2', ar: 'سوكول-KV2', en: 'Sokol-KV2', year: 1990, main: _blue, accent: _w, visor: _k, style: 2, thermal: 34, pressure: 34, radiation: 16, oxygen: 38, price: 2400, noteAr: 'نسخة سيوز TM', noteEn: 'Soyuz TM version'),
  Suit(id: 'orlan', ar: 'أورلان', en: 'Orlan', year: 1977, main: _green, accent: _orange, visor: _gold, style: 3, thermal: 58, pressure: 48, radiation: 26, oxygen: 58, price: 2600, noteAr: 'بدلة خروج روسية', noteEn: 'Russian EVA suit'),
  Suit(id: 'emu', ar: 'شاتل EMU', en: 'Shuttle EMU', year: 1981, main: _w, accent: Color(0xFF2E5EA8), visor: _gold, style: 0, thermal: 62, pressure: 50, radiation: 28, oxygen: 62, price: 2800, noteAr: 'بدلة STS-1', noteEn: 'STS-1 EVA suit'),
  Suit(id: 'issemu', ar: 'ISS EMU', en: 'ISS EMU', year: 1998, main: _w, accent: Color(0xFF2E5EA8), visor: _gold, style: 0, thermal: 66, pressure: 54, radiation: 32, oxygen: 66, price: 3000, noteAr: 'بدلة تجميع المحطة', noteEn: 'Station assembly suit'),
  Suit(id: 'les', ar: 'LES', en: 'LES', year: 1988, main: _orange, accent: _w, visor: _k, style: 1, thermal: 36, pressure: 32, radiation: 18, oxygen: 30, price: 3200, noteAr: 'بدلة إطلاق المكوك', noteEn: 'Shuttle launch suit'),
  Suit(id: 'aces', ar: 'ACES', en: 'ACES', year: 1994, main: _orange, accent: _w, visor: _k, style: 1, thermal: 40, pressure: 36, radiation: 20, oxygen: 34, price: 3400, noteAr: 'بدلة إطلاق متقدمة', noteEn: 'Advanced crew escape'),
  Suit(id: 'strizh', ar: 'ستريج', en: 'Strizh', year: 1988, main: _w, accent: _g, visor: _gold, style: 0, thermal: 38, pressure: 34, radiation: 18, oxygen: 36, price: 3600, noteAr: 'بدلة بوران', noteEn: 'Buran suit'),
  Suit(id: 'dragon', ar: 'كريو دراجون IVA', en: 'Crew Dragon IVA', year: 2020, main: _w, accent: _k, visor: _k, style: 5, thermal: 42, pressure: 38, radiation: 22, oxygen: 40, price: 3900, noteAr: 'بدلة سبيس إكس', noteEn: 'SpaceX IVA suit'),
  Suit(id: 'spacexeva', ar: 'سبيس إكس EVA', en: 'SpaceX EVA', year: 2024, main: _w, accent: _g, visor: _gold, style: 0, thermal: 70, pressure: 58, radiation: 36, oxygen: 72, price: 4400, noteAr: 'بدلة بولاريس داون', noteEn: 'Polaris Dawn suit'),
  Suit(id: 'axemu', ar: 'AxEMU', en: 'AxEMU', year: 2026, main: _dark, accent: _w, visor: _k, style: 4, thermal: 92, pressure: 78, radiation: 55, oxygen: 92, price: 5000, noteAr: 'بدلة أرتميس للقمر', noteEn: 'Artemis Moon suit'),
];



// ---------------------------------------------------------------------------
//  دول الأعلام — كل دولة ذات سيادة + دول معترف بها
// ---------------------------------------------------------------------------
class Country {
  final String iso;
  final String ar;
  final String en;
  const Country(this.iso, this.ar, this.en);
  String get name => Save.i.ar ? ar : en;
  String get emoji => String.fromCharCodes(
      iso.codeUnits.map((u) => 0x1F1E6 + (u - 65)));
}

const List<Country> kCountries = [
  Country('EG', 'مصر', 'Egypt'),
  Country('SA', 'السعودية', 'Saudi Arabia'),
  Country('AE', 'الإمارات', 'UAE'),
  Country('KW', 'الكويت', 'Kuwait'),
  Country('QA', 'قطر', 'Qatar'),
  Country('BH', 'البحرين', 'Bahrain'),
  Country('OM', 'عمان', 'Oman'),
  Country('JO', 'الأردن', 'Jordan'),
  Country('LB', 'لبنان', 'Lebanon'),
  Country('SY', 'سوريا', 'Syria'),
  Country('IQ', 'العراق', 'Iraq'),
  Country('PS', 'فلسطين', 'Palestine'),
  Country('YE', 'اليمن', 'Yemen'),
  Country('SD', 'السودان', 'Sudan'),
  Country('LY', 'ليبيا', 'Libya'),
  Country('TN', 'تونس', 'Tunisia'),
  Country('DZ', 'الجزائر', 'Algeria'),
  Country('MA', 'المغرب', 'Morocco'),
  Country('MR', 'موريتانيا', 'Mauritania'),
  Country('SO', 'الصومال', 'Somalia'),
  Country('DJ', 'جيبوتي', 'Djibouti'),
  Country('KM', 'جزر القمر', 'Comoros'),
  Country('TR', 'تركيا', 'Türkiye'),
  Country('IR', 'إيران', 'Iran'),
  Country('IL', 'إسرائيل', 'Israel'),
  Country('AF', 'أفغانستان', 'Afghanistan'),
  Country('PK', 'باكستان', 'Pakistan'),
  Country('IN', 'الهند', 'India'),
  Country('BD', 'بنغلاديش', 'Bangladesh'),
  Country('LK', 'سريلانكا', 'Sri Lanka'),
  Country('NP', 'نيبال', 'Nepal'),
  Country('BT', 'بوتان', 'Bhutan'),
  Country('MV', 'المالديف', 'Maldives'),
  Country('MM', 'ميانمار', 'Myanmar'),
  Country('TH', 'تايلاند', 'Thailand'),
  Country('VN', 'فيتنام', 'Vietnam'),
  Country('LA', 'لاوس', 'Laos'),
  Country('KH', 'كمبوديا', 'Cambodia'),
  Country('MY', 'ماليزيا', 'Malaysia'),
  Country('SG', 'سنغافورة', 'Singapore'),
  Country('ID', 'إندونيسيا', 'Indonesia'),
  Country('PH', 'الفلبين', 'Philippines'),
  Country('BN', 'بروناي', 'Brunei'),
  Country('TL', 'تيمور الشرقية', 'Timor-Leste'),
  Country('CN', 'الصين', 'China'),
  Country('JP', 'اليابان', 'Japan'),
  Country('KR', 'كوريا الجنوبية', 'South Korea'),
  Country('KP', 'كوريا الشمالية', 'North Korea'),
  Country('MN', 'منغوليا', 'Mongolia'),
  Country('KZ', 'كازاخستان', 'Kazakhstan'),
  Country('UZ', 'أوزبكستان', 'Uzbekistan'),
  Country('TM', 'تركمانستان', 'Turkmenistan'),
  Country('KG', 'قيرغيزستان', 'Kyrgyzstan'),
  Country('TJ', 'طاجيكستان', 'Tajikistan'),
  Country('AZ', 'أذربيجان', 'Azerbaijan'),
  Country('AM', 'أرمينيا', 'Armenia'),
  Country('GE', 'جورجيا', 'Georgia'),
  Country('RU', 'روسيا', 'Russia'),
  Country('UA', 'أوكرانيا', 'Ukraine'),
  Country('BY', 'روسيا البيضاء', 'Belarus'),
  Country('MD', 'مولدوفا', 'Moldova'),
  Country('RO', 'رومانيا', 'Romania'),
  Country('BG', 'بلغاريا', 'Bulgaria'),
  Country('RS', 'صربيا', 'Serbia'),
  Country('HR', 'كرواتيا', 'Croatia'),
  Country('SI', 'سلوفينيا', 'Slovenia'),
  Country('BA', 'البوسنة', 'Bosnia and Herzegovina'),
  Country('ME', 'الجبل الأسود', 'Montenegro'),
  Country('MK', 'مقدونيا الشمالية', 'North Macedonia'),
  Country('AL', 'ألبانيا', 'Albania'),
  Country('GR', 'اليونان', 'Greece'),
  Country('CY', 'قبرص', 'Cyprus'),
  Country('MT', 'مالطا', 'Malta'),
  Country('IT', 'إيطاليا', 'Italy'),
  Country('ES', 'إسبانيا', 'Spain'),
  Country('PT', 'البرتغال', 'Portugal'),
  Country('FR', 'فرنسا', 'France'),
  Country('DE', 'ألمانيا', 'Germany'),
  Country('AT', 'النمسا', 'Austria'),
  Country('CH', 'سويسرا', 'Switzerland'),
  Country('BE', 'بلجيكا', 'Belgium'),
  Country('NL', 'هولندا', 'Netherlands'),
  Country('LU', 'لوكسمبورغ', 'Luxembourg'),
  Country('GB', 'بريطانيا', 'United Kingdom'),
  Country('IE', 'أيرلندا', 'Ireland'),
  Country('DK', 'الدنمارك', 'Denmark'),
  Country('SE', 'السويد', 'Sweden'),
  Country('NO', 'النرويج', 'Norway'),
  Country('FI', 'فنلندا', 'Finland'),
  Country('IS', 'آيسلندا', 'Iceland'),
  Country('EE', 'إستونيا', 'Estonia'),
  Country('LV', 'لاتفيا', 'Latvia'),
  Country('LT', 'ليتوانيا', 'Lithuania'),
  Country('PL', 'بولندا', 'Poland'),
  Country('CZ', 'التشيك', 'Czechia'),
  Country('SK', 'سلوفاكيا', 'Slovakia'),
  Country('HU', 'المجر', 'Hungary'),
  Country('CA', 'كندا', 'Canada'),
  Country('US', 'أمريكا', 'United States'),
  Country('MX', 'المكسيك', 'Mexico'),
  Country('GT', 'غواتيمالا', 'Guatemala'),
  Country('BZ', 'بليز', 'Belize'),
  Country('SV', 'السلفادور', 'El Salvador'),
  Country('HN', 'هندوراس', 'Honduras'),
  Country('NI', 'نيكاراغوا', 'Nicaragua'),
  Country('CR', 'كوستاريكا', 'Costa Rica'),
  Country('PA', 'بنما', 'Panama'),
  Country('CU', 'كوبا', 'Cuba'),
  Country('JM', 'جامايكا', 'Jamaica'),
  Country('HT', 'هايتي', 'Haiti'),
  Country('DO', 'الدومينيكان', 'Dominican Republic'),
  Country('BS', 'البهاما', 'Bahamas'),
  Country('BB', 'بربادوس', 'Barbados'),
  Country('TT', 'ترينيداد', 'Trinidad and Tobago'),
  Country('GD', 'غرينادا', 'Grenada'),
  Country('LC', 'سانت لوسيا', 'Saint Lucia'),
  Country('VC', 'سانت فينسنت', 'Saint Vincent'),
  Country('AG', 'أنتيغوا', 'Antigua and Barbuda'),
  Country('KN', 'سانت كيتس', 'Saint Kitts and Nevis'),
  Country('DM', 'دومينيكا', 'Dominica'),
  Country('CO', 'كولومبيا', 'Colombia'),
  Country('VE', 'فنزويلا', 'Venezuela'),
  Country('EC', 'الإكوادور', 'Ecuador'),
  Country('PE', 'بيرو', 'Peru'),
  Country('BR', 'البرازيل', 'Brazil'),
  Country('BO', 'بوليفيا', 'Bolivia'),
  Country('PY', 'باراغواي', 'Paraguay'),
  Country('UY', 'أوروغواي', 'Uruguay'),
  Country('AR', 'الأرجنتين', 'Argentina'),
  Country('CL', 'تشيلي', 'Chile'),
  Country('GY', 'غيانا', 'Guyana'),
  Country('SR', 'سورينام', 'Suriname'),
  Country('NG', 'نيجيريا', 'Nigeria'),
  Country('GH', 'غانا', 'Ghana'),
  Country('CI', 'ساحل العاج', 'Côte d\'Ivoire'),
  Country('SN', 'السنغال', 'Senegal'),
  Country('ML', 'مالي', 'Mali'),
  Country('NE', 'النيجر', 'Niger'),
  Country('TD', 'تشاد', 'Chad'),
  Country('CM', 'الكاميرون', 'Cameroon'),
  Country('CF', 'أفريقيا الوسطى', 'Central African Republic'),
  Country('GA', 'الغابون', 'Gabon'),
  Country('CG', 'الكونغو', 'Congo'),
  Country('CD', 'الكونغو الديمقراطية', 'DR Congo'),
  Country('AO', 'أنغولا', 'Angola'),
  Country('ZM', 'زامبيا', 'Zambia'),
  Country('ZW', 'زيمبابوي', 'Zimbabwe'),
  Country('MZ', 'موزمبيق', 'Mozambique'),
  Country('MW', 'مالاوي', 'Malawi'),
  Country('TZ', 'تنزانيا', 'Tanzania'),
  Country('KE', 'كينيا', 'Kenya'),
  Country('UG', 'أوغندا', 'Uganda'),
  Country('RW', 'رواندا', 'Rwanda'),
  Country('BI', 'بوروندي', 'Burundi'),
  Country('ET', 'إثيوبيا', 'Ethiopia'),
  Country('ER', 'إريتريا', 'Eritrea'),
  Country('SS', 'جنوب السودان', 'South Sudan'),
  Country('ZA', 'جنوب أفريقيا', 'South Africa'),
  Country('NA', 'ناميبيا', 'Namibia'),
  Country('BW', 'بوتسوانا', 'Botswana'),
  Country('LS', 'ليسوتو', 'Lesotho'),
  Country('SZ', 'إسواتيني', 'Eswatini'),
  Country('MG', 'مدغشقر', 'Madagascar'),
  Country('MU', 'موريشيوس', 'Mauritius'),
  Country('SC', 'سيشل', 'Seychelles'),
  Country('GM', 'غامبيا', 'Gambia'),
  Country('GN', 'غينيا', 'Guinea'),
  Country('GW', 'غينيا بيساو', 'Guinea-Bissau'),
  Country('SL', 'سيراليون', 'Sierra Leone'),
  Country('LR', 'ليبيريا', 'Liberia'),
  Country('TG', 'توغو', 'Togo'),
  Country('BJ', 'بنين', 'Benin'),
  Country('BF', 'بوركينا فاسو', 'Burkina Faso'),
  Country('CV', 'الرأس الأخضر', 'Cabo Verde'),
  Country('ST', 'ساو تومي', 'São Tomé and Príncipe'),
  Country('GQ', 'غينيا الاستوائية', 'Equatorial Guinea'),
  Country('AU', 'أستراليا', 'Australia'),
  Country('NZ', 'نيوزيلندا', 'New Zealand'),
  Country('PG', 'بابوا غينيا الجديدة', 'Papua New Guinea'),
  Country('FJ', 'فيجي', 'Fiji'),
  Country('SB', 'جزر سليمان', 'Solomon Islands'),
  Country('VU', 'فانواتو', 'Vanuatu'),
  Country('WS', 'ساموا', 'Samoa'),
  Country('TO', 'تونغا', 'Tonga'),
  Country('KI', 'كيريباتي', 'Kiribati'),
  Country('TV', 'توفالو', 'Tuvalu'),
  Country('NR', 'ناورو', 'Nauru'),
  Country('PW', 'بالاو', 'Palau'),
  Country('MH', 'جزر مارشال', 'Marshall Islands'),
  Country('FM', 'ميكرونيزيا', 'Micronesia'),
];

// ---------------------------------------------------------------------------
//  رسم العلم — قماش مموّج على عمود، بإيموجي العلم (بدون أي أصول)
// ---------------------------------------------------------------------------
void _paintFlagEmoji(Canvas c, String iso, Rect r) {
  final cc = iso.toUpperCase().codeUnits.map((u) => 0x1F1E6 + (u - 65)).toList();
  final flag = String.fromCharCodes(cc);
  final tp = TextPainter(
    text: TextSpan(text: flag, style: TextStyle(fontSize: r.height * 1.34)),
    textDirection: TextDirection.ltr,
  )..layout();
  tp.paint(c, Offset(r.left + (r.width - tp.width) / 2, r.top + (r.height - tp.height) / 2));
}

void drawFlagCloth(Canvas c, Rect r, String iso, double t) {
  final cloth = RRect.fromRectAndRadius(r, Radius.circular(r.height * 0.07));
  c.drawRRect(cloth, _fill(const Color(0x33FFFFFF)));
  const slices = 9;
  for (var i = 0; i < slices; i++) {
    final y = r.top + r.height * i / slices;
    final hh = r.height / slices + 0.6;
    final dx = math.sin(t * 3.2 + i * 0.55) * (0.8 + i * 0.5);
    c.save();
    c.clipRect(Rect.fromLTWH(r.left - 2, y, r.width + 4, hh));
    _paintFlagEmoji(c, iso, Rect.fromLTWH(r.left + dx, r.top, r.width, r.height));
    c.restore();
  }
  c.drawRRect(cloth, _stroke(const Color(0x44FFFFFF), 1));
}

// ---------------------------------------------------------------------------
//  الرسّامات — كل حاجة مرسومة بالكود
// ---------------------------------------------------------------------------
Paint _fill(Color c) => Paint()
  ..color = c
  ..isAntiAlias = true;

Paint _stroke(Color c, double w) => Paint()
  ..color = c
  ..style = PaintingStyle.stroke
  ..strokeWidth = w
  ..strokeCap = StrokeCap.round
  ..isAntiAlias = true;

Paint _glow(Color c, double sigma) => Paint()
  ..color = c
  ..maskFilter = MaskFilter.blur(BlurStyle.normal, sigma)
  ..isAntiAlias = true;

// كرة كوكب مسطحة بإضاءة ناعمة + تفاصيل حسب الشكل
void drawPlanet(Canvas c, Rect r, Dest d, {double rot = 0}) {
  final rad = r.width / 2;
  final cen = r.center;
  final base = d.groundA;
  // هالة ناعمة
  c.drawCircle(
    cen,
    rad * 1.06,
    _glow(base.withValues(alpha: 0.35), rad * 0.30),
  );
  // الجسم
  final sh = RadialGradient(
    center: const Alignment(-0.35, -0.38),
    radius: 0.95,
    colors: [
      Color.lerp(base, const Color(0xFFFFFFFF), 0.30)!,
      base,
      Color.lerp(base, const Color(0xFF000000), 0.45)!,
    ],
    stops: const [0.0, 0.55, 1.0],
  ).createShader(Rect.fromCircle(center: cen, radius: rad));
  c.drawCircle(cen, rad, Paint()..shader = sh);

  c.save();
  c.clipPath(Path()..addOval(Rect.fromCircle(center: cen, radius: rad)));
  final rnd = math.Random(d.id.hashCode & 0x7fffffff);

  void bands(List<Color> cols, double h) {
    for (var i = 0; i < cols.length; i++) {
      final y = cen.dy - rad + (i * h) + h / 2;
      c.drawOval(
        Rect.fromCenter(
          center: Offset(cen.dx, y),
          width: rad * 2.2,
          height: h * (1.1 + rnd.nextDouble() * 0.5),
        ),
        _fill(cols[i]),
      );
    }
  }

  void craters(int n, Color col) {
    for (var i = 0; i < n; i++) {
      final a = rnd.nextDouble() * math.pi * 2;
      final rr = math.sqrt(rnd.nextDouble()) * rad * 0.86;
      final p = Offset(cen.dx + math.cos(a) * rr, cen.dy + math.sin(a) * rr);
      final s = rad * (0.05 + rnd.nextDouble() * 0.13);
      c.drawCircle(p, s, _fill(col.withValues(alpha: 0.30)));
      c.drawCircle(p.translate(-s * 0.12, -s * 0.12), s * 0.72, _fill(col.withValues(alpha: 0.22)));
    }
  }

  void cracks(int n, Color col) {
    for (var i = 0; i < n; i++) {
      final a = rnd.nextDouble() * math.pi * 2;
      final rr = rnd.nextDouble() * rad * 0.8;
      var p = Offset(cen.dx + math.cos(a) * rr, cen.dy + math.sin(a) * rr);
      final path = Path()..moveTo(p.dx, p.dy);
      for (var k = 0; k < 3; k++) {
        p = p.translate((rnd.nextDouble() - 0.5) * rad * 0.7, (rnd.nextDouble() - 0.5) * rad * 0.7);
        path.lineTo(p.dx, p.dy);
      }
      c.drawPath(path, _stroke(col.withValues(alpha: 0.55), rad * 0.02));
    }
  }

  switch (d.look) {
    case 1: // الزهرة
      bands([
        const Color(0x33FFF0C0), const Color(0x22FFFFFF), const Color(0x33FFE08A),
        const Color(0x22FFF6D0), const Color(0x33FFD870),
      ], rad * 0.42);
      break;
    case 2: // الأرض
      // محيط أزرق كأساس
      c.drawCircle(cen, rad, _fill(const Color(0xFF17539B)));
      c.drawCircle(
        Offset(cen.dx - rad * 0.22, cen.dy - rad * 0.26),
        rad * 0.62,
        _fill(const Color(0x33208FD0)),
      );
      for (var i = 0; i < 5; i++) {
        final p = Offset(cen.dx + (rnd.nextDouble() - 0.5) * rad * 1.5,
            cen.dy + (rnd.nextDouble() - 0.5) * rad * 1.5);
        c.drawCircle(p, rad * (0.12 + rnd.nextDouble() * 0.22), _fill(const Color(0xFF2F7A45)));
      }
      for (var i = 0; i < 7; i++) {
        final p = Offset(cen.dx + (rnd.nextDouble() - 0.5) * rad * 1.8,
            cen.dy + (rnd.nextDouble() - 0.5) * rad * 1.6);
        c.drawOval(
          Rect.fromCenter(center: p, width: rad * (0.5 + rnd.nextDouble()), height: rad * 0.16),
          _fill(const Color(0x88FFFFFF)),
        );
      }
      break;
    case 3: // المريخ
      for (var i = 0; i < 6; i++) {
        final y = cen.dy - rad + rnd.nextDouble() * rad * 2;
        c.drawOval(
          Rect.fromCenter(center: Offset(cen.dx, y), width: rad * 2.2, height: rad * 0.22),
          _fill(const Color(0x22FFFFFF)),
        );
      }
      craters(6, const Color(0xFF6B3018));
      break;
    case 4: // المشتري
      bands([
        const Color(0x55FFFFFF), const Color(0x33A8794A), const Color(0x44FFFFFF),
        const Color(0x33C08A55), const Color(0x55FFFFFF), const Color(0x33A8794A),
      ], rad * 0.34);
      c.drawOval(
        Rect.fromCenter(center: Offset(cen.dx + rad * 0.32, cen.dy + rad * 0.18),
            width: rad * 0.55, height: rad * 0.30),
        _fill(const Color(0xFFB06A3A)),
      );
      break;
    case 5: // زحل + حلقات
      bands([
        const Color(0x55FFFFFF), const Color(0x33C9A66B), const Color(0x44FFFFFF),
        const Color(0x33B08A4E), const Color(0x44FFFFFF),
      ], rad * 0.40);
      break;
    case 6: // أورانوس
      bands([
        const Color(0x44FFFFFF), const Color(0x336FD0D6), const Color(0x44FFFFFF),
        const Color(0x3360C0C8),
      ], rad * 0.50);
      break;
    case 7: // نبتون
      bands([
        const Color(0x332F55B0), const Color(0x44FFFFFF), const Color(0x332F55B0),
        const Color(0x44E8F0FF),
      ], rad * 0.46);
      c.drawOval(
        Rect.fromCenter(center: Offset(cen.dx - rad * 0.25, cen.dy + rad * 0.2),
            width: rad * 0.45, height: rad * 0.25),
        _fill(const Color(0xAA10265E)),
      );
      break;
    case 8: // بلوتو
      c.drawOval(
        Rect.fromCenter(center: cen, width: rad * 1.2, height: rad * 1.0),
        _fill(const Color(0x88F0E6D2)),
      );
      craters(5, const Color(0xFF6B6055));
      break;
    case 9: // القمر
      craters(14, const Color(0xFF4A4A4A));
      break;
    case 10: // تيتان
      bands([
        const Color(0x44FFD9A0), const Color(0x33C88A3A), const Color(0x44FFD9A0),
      ], rad * 0.55);
      break;
    case 11: // أوروبا
      cracks(9, const Color(0xFF6E93B0));
      break;
    case 12: // جانيميد
      for (var i = 0; i < 7; i++) {
        final y = cen.dy - rad + rnd.nextDouble() * rad * 2;
        c.drawLine(
          Offset(cen.dx - rad, y),
          Offset(cen.dx + rad, y + (rnd.nextDouble() - 0.5) * rad * 0.3),
          _stroke(const Color(0x33FFFFFF), rad * 0.03),
        );
      }
      craters(6, const Color(0xFF4E483E));
      break;
    case 13: // آيو
      for (var i = 0; i < 9; i++) {
        final p = Offset(cen.dx + (rnd.nextDouble() - 0.5) * rad * 1.6,
            cen.dy + (rnd.nextDouble() - 0.5) * rad * 1.6);
        c.drawCircle(p, rad * 0.06, _fill(const Color(0xCC7A2A0A)));
        c.drawCircle(p, rad * 0.13, _glow(const Color(0x55FF8A2E), rad * 0.10));
      }
      break;
    case 14: // إنسيلادوس
      for (var i = 0; i < 4; i++) {
        final x = cen.dx - rad * 0.6 + i * rad * 0.4;
        c.drawLine(Offset(x, cen.dy - rad * 0.9), Offset(x + rad * 0.1, cen.dy - rad * 1.25),
            _stroke(const Color(0x66FFFFFF), rad * 0.04));
      }
      cracks(5, const Color(0xFF9FC0D8));
      break;
    case 15: // تريتون
      cracks(7, const Color(0xFFB08898));
      break;
    case 16: // شارون
      craters(8, const Color(0xFF4E4A45));
      break;
    case 17: // كواكب حمراء صخرية
      craters(7, const Color(0xFF24120C));
      bands([const Color(0x22FF7A50), const Color(0x22000000)], rad * 0.6);
      break;
    case 18: // كبلر 452b
      for (var i = 0; i < 4; i++) {
        final p = Offset(cen.dx + (rnd.nextDouble() - 0.5) * rad * 1.4,
            cen.dy + (rnd.nextDouble() - 0.5) * rad * 1.4);
        c.drawCircle(p, rad * (0.15 + rnd.nextDouble() * 0.2), _fill(const Color(0xFF2E5A3A)));
      }
      for (var i = 0; i < 5; i++) {
        final p = Offset(cen.dx + (rnd.nextDouble() - 0.5) * rad * 1.6,
            cen.dy + (rnd.nextDouble() - 0.5) * rad * 1.4);
        c.drawOval(
          Rect.fromCenter(center: p, width: rad * 0.7, height: rad * 0.18),
          _fill(const Color(0x77FFFFFF)),
        );
      }
      break;
    case 19:
      bands([
        const Color(0x44E8D8FF), const Color(0x33B8A6C8), const Color(0x44FFFFFF),
        const Color(0x33A898C8),
      ], rad * 0.44);
      break;
    case 20:
      bands([
        const Color(0x332E4FD6), const Color(0x44FFFFFF), const Color(0x332E4FD6),
      ], rad * 0.50);
      break;
    case 21:
      bands([
        const Color(0x66FFFFFF), const Color(0x33B9C8FF), const Color(0x66FFFFFF),
      ], rad * 0.40);
      break;
    case 22: // حمم
      cracks(10, const Color(0xFFFFB347));
      for (var i = 0; i < 6; i++) {
        final p = Offset(cen.dx + (rnd.nextDouble() - 0.5) * rad * 1.5,
            cen.dy + (rnd.nextDouble() - 0.5) * rad * 1.5);
        c.drawCircle(p, rad * 0.10, _glow(const Color(0xAAFF7A2E), rad * 0.16));
      }
      break;
    case 23:
      bands([
        const Color(0x445B2A6B), const Color(0x33E8C8FF), const Color(0x445B2A6B),
      ], rad * 0.48);
      break;
    default: // صخري بفوهات
      craters(12, const Color(0xFF4A443C));
  }
  c.restore();

  // حلقات زحل
  if (d.look == 5) {
    c.save();
    c.translate(cen.dx, cen.dy);
    c.rotate(-0.35);
    for (var i = 0; i < 3; i++) {
      final rr = rad * (1.25 + i * 0.13);
      c.drawOval(
        Rect.fromCenter(center: Offset.zero, width: rr * 2, height: rr * 0.55),
        _stroke(const Color(0x88E8D8A8), rad * 0.045),
      );
    }
    c.restore();
  }
  // حافة ضوء
  c.drawCircle(
    cen,
    rad,
    _stroke(const Color(0x33FFFFFF), rad * 0.02),
  );
}

class PlanetView extends StatelessWidget {
  final Dest d;
  final double size;
  const PlanetView({super.key, required this.d, this.size = 90});

  @override
  Widget build(BuildContext context) {
    return SizedBox(
      width: size,
      height: size,
      child: CustomPaint(painter: _PlanetPainter(d)),
    );
  }
}

class _PlanetPainter extends CustomPainter {
  final Dest d;
  _PlanetPainter(this.d);
  @override
  void paint(Canvas c, Size s) {
    drawPlanet(c, Offset.zero & s, d);
  }

  @override
  bool shouldRepaint(covariant _PlanetPainter old) => old.d.id != d.id;
}

// ------------------------------- الصاروخ ----------------------------------
class RocketView extends StatelessWidget {
  final Rocket r;
  final double height;
  const RocketView({super.key, required this.r, this.height = 110});

  @override
  Widget build(BuildContext context) {
    return SizedBox(
      width: height * 0.55,
      height: height,
      child: CustomPaint(painter: _RocketPainter(r)),
    );
  }
}

class _RocketPainter extends CustomPainter {
  final Rocket r;
  _RocketPainter(this.r);

  @override
  void paint(Canvas c, Size s) {
    drawRocket(c, s, r);
  }

  @override
  bool shouldRepaint(covariant _RocketPainter old) => old.r.id != r.id;
}

// يرسم الصاروخ جوه مساحة s (رأسي، القاعدة تحت)
void drawRocket(Canvas c, Size s, Rocket r, {double glow = 1}) {
  final w = s.width;
  final h = s.height;
  final cx = w / 2;
  final bodyW = w * (r.style == 4 ? 0.26 : 0.34);
  final baseY = h * 0.94;
  final topY = h * 0.06;
  final bodyTop = topY + h * 0.12;

  final body = _fill(r.body);
  final dark = _fill(Color.lerp(r.body, const Color(0xFF000000), 0.35)!);
  final accent = _fill(r.accent);

  // هالة خفيفة
  if (glow > 0) {
    c.drawOval(
      Rect.fromCenter(center: Offset(cx, baseY), width: w * 0.9, height: h * 0.10),
      _glow(r.body.withValues(alpha: 0.35), w * 0.12),
    );
  }

  // دعامات جانبية (boosters)
  if (r.boosters > 0 && r.style != 4) {
    final n = math.min(r.boosters, 2);
    for (var i = 0; i < n; i++) {
      final dir = i == 0 ? -1.0 : 1.0;
      final bx = cx + dir * bodyW * 1.05;
      final bh = h * (r.style == 2 ? 0.52 : 0.40);
      final by = baseY - bh;
      c.drawRRect(
        RRect.fromRectAndRadius(
          Rect.fromLTWH(bx - bodyW * 0.32, by, bodyW * 0.64, bh),
          Radius.circular(bodyW * 0.30),
        ),
        i == 0 ? accent : _fill(Color.lerp(r.accent, const Color(0xFF000000), 0.25)!),
      );
      // فوهة الدعامة
      c.drawRect(Rect.fromLTWH(bx - bodyW * 0.22, baseY - h * 0.02, bodyW * 0.44, h * 0.02), dark);
    }
  }

  // جسم المرحلة
  final bodyRect = Rect.fromLTRB(cx - bodyW / 2, bodyTop, cx + bodyW / 2, baseY - h * 0.04);
  c.drawRect(bodyRect, body);
  // إضاءة جانبية
  c.drawRect(
    Rect.fromLTRB(bodyRect.left, bodyRect.top, bodyRect.left + bodyW * 0.18, bodyRect.bottom),
    _fill(const Color(0x22FFFFFF)),
  );
  c.drawRect(
    Rect.fromLTRB(bodyRect.right - bodyW * 0.16, bodyRect.top, bodyRect.right, bodyRect.bottom),
    _fill(const Color(0x22000000)),
  );

  // مخروط الرأس
  final nose = Path()
    ..moveTo(cx - bodyW / 2, bodyTop)
    ..quadraticBezierTo(cx - bodyW * 0.30, topY + h * 0.01, cx, topY)
    ..quadraticBezierTo(cx + bodyW * 0.30, topY + h * 0.01, cx + bodyW / 2, bodyTop)
    ..close();
  c.drawPath(nose, _fill(Color.lerp(r.body, const Color(0xFFFFFFFF), 0.35)!));
  c.drawPath(nose, _stroke(dark.color.withValues(alpha: 0.4), 1));

  // زعانف
  final finH = h * 0.14;
  final finW = bodyW * 0.62;
  final finL = Path()
    ..moveTo(cx - bodyW / 2, baseY - finH - h * 0.04)
    ..lineTo(cx - bodyW / 2 - finW, baseY - h * 0.02)
    ..lineTo(cx - bodyW / 2, baseY - h * 0.02)
    ..close();
  final finR = Path()
    ..moveTo(cx + bodyW / 2, baseY - finH - h * 0.04)
    ..lineTo(cx + bodyW / 2 + finW, baseY - h * 0.02)
    ..lineTo(cx + bodyW / 2, baseY - h * 0.02)
    ..close();
  c.drawPath(finL, dark);
  c.drawPath(finR, dark);

  // تفاصيل حسب النوع
  switch (r.style) {
    case 0: // V-2 مربعات
      for (var i = 0; i < 6; i++) {
        final y = bodyTop + (i * (bodyRect.height / 6));
        if (i.isEven) {
          c.drawRect(Rect.fromLTWH(bodyRect.left, y, bodyW / 2, bodyRect.height / 6), accent);
        } else {
          c.drawRect(Rect.fromLTWH(cx, y, bodyW / 2, bodyRect.height / 6), accent);
        }
      }
      break;
    case 2: // شرائط عريضة
      c.drawRect(Rect.fromLTWH(bodyRect.left, bodyRect.top + bodyRect.height * 0.30, bodyW, h * 0.05), accent);
      c.drawRect(Rect.fromLTWH(bodyRect.left, bodyRect.top + bodyRect.height * 0.72, bodyW, h * 0.03), dark);
      break;
    case 3: // ساترن: شرائط سودا وبيضا
      c.drawRect(Rect.fromLTWH(bodyRect.left, bodyRect.top + bodyRect.height * 0.12, bodyW, h * 0.035), accent);
      c.drawRect(Rect.fromLTWH(bodyRect.left, bodyRect.top + bodyRect.height * 0.55, bodyW, h * 0.05), accent);
      c.drawRect(Rect.fromLTWH(bodyRect.left, bodyRect.top + bodyRect.height * 0.85, bodyW, h * 0.02), dark);
      for (var i = 0; i < 4; i++) {
        final y = bodyRect.top + bodyRect.height * (0.30 + i * 0.06);
        c.drawRect(Rect.fromLTWH(bodyRect.left, y, bodyW * 0.25, h * 0.012), dark);
      }
      break;
    case 4: // مكوك: خزان برتقالي + مكوك أبيض
      c.drawRect(bodyRect, _fill(r.accent));
      c.drawRRect(
        RRect.fromRectAndRadius(
          Rect.fromLTRB(cx - bodyW * 0.30, topY + h * 0.02, cx + bodyW * 0.30, baseY - h * 0.30),
          Radius.circular(bodyW * 0.18),
        ),
        _fill(r.body),
      );
      break;
    case 6: // ستارشيب: ستانلس + زعانف
      c.drawRect(Rect.fromLTWH(bodyRect.left, bodyRect.top, bodyW * 0.10, bodyRect.height), _fill(const Color(0x33FFFFFF)));
      final flap = Path()
        ..moveTo(cx - bodyW / 2, bodyTop + h * 0.10)
        ..lineTo(cx - bodyW / 2 - bodyW * 0.35, bodyTop + h * 0.06)
        ..lineTo(cx - bodyW / 2, bodyTop + h * 0.20)
        ..close();
      c.drawPath(flap, dark);
      final flap2 = Path()
        ..moveTo(cx + bodyW / 2, baseY - h * 0.22)
        ..lineTo(cx + bodyW / 2 + bodyW * 0.32, baseY - h * 0.16)
        ..lineTo(cx + bodyW / 2, baseY - h * 0.10)
        ..close();
      c.drawPath(flap2, dark);
      break;
    case 7: // SLS برتقالي + دعامات بيضا
      c.drawRect(bodyRect, _fill(r.body));
      break;
    case 8: // تلات قلوب
      c.drawRect(bodyRect, _fill(r.body));
      c.drawRect(Rect.fromLTWH(bodyRect.left, bodyRect.top + bodyRect.height * 0.55, bodyW, h * 0.04), accent);
      break;
    default: // حديث: شريط رفيع
      c.drawRect(Rect.fromLTWH(bodyRect.left, bodyRect.top + bodyRect.height * 0.22, bodyW, h * 0.018), accent);
      c.drawRect(Rect.fromLTWH(bodyRect.left, bodyRect.top + bodyRect.height * 0.80, bodyW, h * 0.014), accent);
  }

  // فوهة المحرك
  final bellW = bodyW * 0.72;
  final bell = Path()
    ..moveTo(cx - bellW * 0.34, baseY - h * 0.04)
    ..lineTo(cx - bellW * 0.5, baseY)
    ..lineTo(cx + bellW * 0.5, baseY)
    ..lineTo(cx + bellW * 0.34, baseY - h * 0.04)
    ..close();
  c.drawPath(bell, _fill(const Color(0xFF2A2E36)));
}

// ------------------------------- البدلة ----------------------------------
class SuitView extends StatelessWidget {
  final Suit s;
  final double height;
  const SuitView({super.key, required this.s, this.height = 110});

  @override
  Widget build(BuildContext context) {
    return SizedBox(
      width: height * 0.62,
      height: height,
      child: CustomPaint(painter: _SuitPainter(s)),
    );
  }
}

class _SuitPainter extends CustomPainter {
  final Suit s;
  _SuitPainter(this.s);
  @override
  void paint(Canvas c, Size size) => drawSuit(c, size, s);
  @override
  bool shouldRepaint(covariant _SuitPainter old) => old.s.id != s.id;
}

void drawSuit(Canvas c, Size s, Suit su) {
  final w = s.width;
  final h = s.height;
  final cx = w / 2;
  final main = _fill(su.main);
  final acc = _fill(su.accent);
  final dark = _fill(Color.lerp(su.main, const Color(0xFF000000), 0.45)!);

  // هالة
  c.drawOval(
    Rect.fromCenter(center: Offset(cx, h * 0.96), width: w * 0.8, height: h * 0.06),
    _glow(su.main.withValues(alpha: 0.30), w * 0.10),
  );

  final headR = w * 0.15;
  final headY = h * 0.13;

  // شنطة الظهر
  c.drawRRect(
    RRect.fromRectAndRadius(
      Rect.fromLTWH(cx - w * 0.20, h * 0.24, w * 0.40, h * 0.30),
      Radius.circular(w * 0.05),
    ),
    _fill(Color.lerp(su.main, const Color(0xFF000000), 0.25)!),
  );

  // الجسم
  c.drawRRect(
    RRect.fromRectAndRadius(
      Rect.fromLTWH(cx - w * 0.17, h * 0.24, w * 0.34, h * 0.36),
      Radius.circular(w * 0.07),
    ),
    main,
  );
  // دراعات
  c.drawRRect(
    RRect.fromRectAndRadius(
      Rect.fromLTWH(cx - w * 0.28, h * 0.26, w * 0.11, h * 0.30),
      Radius.circular(w * 0.05),
    ),
    main,
  );
  c.drawRRect(
    RRect.fromRectAndRadius(
      Rect.fromLTWH(cx + w * 0.17, h * 0.26, w * 0.11, h * 0.30),
      Radius.circular(w * 0.05),
    ),
    main,
  );
  // أرجل
  c.drawRRect(
    RRect.fromRectAndRadius(
      Rect.fromLTWH(cx - w * 0.15, h * 0.58, w * 0.13, h * 0.36),
      Radius.circular(w * 0.05),
    ),
    main,
  );
  c.drawRRect(
    RRect.fromRectAndRadius(
      Rect.fromLTWH(cx + w * 0.02, h * 0.58, w * 0.13, h * 0.36),
      Radius.circular(w * 0.05),
    ),
    main,
  );
  // جزمة
  c.drawRRect(
    RRect.fromRectAndRadius(
      Rect.fromLTWH(cx - w * 0.16, h * 0.90, w * 0.15, h * 0.06),
      Radius.circular(w * 0.02),
    ),
    dark,
  );
  c.drawRRect(
    RRect.fromRectAndRadius(
      Rect.fromLTWH(cx + w * 0.01, h * 0.90, w * 0.15, h * 0.06),
      Radius.circular(w * 0.02),
    ),
    dark,
  );
  // شرايط لون
  if (su.style == 1) {
    c.drawRect(Rect.fromLTWH(cx - w * 0.17, h * 0.34, w * 0.34, h * 0.03), acc);
    c.drawRect(Rect.fromLTWH(cx - w * 0.15, h * 0.70, w * 0.13, h * 0.03), acc);
    c.drawRect(Rect.fromLTWH(cx + w * 0.02, h * 0.70, w * 0.13, h * 0.03), acc);
  } else if (su.style == 2) {
    c.drawRect(Rect.fromLTWH(cx - w * 0.17, h * 0.30, w * 0.34, h * 0.02), acc);
    c.drawRect(Rect.fromLTWH(cx - w * 0.05, h * 0.28, w * 0.10, h * 0.30), acc);
  } else if (su.style == 3) {
    c.drawRect(Rect.fromLTWH(cx - w * 0.28, h * 0.30, w * 0.06, h * 0.24), acc);
    c.drawRect(Rect.fromLTWH(cx + w * 0.22, h * 0.30, w * 0.06, h * 0.24), acc);
  } else if (su.style == 4) {
    c.drawRect(Rect.fromLTWH(cx - w * 0.17, h * 0.40, w * 0.34, h * 0.03), acc);
    c.drawCircle(Offset(cx, h * 0.36), w * 0.045, acc);
  } else if (su.style == 5) {
    c.drawRect(Rect.fromLTWH(cx - w * 0.17, h * 0.32, w * 0.34, h * 0.025), dark);
  } else {
    c.drawCircle(Offset(cx - w * 0.06, h * 0.34), w * 0.025, acc);
    c.drawCircle(Offset(cx + w * 0.06, h * 0.34), w * 0.025, acc);
  }

  // الخوذة
  c.drawCircle(Offset(cx, headY), headR * 1.18, _fill(Color.lerp(su.main, const Color(0xFFFFFFFF), 0.25)!));
  c.drawCircle(Offset(cx, headY), headR, _fill(su.visor));
  c.drawCircle(
    Offset(cx - headR * 0.3, headY - headR * 0.35),
    headR * 0.32,
    _fill(const Color(0x55FFFFFF)),
  );
  // وصلة الرقبة
  c.drawRect(Rect.fromLTWH(cx - w * 0.07, h * 0.20, w * 0.14, h * 0.05), dark);
}


// ---------------------------------------------------------------------------
//  عناصر واجهة مشتركة
// ---------------------------------------------------------------------------
class Stars extends StatelessWidget {
  final int seed;
  const Stars({super.key, this.seed = 7});
  @override
  Widget build(BuildContext context) => CustomPaint(painter: _StarsPainter(seed));
}

class _StarsPainter extends CustomPainter {
  final int seed;
  _StarsPainter(this.seed);
  @override
  void paint(Canvas c, Size s) {
    final r = math.Random(seed);
    for (var i = 0; i < 90; i++) {
      final x = r.nextDouble() * s.width;
      final y = r.nextDouble() * s.height;
      final rr = r.nextDouble() * 1.6 + 0.3;
      c.drawCircle(Offset(x, y), rr, _fill(const Color(0xFFFFFFFF).withValues(alpha: 0.15 + r.nextDouble() * 0.55)));
    }
  }

  @override
  bool shouldRepaint(covariant _StarsPainter old) => false;
}

class Bg extends StatelessWidget {
  final Widget child;
  final Color? top;
  final Color? bottom;
  const Bg({super.key, required this.child, this.top, this.bottom});
  @override
  Widget build(BuildContext context) {
    return Container(
      decoration: BoxDecoration(
        gradient: LinearGradient(
          begin: Alignment.topCenter,
          end: Alignment.bottomCenter,
          colors: [top ?? P.navy, bottom ?? P.navy2],
        ),
      ),
      child: Stack(children: [
        const Positioned.fill(child: Stars()),
        Positioned.fill(child: child),
      ]),
    );
  }
}

class Panel extends StatelessWidget {
  final Widget child;
  final EdgeInsets pad;
  final Color? color;
  const Panel({super.key, required this.child, this.pad = const EdgeInsets.all(14), this.color});
  @override
  Widget build(BuildContext context) {
    return Container(
      padding: pad,
      decoration: BoxDecoration(
        color: color ?? P.card.withValues(alpha: 0.92),
        borderRadius: BorderRadius.circular(18),
        border: Border.all(color: P.line.withValues(alpha: 0.9)),
      ),
      child: child,
    );
  }
}

class BigBtn extends StatelessWidget {
  final String label;
  final String? sub;
  final VoidCallback? onTap;
  final Color color;
  final IconData? icon;
  const BigBtn({super.key, required this.label, this.sub, this.onTap, this.color = P.cyan, this.icon});

  @override
  Widget build(BuildContext context) {
    return GestureDetector(
      onTap: onTap,
      child: Container(
        width: double.infinity,
        padding: const EdgeInsets.symmetric(horizontal: 18, vertical: 16),
        decoration: BoxDecoration(
          color: P.card,
          borderRadius: BorderRadius.circular(18),
          border: Border.all(color: color.withValues(alpha: onTap == null ? 0.25 : 0.75), width: 1.4),
          boxShadow: onTap == null
              ? null
              : [BoxShadow(color: color.withValues(alpha: 0.16), blurRadius: 18, spreadRadius: 1)],
        ),
        child: Row(children: [
          if (icon != null) ...[
            Icon(icon, color: onTap == null ? P.dim : color, size: 22),
            const SizedBox(width: 12),
          ],
          Expanded(
            child: Column(
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                Text(label,
                    style: TextStyle(
                        fontSize: 17,
                        fontWeight: FontWeight.w700,
                        color: onTap == null ? P.dim : P.ink)),
                if (sub != null)
                  Padding(
                    padding: const EdgeInsets.only(top: 3),
                    child: Text(sub!, style: const TextStyle(fontSize: 12, color: P.dim)),
                  ),
              ],
            ),
          ),
          if (onTap != null) Icon(Icons.arrow_forward_ios, size: 14, color: color),
        ]),
      ),
    );
  }
}

class Chip extends StatelessWidget {
  final String text;
  final Color color;
  final IconData? icon;
  const Chip({super.key, required this.text, this.color = P.gold, this.icon});
  @override
  Widget build(BuildContext context) {
    return Container(
      padding: const EdgeInsets.symmetric(horizontal: 10, vertical: 6),
      decoration: BoxDecoration(
        color: color.withValues(alpha: 0.12),
        borderRadius: BorderRadius.circular(30),
        border: Border.all(color: color.withValues(alpha: 0.55)),
      ),
      child: Row(mainAxisSize: MainAxisSize.min, children: [
        if (icon != null) ...[Icon(icon, size: 14, color: color), const SizedBox(width: 5)],
        Text(text, style: TextStyle(color: color, fontSize: 12.5, fontWeight: FontWeight.w700)),
      ]),
    );
  }
}

class TabHead extends StatelessWidget {
  final String title;
  final VoidCallback? onBack;
  final List<Widget> actions;
  const TabHead({super.key, required this.title, this.onBack, this.actions = const []});

  @override
  Widget build(BuildContext context) {
    return Row(children: [
      if (onBack != null)
        IconButton(
          onPressed: onBack,
          icon: const Icon(Icons.arrow_back, color: P.ink),
        ),
      Expanded(
        child: Text(title,
            style: const TextStyle(fontSize: 19, fontWeight: FontWeight.w800, color: P.ink)),
      ),
      ...actions,
    ]);
  }
}

// ---------------------------------------------------------------------------
//  شاشة المقدمة (مرة واحدة بس)
// ---------------------------------------------------------------------------
class IntroScreen extends StatelessWidget {
  const IntroScreen({super.key});

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      body: Bg(
        child: SafeArea(
          child: Padding(
            padding: const EdgeInsets.fromLTRB(22, 18, 22, 18),
            child: Column(
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                Row(children: [
                  const Icon(Icons.public, color: P.cyan, size: 20),
                  const SizedBox(width: 8),
                  Text(L.t('app'),
                      style: const TextStyle(color: P.cyan, fontSize: 13, letterSpacing: 2)),
                ]),
                const Spacer(),
                Center(child: PlanetView(d: kDests[2], size: 150)),
                const SizedBox(height: 26),
                Text(L.t('introTitle'),
                    style: const TextStyle(fontSize: 26, fontWeight: FontWeight.w900, color: P.ink)),
                const SizedBox(height: 14),
                Text(
                  L.t('introBody'),
                  style: const TextStyle(fontSize: 15, height: 1.9, color: P.dim),
                ),
                const Spacer(),
                BigBtn(
                  label: L.t('start'),
                  icon: Icons.rocket_launch,
                  color: P.green,
                  onTap: () {
                    Save.i.introSeen = true;
                    Save.i.touch();
                    Sfx.i.click();
                    Navigator.of(context).pushReplacement(
                      MaterialPageRoute(builder: (_) => const MenuScreen()),
                    );
                  },
                ),
              ],
            ),
          ),
        ),
      ),
    );
  }
}

// ---------------------------------------------------------------------------
//  القائمة الرئيسية
// ---------------------------------------------------------------------------
class MenuScreen extends StatelessWidget {
  const MenuScreen({super.key});

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      body: Bg(
        child: SafeArea(
          child: Padding(
            padding: const EdgeInsets.fromLTRB(20, 14, 20, 18),
            child: AnimatedBuilder(
              animation: Save.i,
              builder: (context, _) {
                final s = Save.i;
                return Column(
                  crossAxisAlignment: CrossAxisAlignment.start,
                  children: [
                    Row(children: [
                      Chip(text: '${s.coins}', color: P.gold, icon: Icons.monetization_on),
                      const SizedBox(width: 8),
                      Chip(text: '${s.score}', color: P.cyan, icon: Icons.star),
                    ]),
                    const SizedBox(height: 26),
                    Center(child: PlanetView(d: kDests[4], size: 118)),
                    const SizedBox(height: 10),
                    Center(
                      child: Text(L.t('app'),
                          style: const TextStyle(
                              fontSize: 30, fontWeight: FontWeight.w900, color: P.ink)),
                    ),
                    Center(
                      child: Text(
                        Save.i.ar ? 'رحلة من المحطة للسطح' : 'From the station to the surface',
                        style: const TextStyle(fontSize: 12.5, color: P.dim, letterSpacing: 1),
                      ),
                    ),
                    const Spacer(),
                    BigBtn(
                      label: L.t('play'),
                      icon: Icons.play_arrow_rounded,
                      color: P.green,
                      onTap: () {
                        Sfx.i.click();
                        Navigator.of(context).push(
                          MaterialPageRoute(builder: (_) => const DestGridScreen()),
                        );
                      },
                    ),
                    const SizedBox(height: 10),
                    BigBtn(
                      label: L.t('settings'),
                      icon: Icons.settings,
                      color: P.violet,
                      onTap: () {
                        Sfx.i.click();
                        Navigator.of(context).push(
                          MaterialPageRoute(builder: (_) => const SettingsScreen()),
                        );
                      },
                    ),
                    const SizedBox(height: 10),
                    BigBtn(
                      label: L.t('shop'),
                      icon: Icons.storefront,
                      color: P.gold,
                      onTap: () {
                        Sfx.i.click();
                        Navigator.of(context).push(
                          MaterialPageRoute(builder: (_) => const ShopScreen()),
                        );
                      },
                    ),
                    const SizedBox(height: 14),
                    Row(children: [
                      Expanded(
                        child: Panel(
                          pad: const EdgeInsets.symmetric(horizontal: 10, vertical: 8),
                          child: Row(children: [
                            RocketView(r: s.curRocket, height: 34),
                            const SizedBox(width: 8),
                            Expanded(
                              child: Text(s.curRocket.name,
                                  maxLines: 1,
                                  overflow: TextOverflow.ellipsis,
                                  style: const TextStyle(fontSize: 11.5, color: P.dim)),
                            ),
                          ]),
                        ),
                      ),
                      const SizedBox(width: 8),
                      Expanded(
                        child: Panel(
                          pad: const EdgeInsets.symmetric(horizontal: 10, vertical: 8),
                          child: Row(children: [
                            SuitView(s: s.curSuit, height: 34),
                            const SizedBox(width: 8),
                            Expanded(
                              child: Text(s.curSuit.name,
                                  maxLines: 1,
                                  overflow: TextOverflow.ellipsis,
                                  style: const TextStyle(fontSize: 11.5, color: P.dim)),
                            ),
                          ]),
                        ),
                      ),
                    ]),
                  ],
                );
              },
            ),
          ),
        ),
      ),
    );
  }
}

// ---------------------------------------------------------------------------
//  شبكة الوجهات — 3 تابات
// ---------------------------------------------------------------------------
class DestGridScreen extends StatelessWidget {
  const DestGridScreen({super.key});

  @override
  Widget build(BuildContext context) {
    final planets = kDests.where((d) => d.type == DestType.planet).toList();
    final moons = kDests.where((d) => d.type == DestType.moon).toList();
    final exo = kDests.where((d) => d.type == DestType.exo).toList();
    return DefaultTabController(
      length: 3,
      child: Scaffold(
        body: Bg(
          child: SafeArea(
            child: Column(children: [
              TabHead(title: L.t('chooseDest'), onBack: () => Navigator.of(context).pop()),
              const TabBar(
                labelColor: P.cyan,
                unselectedLabelColor: P.dim,
                indicatorColor: P.cyan,
                indicatorSize: TabBarIndicatorSize.label,
                dividerColor: Colors.transparent,
                labelStyle: TextStyle(fontSize: 13, fontWeight: FontWeight.w700),
                tabs: [
                  Tab(text: 'الكواكب'),
                  Tab(text: 'الأقمار'),
                  Tab(text: 'برّه المجموعة'),
                ],
              ),
              Expanded(
                child: TabBarView(children: [
                  _grid(context, planets),
                  _grid(context, moons),
                  _grid(context, exo),
                ]),
              ),
            ]),
          ),
        ),
      ),
    );
  }

  Widget _grid(BuildContext context, List<Dest> list) {
    return AnimatedBuilder(
      animation: Save.i,
      builder: (context, _) => GridView.builder(
        padding: const EdgeInsets.fromLTRB(14, 14, 14, 24),
        gridDelegate: const SliverGridDelegateWithFixedCrossAxisCount(
          crossAxisCount: 2,
          mainAxisSpacing: 12,
          crossAxisSpacing: 12,
          childAspectRatio: 0.86,
        ),
        itemCount: list.length,
        itemBuilder: (context, i) {
          final d = list[i];
          final h = Save.i.history[d.id];
          return GestureDetector(
            onTap: () {
              Sfx.i.click();
              Navigator.of(context).push(
                MaterialPageRoute(builder: (_) => PrepScreen(d: d)),
              );
            },
            child: Panel(
              pad: const EdgeInsets.all(8),
              child: Column(children: [
                Expanded(child: Center(child: PlanetView(d: d, size: 96))),
                const SizedBox(height: 4),
                Text(
                  d.name,
                  textAlign: TextAlign.center,
                  maxLines: 2,
                  overflow: TextOverflow.ellipsis,
                  style: const TextStyle(
                      fontSize: 12.5, fontWeight: FontWeight.w700, color: P.ink),
                ),
                const SizedBox(height: 3),
                Text(
                  d.gasGiant
                      ? L.t('noSurface')
                      : (h == null ? L.t('never') : '${h[1]} ${L.t('bestScore')}'),
                  style: TextStyle(
                      fontSize: 10,
                      color: d.gasGiant ? P.violet : P.dim),
                ),
              ]),
            ),
          );
        },
      ),
    );
  }
}

// ---------------------------------------------------------------------------
//  المتجر — تاباتين
// ---------------------------------------------------------------------------
class ShopScreen extends StatelessWidget {
  const ShopScreen({super.key});

  @override
  Widget build(BuildContext context) {
    return DefaultTabController(
      length: 2,
      child: Scaffold(
        body: Bg(
          child: SafeArea(
            child: Column(children: [
              TabHead(
                title: L.t('shop'),
                onBack: () => Navigator.of(context).pop(),
                actions: [
                  Padding(
                    padding: const EdgeInsets.only(right: 12),
                    child: AnimatedBuilder(
                      animation: Save.i,
                      builder: (c, _) => Row(children: [
                        Chip(text: '${Save.i.coins}', color: P.gold, icon: Icons.monetization_on),
                        const SizedBox(width: 6),
                        Chip(text: '${Save.i.score}', color: P.cyan, icon: Icons.star),
                      ]),
                    ),
                  ),
                ],
              ),
              const TabBar(
                labelColor: P.gold,
                unselectedLabelColor: P.dim,
                indicatorColor: P.gold,
                dividerColor: Colors.transparent,
                labelStyle: TextStyle(fontSize: 13, fontWeight: FontWeight.w700),
                tabs: [Tab(text: 'الصواريخ'), Tab(text: 'البدل')],
              ),
              Expanded(
                child: TabBarView(children: [
                  _rocketList(context),
                  _suitList(context),
                ]),
              ),
            ]),
          ),
        ),
      ),
    );
  }

  Widget _rocketList(BuildContext context) {
    return AnimatedBuilder(
      animation: Save.i,
      builder: (context, _) {
        final s = Save.i;
        final items = [...kRockets]..sort((a, b) => a.price.compareTo(b.price));
        return ListView.separated(
          padding: const EdgeInsets.fromLTRB(14, 12, 14, 26),
          itemCount: items.length,
          separatorBuilder: (_, __) => const SizedBox(height: 10),
          itemBuilder: (context, i) {
            final r = items[i];
            final owned = s.rockets.contains(r.id);
            final sel = s.rocket == r.id;
            return Panel(
              pad: const EdgeInsets.all(10),
              child: Row(children: [
                SizedBox(
                  width: 46,
                  height: 78,
                  child: RocketView(r: r, height: 74),
                ),
                const SizedBox(width: 12),
                Expanded(
                  child: Column(
                    crossAxisAlignment: CrossAxisAlignment.start,
                    children: [
                      Text(r.name,
                          style: const TextStyle(
                              fontSize: 14, fontWeight: FontWeight.w800, color: P.ink)),
                      const SizedBox(height: 2),
                      Text('${r.year} • ${r.note}',
                          maxLines: 1,
                          overflow: TextOverflow.ellipsis,
                          style: const TextStyle(fontSize: 10.5, color: P.dim)),
                      const SizedBox(height: 6),
                      Text(
                        '${L.t('thrust')} ${r.thrust.toStringAsFixed(0)} kN   •   '
                        '${L.t('heatTol')} ${r.heatK.toStringAsFixed(0)} K',
                        style: const TextStyle(fontSize: 10.5, color: P.cyan),
                      ),
                    ],
                  ),
                ),
                const SizedBox(width: 8),
                _buyBtn(
                  context,
                  price: r.price,
                  owned: owned,
                  selected: sel,
                  canBuy: s.coins >= r.price,
                  onBuy: () {
                    if (s.coins < r.price) return;
                    s.coins -= r.price;
                    s.rockets.add(r.id);
                    s.rocket = r.id;
                    s.touch();
                    Sfx.i.buy();
                  },
                  onUse: () {
                    s.rocket = r.id;
                    s.touch();
                    Sfx.i.click();
                  },
                ),
              ]),
            );
          },
        );
      },
    );
  }

  Widget _suitList(BuildContext context) {
    return AnimatedBuilder(
      animation: Save.i,
      builder: (context, _) {
        final s = Save.i;
        final items = [...kSuits]..sort((a, b) => a.price.compareTo(b.price));
        return ListView.separated(
          padding: const EdgeInsets.fromLTRB(14, 12, 14, 26),
          itemCount: items.length,
          separatorBuilder: (_, __) => const SizedBox(height: 10),
          itemBuilder: (context, i) {
            final su = items[i];
            final owned = s.suits.contains(su.id);
            final sel = s.suit == su.id;
            return Panel(
              pad: const EdgeInsets.all(10),
              child: Row(children: [
                SizedBox(
                  width: 46,
                  height: 78,
                  child: SuitView(s: su, height: 74),
                ),
                const SizedBox(width: 12),
                Expanded(
                  child: Column(
                    crossAxisAlignment: CrossAxisAlignment.start,
                    children: [
                      Text(su.name,
                          style: const TextStyle(
                              fontSize: 14, fontWeight: FontWeight.w800, color: P.ink)),
                      const SizedBox(height: 2),
                      Text('${su.year} • ${su.note}',
                          maxLines: 1,
                          overflow: TextOverflow.ellipsis,
                          style: const TextStyle(fontSize: 10.5, color: P.dim)),
                      const SizedBox(height: 6),
                      Wrap(spacing: 6, runSpacing: 3, children: [
                        _mini('${L.t('thermal')} ${su.thermal.toInt()}', P.orange),
                        _mini('${L.t('pressRate')} ${su.pressure.toInt()}', P.cyan),
                        _mini('${L.t('radRate')} ${su.radiation.toInt()}', P.violet),
                        _mini('${L.t('oxygen')} ${su.oxygen.toInt()}', P.green),
                      ]),
                    ],
                  ),
                ),
                const SizedBox(width: 8),
                _buyBtn(
                  context,
                  price: su.price,
                  owned: owned,
                  selected: sel,
                  canBuy: s.score >= su.price,
                  onBuy: () {
                    if (s.score < su.price) return;
                    s.score -= su.price;
                    s.suits.add(su.id);
                    s.suit = su.id;
                    s.touch();
                    Sfx.i.buy();
                  },
                  onUse: () {
                    s.suit = su.id;
                    s.touch();
                    Sfx.i.click();
                  },
                ),
              ]),
            );
          },
        );
      },
    );
  }

  Widget _mini(String t, Color c) => Container(
        padding: const EdgeInsets.symmetric(horizontal: 6, vertical: 2),
        decoration: BoxDecoration(
          color: c.withValues(alpha: 0.12),
          borderRadius: BorderRadius.circular(6),
          border: Border.all(color: c.withValues(alpha: 0.4)),
        ),
        child: Text(t, style: TextStyle(fontSize: 9.5, color: c, fontWeight: FontWeight.w700)),
      );

  Widget _buyBtn(
    BuildContext context, {
    required int price,
    required bool owned,
    required bool selected,
    required bool canBuy,
    required VoidCallback onBuy,
    required VoidCallback onUse,
  }) {
    if (owned && selected) {
      return Chip(text: L.t('selected'), color: P.green, icon: Icons.check);
    }
    if (owned) {
      return GestureDetector(
        onTap: onUse,
        child: Container(
          padding: const EdgeInsets.symmetric(horizontal: 12, vertical: 8),
          decoration: BoxDecoration(
            color: P.green.withValues(alpha: 0.14),
            borderRadius: BorderRadius.circular(10),
            border: Border.all(color: P.green.withValues(alpha: 0.6)),
          ),
          child: Text(L.t('use'),
              style: const TextStyle(
                  color: P.green, fontSize: 12, fontWeight: FontWeight.w800)),
        ),
      );
    }
    return GestureDetector(
      onTap: canBuy ? onBuy : null,
      child: Container(
        padding: const EdgeInsets.symmetric(horizontal: 10, vertical: 8),
        decoration: BoxDecoration(
          color: (canBuy ? P.gold : P.dim).withValues(alpha: 0.14),
          borderRadius: BorderRadius.circular(10),
          border: Border.all(color: (canBuy ? P.gold : P.dim).withValues(alpha: 0.6)),
        ),
        child: Column(mainAxisSize: MainAxisSize.min, children: [
          Text('$price',
              style: TextStyle(
                  color: canBuy ? P.gold : P.dim,
                  fontSize: 13,
                  fontWeight: FontWeight.w900)),
          Text(canBuy ? L.t('buy') : L.t('insufficient'),
              style: TextStyle(color: canBuy ? P.gold : P.dim, fontSize: 9)),
        ]),
      ),
    );
  }
}

// ---------------------------------------------------------------------------
//  إختيار العلم
// ---------------------------------------------------------------------------
class FlagPickerScreen extends StatefulWidget {
  const FlagPickerScreen({super.key});
  @override
  State<FlagPickerScreen> createState() => _FlagPickerScreenState();
}

class _FlagPickerScreenState extends State<FlagPickerScreen> {
  String q = '';

  @override
  Widget build(BuildContext context) {
    final list = kCountries
        .where((c) =>
            q.isEmpty ||
            c.ar.contains(q) ||
            c.en.toLowerCase().contains(q.toLowerCase()) ||
            c.iso.toLowerCase().contains(q.toLowerCase()))
        .toList();
    return Scaffold(
      body: Bg(
        child: SafeArea(
          child: Column(children: [
            TabHead(
                title: Save.i.ar ? 'العلم' : 'Flag',
                onBack: () => Navigator.of(context).pop()),
            Padding(
              padding: const EdgeInsets.fromLTRB(16, 4, 16, 8),
              child: TextField(
                style: const TextStyle(color: P.ink, fontSize: 13),
                cursorColor: P.cyan,
                onChanged: (v) => setState(() => q = v.trim()),
                decoration: InputDecoration(
                  hintText: Save.i.ar ? 'دوّر على دولة' : 'Search a country',
                  hintStyle: const TextStyle(color: P.dim, fontSize: 12),
                  prefixIcon: const Icon(Icons.search, color: P.dim, size: 18),
                  filled: true,
                  fillColor: P.card,
                  border: OutlineInputBorder(
                    borderRadius: BorderRadius.circular(12),
                    borderSide: BorderSide.none,
                  ),
                ),
              ),
            ),
            Expanded(
              child: GridView.builder(
                padding: const EdgeInsets.fromLTRB(14, 4, 14, 24),
                gridDelegate: const SliverGridDelegateWithFixedCrossAxisCount(
                  crossAxisCount: 3,
                  mainAxisSpacing: 8,
                  crossAxisSpacing: 8,
                  childAspectRatio: 1.15,
                ),
                itemCount: list.length,
                itemBuilder: (context, i) {
                  final co = list[i];
                  final sel = Save.i.flag == co.iso;
                  return GestureDetector(
                    onTap: () {
                      Save.i.flag = co.iso;
                      Save.i.touch();
                      Sfx.i.click();
                      Navigator.of(context).pop();
                    },
                    child: Container(
                      padding: const EdgeInsets.all(6),
                      decoration: BoxDecoration(
                        color: sel ? P.cyan.withValues(alpha: 0.14) : P.card,
                        borderRadius: BorderRadius.circular(12),
                        border: Border.all(color: sel ? P.cyan : P.line),
                      ),
                      child: Column(
                        mainAxisAlignment: MainAxisAlignment.center,
                        children: [
                          Text(co.emoji, style: const TextStyle(fontSize: 26)),
                          const SizedBox(height: 4),
                          Text(
                            co.name,
                            textAlign: TextAlign.center,
                            maxLines: 2,
                            overflow: TextOverflow.ellipsis,
                            style: TextStyle(
                                fontSize: 10,
                                color: sel ? P.ink : P.dim,
                                fontWeight: FontWeight.w700),
                          ),
                        ],
                      ),
                    ),
                  );
                },
              ),
            ),
          ]),
        ),
      ),
    );
  }
}

// ---------------------------------------------------------------------------
//  الإعدادات
// ---------------------------------------------------------------------------
class SettingsScreen extends StatelessWidget {
  const SettingsScreen({super.key});

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      body: Bg(
        child: SafeArea(
          child: AnimatedBuilder(
            animation: Save.i,
            builder: (context, _) {
              final s = Save.i;
              return ListView(
                padding: const EdgeInsets.fromLTRB(18, 8, 18, 30),
                children: [
                  TabHead(title: L.t('settings'), onBack: () => Navigator.of(context).pop()),
                  const SizedBox(height: 14),
                  Panel(
                    child: Column(crossAxisAlignment: CrossAxisAlignment.start, children: [
                      Text(L.t('language'),
                          style: const TextStyle(fontWeight: FontWeight.w800, color: P.ink)),
                      const SizedBox(height: 10),
                      Row(children: [
                        _seg(context, L.t('arabic'), s.ar, () {
                          s.ar = true;
                          s.touch();
                        }),
                        const SizedBox(width: 8),
                        _seg(context, L.t('english'), !s.ar, () {
                          s.ar = false;
                          s.touch();
                        }),
                      ]),
                    ]),
                  ),
                  const SizedBox(height: 12),
                  Panel(
                    child: GestureDetector(
                      onTap: () {
                        Sfx.i.click();
                        Navigator.of(context).push(
                          MaterialPageRoute(builder: (_) => const FlagPickerScreen()),
                        );
                      },
                      child: Row(children: [
                        Text(s.curFlag.emoji, style: const TextStyle(fontSize: 24)),
                        const SizedBox(width: 12),
                        Expanded(
                          child: Column(
                            crossAxisAlignment: CrossAxisAlignment.start,
                            children: [
                              Text(Save.i.ar ? 'العلم' : 'Flag',
                                  style: const TextStyle(
                                      fontWeight: FontWeight.w800, color: P.ink)),
                              Text(s.curFlag.name,
                                  style: const TextStyle(fontSize: 11.5, color: P.dim)),
                            ],
                          ),
                        ),
                        const Icon(Icons.arrow_forward_ios, size: 13, color: P.dim),
                      ]),
                    ),
                  ),
                  const SizedBox(height: 12),
                  Panel(
                    child: Column(crossAxisAlignment: CrossAxisAlignment.start, children: [
                      Text(L.t('realism'),
                          style: const TextStyle(fontWeight: FontWeight.w800, color: P.ink)),
                      const SizedBox(height: 10),
                      for (var i = 0; i < 3; i++) ...[
                        GestureDetector(
                          onTap: () {
                            s.realism = i;
                            s.touch();
                          },
                          child: Container(
                            margin: const EdgeInsets.only(bottom: 8),
                            padding: const EdgeInsets.symmetric(horizontal: 12, vertical: 10),
                            decoration: BoxDecoration(
                              color: s.realism == i ? P.cyan.withValues(alpha: 0.14) : Colors.transparent,
                              borderRadius: BorderRadius.circular(12),
                              border: Border.all(
                                color: s.realism == i ? P.cyan : P.line,
                              ),
                            ),
                            child: Row(children: [
                              Icon(
                                s.realism == i ? Icons.radio_button_checked : Icons.radio_button_off,
                                size: 16,
                                color: s.realism == i ? P.cyan : P.dim,
                              ),
                              const SizedBox(width: 10),
                              Expanded(
                                child: Column(
                                  crossAxisAlignment: CrossAxisAlignment.start,
                                  children: [
                                    Text(
                                      [L.t('easy'), L.t('balanced'), L.t('realistic')][i],
                                      style: const TextStyle(
                                          fontSize: 13.5,
                                          fontWeight: FontWeight.w700,
                                          color: P.ink),
                                    ),
                                    Text(
                                      [L.t('easyD'), L.t('balancedD'), L.t('realisticD')][i],
                                      style: const TextStyle(fontSize: 10.5, color: P.dim),
                                    ),
                                  ],
                                ),
                              ),
                            ]),
                          ),
                        ),
                      ],
                    ]),
                  ),
                  const SizedBox(height: 12),
                  Panel(
                    child: Column(children: [
                      _sw(L.t('music'), s.music, (v) {
                        s.music = v;
                        s.touch();
                        Sfx.i.syncMusic();
                      }),
                      _sw(L.t('sound'), s.sfx, (v) {
                        s.sfx = v;
                        s.touch();
                      }),
                      _sw(L.t('haptics'), s.haptics, (v) {
                        s.haptics = v;
                        s.touch();
                      }),
                    ]),
                  ),
                  const SizedBox(height: 12),
                  GestureDetector(
                    onTap: () => _confirmReset(context),
                    child: Container(
                      padding: const EdgeInsets.symmetric(vertical: 14),
                      decoration: BoxDecoration(
                        color: P.red.withValues(alpha: 0.10),
                        borderRadius: BorderRadius.circular(14),
                        border: Border.all(color: P.red.withValues(alpha: 0.6)),
                      ),
                      child: Center(
                        child: Text(L.t('reset'),
                            style: const TextStyle(
                                color: P.red, fontWeight: FontWeight.w800)),
                      ),
                    ),
                  ),
                  const SizedBox(height: 18),
                  Center(
                    child: Text('v1.0.0',
                        style: TextStyle(fontSize: 10, color: P.dim.withValues(alpha: 0.7))),
                  ),
                ],
              );
            },
          ),
        ),
      ),
    );
  }

  Widget _seg(BuildContext context, String label, bool on, VoidCallback tap) {
    return Expanded(
      child: GestureDetector(
        onTap: tap,
        child: Container(
          padding: const EdgeInsets.symmetric(vertical: 11),
          decoration: BoxDecoration(
            color: on ? P.cyan.withValues(alpha: 0.16) : Colors.transparent,
            borderRadius: BorderRadius.circular(12),
            border: Border.all(color: on ? P.cyan : P.line),
          ),
          child: Center(
            child: Text(label,
                style: TextStyle(
                    color: on ? P.cyan : P.dim,
                    fontWeight: FontWeight.w700,
                    fontSize: 13)),
          ),
        ),
      ),
    );
  }

  Widget _sw(String label, bool v, ValueChanged<bool> onChanged) {
    return Row(children: [
      Expanded(
        child: Text(label, style: const TextStyle(fontSize: 14, color: P.ink)),
      ),
      Text(v ? L.t('on') : L.t('off'),
          style: TextStyle(fontSize: 11.5, color: v ? P.green : P.dim)),
      Switch(
        value: v,
        activeThumbColor: P.green,
        onChanged: onChanged,
      ),
    ]);
  }

  void _confirmReset(BuildContext context) {
    showDialog<void>(
      context: context,
      builder: (ctx) => AlertDialog(
        backgroundColor: P.card,
        title: Text(L.t('reset'), style: const TextStyle(color: P.ink)),
        content: Text(L.t('resetQ'), style: const TextStyle(color: P.dim, height: 1.6)),
        actions: [
          TextButton(
            onPressed: () => Navigator.of(ctx).pop(),
            child: Text(L.t('no'), style: const TextStyle(color: P.dim)),
          ),
          TextButton(
            onPressed: () {
              Save.i.resetAll();
              Navigator.of(ctx).pop();
            },
            child: Text(L.t('yes'), style: const TextStyle(color: P.red)),
          ),
        ],
      ),
    );
  }
}


// ---------------------------------------------------------------------------
//  محرك الصوت — موجات مركّبة بالكود (مفيش ملفات صوت)
// ---------------------------------------------------------------------------
Uint8List _wav(List<double> s, {int rate = 22050}) {
  final n = s.length;
  final data = ByteData(n * 2);
  for (var i = 0; i < n; i++) {
    var v = s[i];
    if (v > 1) v = 1;
    if (v < -1) v = -1;
    data.setInt16(i * 2, (v * 32000).toInt(), Endian.little);
  }
  final h = ByteData(44);
  h.setUint32(0, 0x46464952, Endian.little); // RIFF
  h.setUint32(4, 36 + n * 2, Endian.little);
  h.setUint32(8, 0x45564157, Endian.little); // WAVE
  h.setUint32(12, 0x20746D66, Endian.little); // fmt
  h.setUint32(16, 16, Endian.little);
  h.setUint16(20, 1, Endian.little);
  h.setUint16(22, 1, Endian.little);
  h.setUint32(24, rate, Endian.little);
  h.setUint32(28, rate * 2, Endian.little);
  h.setUint16(32, 2, Endian.little);
  h.setUint16(34, 16, Endian.little);
  h.setUint32(36, 0x61746164, Endian.little); // data
  h.setUint32(40, n * 2, Endian.little);
  final out = BytesBuilder();
  out.add(h.buffer.asUint8List());
  out.add(data.buffer.asUint8List());
  return out.toBytes();
}

List<double> _tone(double freq, double dur, double amp, {double harm = 0.3, int rate = 22050}) {
  final n = (dur * rate).toInt();
  final out = List<double>.filled(n, 0);
  for (var i = 0; i < n; i++) {
    final t = i / rate;
    final env = math.min(1.0, math.min(t * 40, (dur - t) * 12));
    out[i] = amp * env * (math.sin(2 * math.pi * freq * t) + harm * math.sin(4 * math.pi * freq * t));
  }
  return out;
}

List<double> _noise(double dur, double amp, {int rate = 22050, double lp = 0.35}) {
  final n = (dur * rate).toInt();
  final out = List<double>.filled(n, 0);
  final r = math.Random(11);
  var prev = 0.0;
  for (var i = 0; i < n; i++) {
    final t = i / rate;
    final env = math.min(1.0, math.min(t * 60, (dur - t) * 6));
    final white = r.nextDouble() * 2 - 1;
    prev = prev * (1 - lp) + white * lp;
    out[i] = amp * env * prev;
  }
  return out;
}

List<double> _mix(List<List<double>> parts) {
  var len = 0;
  for (final p in parts) {
    if (p.length > len) len = p.length;
  }
  final out = List<double>.filled(len, 0);
  for (final p in parts) {
    for (var i = 0; i < p.length; i++) {
      out[i] += p[i];
    }
  }
  return out;
}

class Sfx {
  static final Sfx i = Sfx._();
  Sfx._();

  AudioPlayer? _music;
  AudioPlayer? _eng;
  AudioPlayer? _fx;
  bool _init = false;
  Uint8List? _wClick, _wBuy, _wLand, _wWin, _wCrash, _wEngine, _wMusic;
  bool _engOn = false;

  Future<void> init() async {
    if (_init) return;
    _init = true;
    try {
      _music = AudioPlayer();
      _eng = AudioPlayer();
      _fx = AudioPlayer();
      await _music!.setReleaseMode(ReleaseMode.loop);
      await _eng!.setReleaseMode(ReleaseMode.loop);
      await _eng!.setVolume(0.0);
      _wClick = _wav(_tone(760, 0.06, 0.35, harm: 0.1));
      _wBuy = _wav(_mix([
        _tone(660, 0.14, 0.30),
        [...List<double>.filled(2205, 0), ..._tone(990, 0.18, 0.30)],
      ]));
      _wLand = _wav(_mix([_noise(0.35, 0.35, lp: 0.08), _tone(70, 0.35, 0.30, harm: 0.5)]));
      _wCrash = _wav(_mix([_noise(0.55, 0.5, lp: 0.5), _tone(48, 0.5, 0.35, harm: 0.8)]));
      _wWin = _wav(_mix([
        _tone(523, 0.30, 0.26),
        [...List<double>.filled(3307, 0), ..._tone(659, 0.30, 0.26)],
        [...List<double>.filled(6614, 0), ..._tone(784, 0.45, 0.26)],
      ]));
      _wEngine = _wav(_mix([_noise(1.0, 0.5, lp: 0.06), _tone(58, 1.0, 0.35, harm: 0.6)]));
      // موسيقى القائمة: أربيجيو هادي 8 ثواني
      final notes = [261.6, 329.6, 392.0, 523.3, 392.0, 329.6, 293.7, 349.2, 440.0, 349.2, 293.7, 261.6];
      final parts = <List<double>>[];
      for (var i = 0; i < notes.length; i++) {
        final seg = _tone(notes[i], 0.66, 0.10, harm: 0.25);
        final pad = List<double>.filled((i * 0.62 * 22050).toInt(), 0);
        parts.add([...pad, ...seg]);
      }
      _wMusic = _wav(_mix(parts));
      syncMusic();
    } catch (_) {
      // لو الصوت مش متاح، اللعبة تكمل عادي
    }
  }

  void syncMusic() {
    try {
      if (Save.i.music && _wMusic != null) {
        _music?.setVolume(0.22);
        _music?.play(BytesSource(_wMusic!), volume: 0.22);
      } else {
        _music?.stop();
      }
    } catch (_) {}
  }

  void _play(Uint8List? b, double vol) {
    if (!Save.i.sfx || b == null) return;
    try {
      _fx?.stop();
      _fx?.play(BytesSource(b), volume: vol);
    } catch (_) {}
  }

  void click() => _play(_wClick, 0.5);
  void buy() => _play(_wBuy, 0.6);
  void land() => _play(_wLand, 0.7);
  void crash() => _play(_wCrash, 0.8);
  void win() => _play(_wWin, 0.7);

  void engine(bool on, {double power = 1.0}) {
    if (_wEngine == null) return;
    try {
      if (on && Save.i.sfx) {
        if (!_engOn) {
          _engOn = true;
          _eng?.play(BytesSource(_wEngine!), volume: 0.25);
        }
        _eng?.setVolume(0.10 + 0.35 * power);
      } else if (_engOn) {
        _engOn = false;
        _eng?.stop();
      }
    } catch (_) {}
  }

  void stopAll() {
    try {
      _eng?.stop();
      _engOn = false;
    } catch (_) {}
  }
}

// ---------------------------------------------------------------------------
//  شاشة التحضير — وقت النزول + الصاروخ + البدلة
// ---------------------------------------------------------------------------
class PrepScreen extends StatefulWidget {
  final Dest d;
  const PrepScreen({super.key, required this.d});
  @override
  State<PrepScreen> createState() => _PrepScreenState();
}

class _PrepScreenState extends State<PrepScreen> {
  int tod = 0;

  @override
  Widget build(BuildContext context) {
    final d = widget.d;
    return Scaffold(
      body: Bg(
        child: SafeArea(
          child: AnimatedBuilder(
            animation: Save.i,
            builder: (context, _) {
              final s = Save.i;
              return ListView(
                padding: const EdgeInsets.fromLTRB(18, 8, 18, 26),
                children: [
                  TabHead(title: d.name, onBack: () => Navigator.of(context).pop()),
                  const SizedBox(height: 6),
                  Center(child: PlanetView(d: d, size: 130)),
                  const SizedBox(height: 8),
                  Center(
                    child: Text(d.method,
                        textAlign: TextAlign.center,
                        style: const TextStyle(fontSize: 12.5, color: P.cyan)),
                  ),
                  const SizedBox(height: 14),
                  Panel(
                    child: Wrap(spacing: 14, runSpacing: 8, children: [
                      _kv(L.t('gravity'), '${d.gravity.toStringAsFixed(2)} m/s²'),
                      _kv(L.t('pressure'), d.pressureKpa < 1
                          ? '${d.pressureKpa.toStringAsFixed(3)} kPa'
                          : '${d.pressureKpa.toStringAsFixed(0)} kPa'),
                      _kv(L.t('temp'), '${d.tempFor(tod).toStringAsFixed(0)} K'),
                      _kv(L.t('radiation'), d.radiation.toStringAsFixed(2)),
                    ]),
                  ),
                  const SizedBox(height: 14),
                  Text(L.t('chooseTime'),
                      style: const TextStyle(
                          fontSize: 14, fontWeight: FontWeight.w800, color: P.ink)),
                  const SizedBox(height: 10),
                  Row(children: [
                    for (var i = 0; i < 3; i++) ...[
                      Expanded(
                        child: GestureDetector(
                          onTap: () => setState(() => tod = i),
                          child: Container(
                            padding: const EdgeInsets.symmetric(vertical: 12, horizontal: 6),
                            decoration: BoxDecoration(
                              color: tod == i ? P.cyan.withValues(alpha: 0.14) : P.card,
                              borderRadius: BorderRadius.circular(14),
                              border: Border.all(color: tod == i ? P.cyan : P.line),
                            ),
                            child: Column(children: [
                              Icon(
                                [Icons.wb_sunny, Icons.nightlight_round, Icons.brightness_4][i],
                                color: tod == i ? P.cyan : P.dim,
                                size: 20,
                              ),
                              const SizedBox(height: 6),
                              Text([L.t('day'), L.t('night'), L.t('sunset')][i],
                                  style: TextStyle(
                                      fontSize: 12,
                                      fontWeight: FontWeight.w700,
                                      color: tod == i ? P.ink : P.dim)),
                            ]),
                          ),
                        ),
                      ),
                      if (i < 2) const SizedBox(width: 8),
                    ],
                  ]),
                  const SizedBox(height: 8),
                  Text([L.t('dayD'), L.t('nightD'), L.t('sunsetD')][tod],
                      style: const TextStyle(fontSize: 11, color: P.dim)),
                  const SizedBox(height: 16),
                  Panel(
                    child: Row(children: [
                      RocketView(r: s.curRocket, height: 62),
                      const SizedBox(width: 10),
                      Expanded(
                        child: Column(
                          crossAxisAlignment: CrossAxisAlignment.start,
                          children: [
                            Text(L.t('selectedRocket'),
                                style: const TextStyle(fontSize: 10, color: P.dim)),
                            Text(s.curRocket.name,
                                style: const TextStyle(
                                    fontSize: 13.5,
                                    fontWeight: FontWeight.w800,
                                    color: P.ink)),
                            Text('${L.t('fuel')} ${s.curRocket.fuel.toStringAsFixed(0)} kg',
                                style: const TextStyle(fontSize: 10.5, color: P.cyan)),
                          ],
                        ),
                      ),
                      SuitView(s: s.curSuit, height: 62),
                      const SizedBox(width: 8),
                      Expanded(
                        child: Column(
                          crossAxisAlignment: CrossAxisAlignment.start,
                          children: [
                            Text(L.t('selectedSuit'),
                                style: const TextStyle(fontSize: 10, color: P.dim)),
                            Text(s.curSuit.name,
                                style: const TextStyle(
                                    fontSize: 13.5,
                                    fontWeight: FontWeight.w800,
                                    color: P.ink)),
                            Text('${L.t('oxygen')} ${s.curSuit.oxygen.toInt()}',
                                style: const TextStyle(fontSize: 10.5, color: P.green)),
                          ],
                        ),
                      ),
                    ]),
                  ),
                  const SizedBox(height: 18),
                  BigBtn(
                    label: L.t('launch'),
                    icon: Icons.arrow_downward,
                    color: P.green,
                    onTap: () {
                      Sfx.i.click();
                      Navigator.of(context).push(
                        MaterialPageRoute(
                          builder: (_) => FlightScreen(d: d, tod: tod),
                        ),
                      );
                    },
                  ),
                ],
              );
            },
          ),
        ),
      ),
    );
  }

  Widget _kv(String k, String v) => Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          Text(k, style: const TextStyle(fontSize: 10, color: P.dim)),
          Text(v,
              style: const TextStyle(
                  fontSize: 13, fontWeight: FontWeight.w700, color: P.ink)),
        ],
      );
}

// ---------------------------------------------------------------------------
//  محاكاة النزول
// ---------------------------------------------------------------------------
class FlightSim {
  final Dest d;
  final Rocket r;
  final int tod;

  double h; // الارتفاع عن السطح (م)
  double x = 0; // الإنحراف الأفقي (م)
  double vx = 0;
  double vy;
  double ang = 0;
  double angTarget = 0;
  double fuel;
  double fuelMax;
  double heat = 0;
  double t = 0;
  bool engine = false;
  bool chute = false;
  bool done = false;
  String? fail;
  bool landed = false;
  double impact = 0;
  double depth = 0;

  FlightSim(this.d, this.r, this.tod)
      : h = d.startAlt,
        vy = -d.entry,
        fuel = r.fuel * Save.i.fuelBonus,
        fuelMax = r.fuel * Save.i.fuelBonus;

  double get speed => math.sqrt(vx * vx + vy * vy);
  double get chuteEff => chute ? (d.density / 1.225).clamp(0.0, 3.0) : 0.0;
  double get dragArea => r.area * (1 + 14 * chuteEff);
  bool get chuteUsable => d.density > 0;
  double get zoneHalf => 70.0;
  double get vLimit => (d.gasGiant ? 40.0 : 5.0) + (1 - Save.i.forgiveness) * 9.0;
  double get density {
    if (d.scaleH <= 0) return 0;
    final alt = d.gasGiant ? h : math.max(0.0, h);
    return d.density * math.exp(-alt / d.scaleH);
  }

  void step(double dt) {
    if (done) return;
    t += dt;
    // الميل بيتحرك بنعومة ناحية الهدف
    ang += (angTarget - ang) * math.min(1.0, dt * 6.0);

    final g = d.gravity;
    final rho = density;
    final v = speed;
    var ax = 0.0;
    var ay = -g;

    if (rho > 0 && v > 0.05) {
      final dragN = 0.5 * rho * v * v * 1.0 * dragArea;
      ax -= dragN * (vx / v) / r.mass;
      ay -= dragN * (vy / v) / r.mass;
    }

    if (engine && fuel > 0) {
      final aT = r.thrust * 1000 / r.mass;
      ax += math.sin(ang) * aT;
      ay += math.cos(ang) * aT;
      fuel -= r.burn * dt;
      if (fuel < 0) fuel = 0;
    }

    vx += ax * dt;
    vy += ay * dt;
    x += vx * dt;
    h += vy * dt;

    // تسخين الدخول
    final q = 0.5 * rho * v * v * v;
    heat += q * dt / (r.heatK * 40000.0 / Save.i.heatShield);
    if (d.gasGiant && h < 0) {
      depth = -h;
      heat += depth / 6000.0 * 0.22 * dt;
    }
    if (q < 20000) heat -= 0.02 * dt;
    if (heat < 0) heat = 0;

    if (heat >= 1) {
      done = true;
      fail = d.gasGiant && h < 0 ? 'surface' : 'heat';
      return;
    }

    if (d.gasGiant) {
      if (depth >= 6000) {
        done = true;
        landed = true;
        impact = speed;
      }
      return;
    }

    if (h <= 0) {
      h = 0;
      impact = speed;
      done = true;
      if (impact > vLimit) {
        fail = 'speed';
      } else if (ang.abs() > 0.34) {
        fail = 'tilt';
      } else if (x.abs() > zoneHalf) {
        fail = 'drift';
      } else {
        landed = true;
      }
    }
  }
}

// ---------------------------------------------------------------------------
//  شاشة النزول
// ---------------------------------------------------------------------------
class FlightScreen extends StatefulWidget {
  final Dest d;
  final int tod;
  final bool notice;
  const FlightScreen({super.key, required this.d, required this.tod, this.notice = false});
  @override
  State<FlightScreen> createState() => _FlightScreenState();
}

class _FlightScreenState extends State<FlightScreen> with SingleTickerProviderStateMixin {
  late FlightSim sim;
  late Ticker _ticker;
  Duration _last = Duration.zero;
  bool paused = false;
  bool _navigated = false;
  bool showNotice = false;

  @override
  void initState() {
    super.initState();
    sim = FlightSim(widget.d, Save.i.curRocket, widget.tod);
    if (widget.notice) {
      showNotice = true;
      Future<void>.delayed(const Duration(milliseconds: 2600), () {
        if (mounted) setState(() => showNotice = false);
      });
    }
    _ticker = createTicker(_tick)..start();
    Sfx.i.engine(false);
    Sfx.i.init();
  }

  @override
  void dispose() {
    _ticker.dispose();
    Sfx.i.stopAll();
    super.dispose();
  }

  void _tick(Duration el) {
    if (paused) {
      _last = el;
      return;
    }
    var dt = (el - _last).inMicroseconds / 1000000.0;
    _last = el;
    if (dt <= 0) return;
    if (dt > 0.05) dt = 0.05;
    // خطوات صغيرة للثبات
    final steps = (dt / 0.008).ceil();
    final sub = dt / steps;
    for (var i = 0; i < steps; i++) {
      sim.step(sub);
      if (sim.done) break;
    }
    Sfx.i.engine(sim.engine && sim.fuel > 0 && !sim.done);
    if (sim.done && !_navigated) {
      _navigated = true;
      _ticker.stop();
      Sfx.i.stopAll();
      if (sim.landed) {
        Sfx.i.land();
        _haptic(HapticFeedback.mediumImpact);
      } else {
        Sfx.i.crash();
        _haptic(HapticFeedback.heavyImpact);
      }
      WidgetsBinding.instance.addPostFrameCallback((_) => _finish());
    }
    if (mounted) setState(() {});
  }

  void _haptic(Future<void> Function() f) {
    if (Save.i.haptics) f();
  }

  void _finish() {
    if (!mounted) return;
    if (sim.landed) {
      Navigator.of(context).pushReplacement(
        MaterialPageRoute(
          builder: (_) => LandedScreen(d: widget.d, tod: widget.tod, sim: sim),
        ),
      );
    } else {
      Navigator.of(context).pushReplacement(
        MaterialPageRoute(
          builder: (_) => FlightScreen(d: widget.d, tod: widget.tod, notice: true),
        ),
      );
    }
  }

  void _exitToMenu() {
    Sfx.i.stopAll();
    Navigator.of(context).popUntil((r) => r.isFirst);
  }

  @override
  Widget build(BuildContext context) {
    final d = widget.d;
    return Scaffold(
      backgroundColor: P.navy,
      body: PopScope(
        canPop: false,
        onPopInvokedWithResult: (didPop, _) {
          if (!didPop) _exitToMenu();
        },
        child: Stack(children: [
          Positioned.fill(
            child: CustomPaint(
              painter: FlightScenePainter(sim: sim, d: d, tod: widget.tod),
            ),
          ),
          SafeArea(
            child: Column(children: [
              _topBar(),
              const SizedBox(height: 6),
              Padding(
                padding: const EdgeInsets.symmetric(horizontal: 14),
                child: Row(
                  crossAxisAlignment: CrossAxisAlignment.start,
                  children: [
                    _readouts(),
                    const Spacer(),
                    _bars(),
                  ],
                ),
              ),
              const Spacer(),
              Padding(
                padding: const EdgeInsets.symmetric(horizontal: 14),
                child: Row(
                  crossAxisAlignment: CrossAxisAlignment.end,
                  children: [
                    _fuelButton(),
                    const SizedBox(width: 10),
                    _chuteButton(),
                    const Spacer(),
                    _tiltPad(),
                  ],
                ),
              ),
              const SizedBox(height: 14),
            ]),
          ),
          if (showNotice)
            Positioned(
              left: 24,
              right: 24,
              bottom: 130,
              child: Container(
                padding: const EdgeInsets.symmetric(horizontal: 18, vertical: 12),
                decoration: BoxDecoration(
                  color: P.card.withValues(alpha: 0.94),
                  borderRadius: BorderRadius.circular(16),
                  border: Border.all(color: P.cyan.withValues(alpha: 0.5)),
                ),
                child: Text(
                  Save.i.ar ? 'رجعنا من الأول — نحاول تاني' : 'Back to the start — let us try again',
                  textAlign: TextAlign.center,
                  style: const TextStyle(fontSize: 13, color: P.ink, height: 1.5),
                ),
              ),
            ),
          if (paused) _pauseOverlay(),
        ]),
      ),
    );
  }

  Widget _topBar() {
    return Padding(
      padding: const EdgeInsets.fromLTRB(10, 6, 10, 0),
      child: Row(children: [
        IconButton(
          onPressed: _exitToMenu,
          icon: const Icon(Icons.close, color: P.dim, size: 20),
          tooltip: L.t('menu'),
        ),
        Expanded(
          child: Text(
            widget.d.name,
            textAlign: TextAlign.center,
            style: const TextStyle(fontSize: 13, fontWeight: FontWeight.w800, color: P.ink),
          ),
        ),
        IconButton(
          onPressed: () {
            setState(() => paused = !paused);
            Sfx.i.engine(false);
          },
          icon: Icon(paused ? Icons.play_arrow : Icons.pause, color: P.dim, size: 20),
        ),
      ]),
    );
  }

  Widget _readouts() {
    final sp = sim.speed;
    final alt = widget.d.gasGiant ? sim.depth : sim.h;
    return Column(
      crossAxisAlignment: CrossAxisAlignment.start,
      children: [
        _big('${sp.toStringAsFixed(1)}', 'm/s', P.ink),
        Text('${(sp * 3.6).toStringAsFixed(0)} km/h',
            style: const TextStyle(fontSize: 11, color: P.dim)),
        const SizedBox(height: 10),
        Text(widget.d.gasGiant ? L.t('depth') : L.t('altitude'),
            style: const TextStyle(fontSize: 9.5, color: P.dim, letterSpacing: 1)),
        _big(
          alt >= 1000 ? (alt / 1000).toStringAsFixed(2) : alt.toStringAsFixed(0),
          alt >= 1000 ? 'km' : 'm',
          P.cyan,
        ),
        const SizedBox(height: 4),
        Text('${L.t('tilt')} ${(sim.ang * 180 / math.pi).toStringAsFixed(0)}°',
            style: const TextStyle(fontSize: 10, color: P.dim)),
      ],
    );
  }

  Widget _big(String v, String u, Color c) => Row(
        crossAxisAlignment: CrossAxisAlignment.baseline,
        textBaseline: TextBaseline.alphabetic,
        children: [
          Text(v,
              style: TextStyle(
                  fontSize: 26, fontWeight: FontWeight.w900, color: c, height: 1.05)),
          const SizedBox(width: 3),
          Text(u, style: TextStyle(fontSize: 10, color: c.withValues(alpha: 0.7))),
        ],
      );

  Widget _bars() {
    return Column(crossAxisAlignment: CrossAxisAlignment.end, children: [
      _bar(L.t('fuel'), sim.fuel / sim.fuelMax, P.green, Icons.local_gas_station),
      const SizedBox(height: 8),
      _bar(L.t('heat'), sim.heat.clamp(0.0, 1.0), P.orange, Icons.thermostat),
      const SizedBox(height: 8),
      SizedBox(width: 96, height: 62, child: CustomPaint(painter: MiniMapPainter(sim: sim))),
    ]);
  }

  Widget _bar(String label, double v, Color c, IconData icon) {
    final val = v.isNaN ? 0.0 : v.clamp(0.0, 1.0);
    return SizedBox(
      width: 96,
      child: Column(crossAxisAlignment: CrossAxisAlignment.end, children: [
        Row(mainAxisAlignment: MainAxisAlignment.end, children: [
          Icon(icon, size: 11, color: c),
          const SizedBox(width: 4),
          Text(label, style: TextStyle(fontSize: 9, color: c)),
        ]),
        const SizedBox(height: 3),
        ClipRRect(
          borderRadius: BorderRadius.circular(4),
          child: Container(
            height: 6,
            width: 96,
            color: P.line.withValues(alpha: 0.5),
            child: FractionallySizedBox(
              alignment: AlignmentDirectional.centerStart,
              widthFactor: val,
              child: Container(color: val > 0.8 ? P.red : c),
            ),
          ),
        ),
      ]),
    );
  }

  Widget _fuelButton() {
    return GestureDetector(
      onTapDown: (_) {
        sim.engine = true;
        if (Save.i.haptics) HapticFeedback.selectionClick();
      },
      onTapUp: (_) => sim.engine = false,
      onTapCancel: () => sim.engine = false,
      child: Container(
        width: 92,
        height: 92,
        decoration: BoxDecoration(
          shape: BoxShape.circle,
          color: P.card.withValues(alpha: 0.86),
          border: Border.all(color: sim.engine ? P.orange : P.line, width: 2),
          boxShadow: [
            if (sim.engine)
              BoxShadow(color: P.orange.withValues(alpha: 0.5), blurRadius: 24, spreadRadius: 4),
          ],
        ),
        child: Column(mainAxisAlignment: MainAxisAlignment.center, children: [
          Icon(Icons.local_fire_department,
              color: sim.engine ? P.orange : P.dim, size: 30),
          Text(L.t('engine'),
              style: TextStyle(
                  fontSize: 10,
                  fontWeight: FontWeight.w800,
                  color: sim.engine ? P.orange : P.dim)),
        ]),
      ),
    );
  }

  Widget _chuteButton() {
    final usable = sim.chuteUsable;
    final on = sim.chute;
    final c = !usable ? P.dim : (on ? P.green : P.cyan);
    return GestureDetector(
      onTap: () {
        if (!usable) return;
        setState(() => sim.chute = !sim.chute);
        if (Save.i.haptics) HapticFeedback.selectionClick();
        Sfx.i.click();
      },
      child: Container(
        width: 74,
        height: 74,
        decoration: BoxDecoration(
          shape: BoxShape.circle,
          color: P.card.withValues(alpha: usable ? 0.86 : 0.45),
          border: Border.all(color: c.withValues(alpha: on ? 1 : 0.6), width: 2),
          boxShadow: [
            if (on)
              BoxShadow(color: P.green.withValues(alpha: 0.35), blurRadius: 18, spreadRadius: 2),
          ],
        ),
        child: Column(mainAxisAlignment: MainAxisAlignment.center, children: [
          Icon(Icons.beach_access, color: c, size: 24),
          const SizedBox(height: 2),
          Text(
            usable
                ? (on ? (Save.i.ar ? 'شال مفتوح' : 'Chute open') : (Save.i.ar ? 'الشال' : 'Chute'))
                : (Save.i.ar ? 'مفيش هوا' : 'No air'),
            textAlign: TextAlign.center,
            style: TextStyle(fontSize: 8.5, fontWeight: FontWeight.w800, color: c),
          ),
        ]),
      ),
    );
  }

  Widget _tiltPad() {
    return GestureDetector(
      onPanUpdate: (d) {
        sim.angTarget = (d.localPosition.dx / 110 - 0.5) * 1.1;
      },
      onPanEnd: (_) => sim.angTarget = 0,
      onPanCancel: () => sim.angTarget = 0,
      onTapDown: (d) {
        sim.angTarget = (d.localPosition.dx / 110 - 0.5) * 1.1;
      },
      onTapUp: (_) => sim.angTarget = 0,
      child: Container(
        width: 110,
        height: 110,
        decoration: BoxDecoration(
          shape: BoxShape.circle,
          color: P.card.withValues(alpha: 0.55),
          border: Border.all(color: P.line),
        ),
        child: Stack(alignment: Alignment.center, children: [
          Text(L.t('hint'),
              textAlign: TextAlign.center,
              style: TextStyle(fontSize: 8, color: P.dim.withValues(alpha: 0.75))),
          Align(
            alignment: Alignment((sim.angTarget / 0.55).clamp(-1.0, 1.0), 0.75),
            child: Container(
              width: 26,
              height: 26,
              decoration: BoxDecoration(
                shape: BoxShape.circle,
                color: P.cyan.withValues(alpha: 0.25),
                border: Border.all(color: P.cyan),
              ),
            ),
          ),
        ]),
      ),
    );
  }

  Widget _pauseOverlay() {
    return Positioned.fill(
      child: Container(
        color: P.navy.withValues(alpha: 0.86),
        child: Center(
          child: Padding(
            padding: const EdgeInsets.all(26),
            child: Column(mainAxisSize: MainAxisSize.min, children: [
              Text(L.t('pause'),
                  style: const TextStyle(
                      fontSize: 22, fontWeight: FontWeight.w900, color: P.ink)),
              const SizedBox(height: 18),
              BigBtn(
                label: L.t('resume'),
                icon: Icons.play_arrow,
                color: P.green,
                onTap: () => setState(() => paused = false),
              ),
              const SizedBox(height: 10),
              BigBtn(
                label: L.t('restart'),
                icon: Icons.refresh,
                color: P.cyan,
                onTap: () {
                  Navigator.of(context).pushReplacement(
                    MaterialPageRoute(
                      builder: (_) => FlightScreen(d: widget.d, tod: widget.tod),
                    ),
                  );
                },
              ),
              const SizedBox(height: 10),
              BigBtn(
                label: L.t('menu'),
                icon: Icons.home_outlined,
                color: P.gold,
                onTap: _exitToMenu,
              ),
            ]),
          ),
        ),
      ),
    );
  }
}


// ---------------------------------------------------------------------------
//  رسم تفاصيل السطح لكل جسم (بتتشاف وإنت ماشي)
// ---------------------------------------------------------------------------
void drawSurfaceDetails(Canvas c, Rect area, Dest d, double scroll, double density) {
  final r = math.Random(d.id.hashCode & 0x7fffffff);
  final n = (14 * density).round();
  final w = area.width;
  final baseY = area.top;
  final hgt = area.height;
  for (var i = 0; i < n; i++) {
    final x = ((r.nextDouble() * w * 1.4 - scroll * (0.6 + r.nextDouble() * 0.8)) % (w * 1.4)) - w * 0.2;
    final y = baseY + r.nextDouble() * hgt;
    final s = 4 + r.nextDouble() * 14;
    switch (d.look) {
      case 2: // الأرض: شجر
        c.drawRect(
          Rect.fromLTWH(x - s * 0.08, y - s * 0.9, s * 0.16, s * 0.9),
          _fill(const Color(0xFF2A3B24)),
        );
        c.drawCircle(Offset(x, y - s * 1.1), s * 0.5, _fill(const Color(0xFF2F6B3A)));
        c.drawCircle(Offset(x - s * 0.25, y - s * 0.95), s * 0.34, _fill(const Color(0xFF3A7F45)));
        break;
      case 3: // المريخ: صخور وحصى
        c.drawCircle(Offset(x, y), s * 0.32, _fill(const Color(0xFF8C4A2A)));
        c.drawCircle(Offset(x - s * 0.1, y - s * 0.1), s * 0.20, _fill(const Color(0xFFA85C34)));
        break;
      case 10: // تيتان: كثبان + قناة ميثان
        c.drawOval(
          Rect.fromCenter(center: Offset(x, y), width: s * 3, height: s * 0.6),
          _fill(const Color(0x33FFD9A0)),
        );
        break;
      case 11: // أوروبا: شقوق تلج
        c.drawLine(Offset(x, y), Offset(x + s * 2.2, y - s * 0.5),
            _stroke(const Color(0xAA6E93B0), 1.2));
        c.drawLine(Offset(x, y), Offset(x + s * 1.6, y + s * 0.4),
            _stroke(const Color(0x556E93B0), 1));
        break;
      case 13: // آيو: حمم برتقالي
      case 22: // 55 كانكري: حمم
        c.drawCircle(Offset(x, y), s * 0.5, _glow(const Color(0x88FF6A1E), s * 0.5));
        c.drawCircle(Offset(x, y), s * 0.18, _fill(const Color(0xFFFFB347)));
        break;
      case 1: // الزهرة: بازلت بشقوق مضيئة
        c.drawLine(Offset(x, y), Offset(x + s * 1.8, y + s * 0.3),
            _stroke(const Color(0x66FFD070), 1.4));
        break;
      case 0:
      case 9: // عطارد/القمر: فوهات
        c.drawOval(
          Rect.fromCenter(center: Offset(x, y), width: s * 1.8, height: s * 0.7),
          _fill(const Color(0x33000000)),
        );
        c.drawOval(
          Rect.fromCenter(center: Offset(x, y - s * 0.1), width: s * 1.5, height: s * 0.55),
          _fill(const Color(0x22000000)),
        );
        break;
      case 14: // إنسيلادوس: نافورة تلج
        c.drawLine(Offset(x, y), Offset(x, y - s * 3),
            _stroke(const Color(0x66FFFFFF), 1.6));
        break;
      case 12: // جانيميد: خطوط
        c.drawLine(Offset(x, y), Offset(x + s * 2.6, y),
            _stroke(const Color(0x33FFFFFF), 1.2));
        break;
      case 15: // تريتون: تلج وردي
        c.drawCircle(Offset(x, y), s * 0.3, _fill(const Color(0x55FFFFFF)));
        break;
      default: // صخور عامة
        c.drawCircle(Offset(x, y), s * 0.28, _fill(const Color(0x33FFFFFF)));
    }
  }
  // تلال بعيدة
  final hills = Path()..moveTo(0, area.top + hgt * 0.35);
  for (var i = 0; i <= 8; i++) {
    final x = area.width * i / 8;
    final y = area.top + hgt * 0.35 - (i.isEven ? 16 : 4) - (d.look == 10 ? 12 : 0);
    hills.lineTo(x, y);
  }
  hills.lineTo(area.width, area.top);
  hills.lineTo(0, area.top);
  hills.close();
  c.drawPath(hills, _fill(Color.lerp(d.groundB, const Color(0xFF000000), 0.25)!));
}

// ---------------------------------------------------------------------------
//  مشهد النزول
// ---------------------------------------------------------------------------
class FlightScenePainter extends CustomPainter {
  final FlightSim sim;
  final Dest d;
  final int tod;
  FlightScenePainter({required this.sim, required this.d, required this.tod});

  @override
  void paint(Canvas c, Size s) {
    final prog = (1 - (sim.h / d.startAlt)).clamp(0.0, 1.0);
    final sky = d.skyFor(tod);
    final dark = tod == 1 ? 0.85 : 0.55;
    final skyMix = d.density > 0 ? math.pow(prog, 0.55).toDouble() : 0.0;

    // سماء
    c.drawRect(
      Offset.zero & s,
      Paint()
        ..shader = LinearGradient(
          begin: Alignment.topCenter,
          end: Alignment.bottomCenter,
          colors: [
            Color.lerp(const Color(0xFF03050C), sky, skyMix * 0.75)!,
            Color.lerp(const Color(0xFF060A16),
                Color.lerp(sky, const Color(0xFFFFFFFF), 0.18)!, skyMix)!,
          ],
        ).createShader(Offset.zero & s),
    );

    // نجوم (تختفي مع الهوا)
    if (skyMix < 0.6) {
      final r = math.Random(3);
      for (var i = 0; i < 70; i++) {
        final x = r.nextDouble() * s.width;
        final y = r.nextDouble() * s.height * 0.7;
        c.drawCircle(
          Offset(x, y),
          r.nextDouble() * 1.3 + 0.3,
          _fill(const Color(0xFFFFFFFF).withValues(alpha: (1 - skyMix / 0.6) * (0.25 + r.nextDouble() * 0.6))),
        );
      }
    }

    // شمسين لكبلر-16b
    if (d.id == 'kepler16b') {
      c.drawCircle(Offset(s.width * 0.72, s.height * 0.18), 16,
          _glow(const Color(0xFFFFE0A0), 26));
      c.drawCircle(Offset(s.width * 0.72, s.height * 0.18), 7,
          _fill(const Color(0xFFFFF0C0)));
      c.drawCircle(Offset(s.width * 0.44, s.height * 0.12), 10,
          _glow(const Color(0xFFFFC080), 18));
      c.drawCircle(Offset(s.width * 0.44, s.height * 0.12), 4,
          _fill(const Color(0xFFFFE8C0)));
    } else if (tod != 1) {
      final sunY = tod == 2 ? s.height * 0.42 : s.height * 0.16;
      c.drawCircle(Offset(s.width * 0.78, sunY), 12, _glow(sky.withValues(alpha: 0.8), 22));
      c.drawCircle(Offset(s.width * 0.78, sunY), 6, _fill(const Color(0xFFFFF6D8)));
    }

    // سحاب
    if (d.cloudTop > 0 && sim.h < d.cloudTop * 1.5) {
      final cl = (1 - (sim.h / (d.cloudTop * 1.5))).clamp(0.0, 1.0);
      final cloudCol = Color.lerp(const Color(0xFFFFFFFF), sky, 0.25)!
          .withValues(alpha: (0.10 + 0.35 * cl) * (1 - dark * 0.4));
      for (var layer = 0; layer < 3; layer++) {
        final y = s.height * (0.12 + layer * 0.16) + (1 - cl) * s.height * 0.2;
        for (var i = 0; i < 4; i++) {
          final x = (s.width * (i / 4)) + math.sin(layer * 2 + i) * 22;
          c.drawOval(
            Rect.fromCenter(
                center: Offset(x + s.width * 0.12, y),
                width: s.width * 0.42,
                height: 26 + layer * 6),
            _fill(cloudCol),
          );
        }
      }
    }

    // السطح
    final groundY = s.height * (0.58 + 0.34 * prog);
    final ground = Path()
      ..moveTo(0, groundY + 30)
      ..quadraticBezierTo(s.width / 2, groundY - 30 - (1 - prog) * 20, s.width, groundY + 30)
      ..lineTo(s.width, s.height)
      ..lineTo(0, s.height)
      ..close();
    c.drawPath(
      ground,
      Paint()
        ..shader = LinearGradient(
          begin: Alignment.topCenter,
          end: Alignment.bottomCenter,
          colors: [
            Color.lerp(d.groundA, const Color(0xFFFFFFFF), 0.10)!,
            d.groundB,
          ],
        ).createShader(Rect.fromLTRB(0, groundY, s.width, s.height)),
    );
    // أفق مضيء
    c.drawLine(
      Offset(0, groundY + 8),
      Offset(s.width, groundY + 8),
      _glow(const Color(0x55FFFFFF), 8),
    );

    // تفاصيل السطح
    c.save();
    c.clipRect(Rect.fromLTRB(0, groundY + 10, s.width, s.height));
    drawSurfaceDetails(
      c,
      Rect.fromLTRB(0, groundY + 18, s.width, s.height),
      d,
      (1 - prog) * 300,
      1.0,
    );
    c.restore();

    // منطقة الهبوط
    final zoneX = s.width / 2;
    final zoneW = 74.0 * (s.width / 400);
    final zoneRect = Rect.fromCenter(
      center: Offset(zoneX, groundY + 16),
      width: zoneW,
      height: 8,
    );
    c.drawOval(zoneRect, _stroke(P.green.withValues(alpha: 0.75), 2));
    c.drawOval(zoneRect, _fill(P.green.withValues(alpha: 0.10)));

    // خط المسار المتقطع
    final shipX = s.width / 2 + (sim.x / 320) * s.width;
    final shipY = groundY - 40 - (1 - prog) * s.height * 0.30;
    final path = Path()
      ..moveTo(shipX, shipY + 40)
      ..lineTo(zoneX, groundY + 12);
    var dist = 0.0;
    final metric = path.computeMetrics().first;
    while (dist < metric.length) {
      final p1 = metric.getTangentForOffset(dist)?.position;
      final p2 = metric.getTangentForOffset(math.min(metric.length, dist + 7))?.position;
      if (p1 != null && p2 != null) {
        c.drawLine(p1, p2, _stroke(P.cyan.withValues(alpha: 0.55), 2));
      }
      dist += 14;
    }

    // المركبة
    c.save();
    c.translate(shipX, shipY);
    c.rotate(sim.ang);
    final sc = s.width / 420;
    final rw = 150.0 * sc;
    final rh = 320.0 * sc;
    // وهج الحرارة
    if (sim.heat > 0.15) {
      c.drawOval(
        Rect.fromCenter(center: Offset(0, rh * 0.42), width: rw * 1.5, height: rh * 0.5),
        _glow(P.orange.withValues(alpha: 0.25 + 0.5 * sim.heat), 18 * sim.heat + 6),
      );
    }
    if (sim.engine && sim.fuel > 0) {
      final flame = Path()
        ..moveTo(-rw * 0.12, rh * 0.30)
        ..quadraticBezierTo(0, rh * (0.55 + 0.10 * math.sin(sim.t * 30)), rw * 0.12, rh * 0.30)
        ..close();
      c.drawPath(flame, _fill(P.orange.withValues(alpha: 0.9)));
      c.drawPath(flame, _glow(P.gold.withValues(alpha: 0.7), 12));
    }
    c.save();
    c.translate(-rw / 2, -rh / 2);
    drawRocket(c, Size(rw, rh), Save.i.curRocket, glow: 0);
    c.restore();
    if (sim.chute && sim.chuteUsable) {
      final cw = rw * (1.1 + 1.6 * sim.chuteEff.clamp(0.0, 1.6));
      final top = -rh * 0.72;
      final chute = Path()
        ..moveTo(0, -rh * 0.18)
        ..quadraticBezierTo(-cw * 0.5, top + rh * 0.16, -cw * 0.5, top)
        ..quadraticBezierTo(0, top - rh * 0.30, cw * 0.5, top)
        ..quadraticBezierTo(cw * 0.5, top + rh * 0.16, 0, -rh * 0.18)
        ..close();
      c.drawPath(chute, _fill(P.green.withValues(alpha: 0.75)));
      c.drawPath(chute, _stroke(P.green, 1.5));
      c.drawLine(Offset(-cw * 0.32, top + rh * 0.04), Offset(0, -rh * 0.18),
          _stroke(P.dim.withValues(alpha: 0.8), 1));
      c.drawLine(Offset(cw * 0.32, top + rh * 0.04), Offset(0, -rh * 0.18),
          _stroke(P.dim.withValues(alpha: 0.8), 1));
    }
    c.restore();
  }

  @override
  bool shouldRepaint(covariant FlightScenePainter old) => true;
}

// ---------------------------------------------------------------------------
//  الخريطة الصغيرة
// ---------------------------------------------------------------------------
class MiniMapPainter extends CustomPainter {
  final FlightSim sim;
  MiniMapPainter({required this.sim});

  @override
  void paint(Canvas c, Size s) {
    final rr = RRect.fromRectAndRadius(Offset.zero & s, const Radius.circular(8));
    c.drawRRect(rr, _fill(P.card.withValues(alpha: 0.85)));
    c.drawRRect(rr, _stroke(P.line, 1));
    // شريط المدى
    final midX = s.width / 2;
    final span = 320.0;
    final zoneW = (70 / span) * (s.width / 2);
    c.drawRect(
      Rect.fromCenter(center: Offset(midX, s.height - 12), width: zoneW * 2, height: 5),
      _fill(P.green.withValues(alpha: 0.55)),
    );
    // مسار
    final dx = (sim.x / span) * (s.width / 2);
    final py = s.height - 18 - (1 - (sim.h / sim.d.startAlt).clamp(0.0, 1.0)) * (s.height - 34);
    final path = Path()
      ..moveTo(midX + dx, 10)
      ..lineTo(midX, s.height - 14);
    var dist = 0.0;
    final metric = path.computeMetrics().first;
    while (dist < metric.length) {
      final p1 = metric.getTangentForOffset(dist)?.position;
      final p2 = metric.getTangentForOffset(math.min(metric.length, dist + 3))?.position;
      if (p1 != null && p2 != null) {
        c.drawLine(p1, p2, _stroke(P.cyan.withValues(alpha: 0.35), 1));
      }
      dist += 6;
    }
    // المركبة
    c.drawCircle(Offset(midX + dx, py), 3.2, _fill(P.cyan));
    c.drawCircle(Offset(midX + dx, py), 6, _stroke(P.cyan.withValues(alpha: 0.4), 1));
    // سطح
    c.drawLine(Offset(2, s.height - 9), Offset(s.width - 2, s.height - 9),
        _stroke(P.dim.withValues(alpha: 0.5), 1));
  }

  @override
  bool shouldRepaint(covariant MiniMapPainter old) => true;
}

// ---------------------------------------------------------------------------
//  شاشة الهبوط الناجح
// ---------------------------------------------------------------------------
class LandedScreen extends StatelessWidget {
  final Dest d;
  final int tod;
  final FlightSim sim;
  const LandedScreen({super.key, required this.d, required this.tod, required this.sim});

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      body: Bg(
        child: SafeArea(
          child: Padding(
            padding: const EdgeInsets.fromLTRB(20, 10, 20, 20),
            child: Column(children: [
              const SizedBox(height: 6),
              Text(L.t('landed'),
                  style: const TextStyle(
                      fontSize: 26, fontWeight: FontWeight.w900, color: P.green)),
              const SizedBox(height: 4),
              Text(d.name, style: const TextStyle(fontSize: 13, color: P.dim)),
              const Spacer(),
              PlanetView(d: d, size: 150),
              const SizedBox(height: 18),
              Panel(
                child: Wrap(spacing: 18, runSpacing: 10, children: [
                  _kv(L.t('speed'), '${sim.impact.toStringAsFixed(1)} m/s'),
                  _kv(L.t('fuel'), '${(sim.fuel / sim.fuelMax * 100).toStringAsFixed(0)}%'),
                  _kv(L.t('totalTime'), '${sim.t.toStringAsFixed(0)} s'),
                ]),
              ),
              const Spacer(),
              BigBtn(
                label: L.t('plantFlag'),
                icon: Icons.flag,
                color: P.gold,
                onTap: () {
                  Sfx.i.click();
                  Navigator.of(context).pushReplacement(
                    MaterialPageRoute(
                      builder: (_) => EvaScreen(d: d, tod: tod, sim: sim),
                    ),
                  );
                },
              ),
            ]),
          ),
        ),
      ),
    );
  }

  Widget _kv(String k, String v) => Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          Text(k, style: const TextStyle(fontSize: 10, color: P.dim)),
          Text(v,
              style: const TextStyle(
                  fontSize: 14, fontWeight: FontWeight.w800, color: P.ink)),
        ],
      );
}

// ---------------------------------------------------------------------------
//  الخروج على السطح — المشي وحط العلم
// ---------------------------------------------------------------------------
class EvaScreen extends StatefulWidget {
  final Dest d;
  final int tod;
  final FlightSim sim;
  const EvaScreen({super.key, required this.d, required this.tod, required this.sim});
  @override
  State<EvaScreen> createState() => _EvaScreenState();
}

class _EvaScreenState extends State<EvaScreen> with SingleTickerProviderStateMixin {
  late Ticker _ticker;
  Duration _last = Duration.zero;
  double x = 0;
  double walkPhase = 0;
  bool moving = false;
  double vy = 0;
  double y = 0;
  bool planted = false;

  double heat = 1;
  double pressure = 1;
  double radiation = 1;
  double oxygen = 1;
  late double oxyTotal;
  String? down;
  double downT = 0;

  final double flagX = 55;

  @override
  void initState() {
    super.initState();
    final su = Save.i.curSuit;
    // 10 دقايق أساس، والبدل الأحسن بتدّي وقت أطول
    oxyTotal = (600 * (su.oxygen / 45)).clamp(300, 1800).toDouble();
    _ticker = createTicker(_tick)..start();
  }

  @override
  void dispose() {
    _ticker.dispose();
    super.dispose();
  }

  double _sevHeat() {
    final t = widget.d.tempFor(widget.tod);
    if (t > 320) return (t - 320) / 300;
    if (t < 200) return (200 - t) / 150;
    return 0.05;
  }

  double _sevPress() => widget.d.pressureKpa / 101.3;
  double _sevRad() => widget.d.radiation / 2;

  void _tick(Duration el) {
    var dt = (el - _last).inMicroseconds / 1000000.0;
    _last = el;
    if (dt <= 0) return;
    if (dt > 0.05) dt = 0.05;
    final su = Save.i.curSuit;
    setState(() {
      if (moving && down == null) {
        x += 7.0 * dt;
        walkPhase += dt * 9;
        if (x > 140) x = 140;
      }
      // نطة
      y += vy * dt;
      vy -= widget.d.gravity * dt;
      if (y < 0) {
        y = 0;
        vy = 0;
      }
      oxygen -= dt / oxyTotal;
      heat -= dt * 0.02 * _sevHeat() * (60 / su.thermal);
      pressure -= dt * 0.02 * _sevPress() * (60 / su.pressure);
      radiation -= dt * 0.02 * _sevRad() * (60 / su.radiation);
      if (oxygen < 0) oxygen = 0;
      if (heat < 0) heat = 0;
      if (pressure < 0) pressure = 0;
      if (radiation < 0) radiation = 0;
    });
    if (down == null) {
      if (oxygen <= 0) {
        down = _kind('oxygen');
      } else if (heat <= 0) {
        down = _kind('heat');
      } else if (pressure <= 0) {
        down = _kind('pressure');
      } else if (radiation <= 0) {
        down = _kind('radiation');
      }
      if (down != null) {
        moving = false;
        setState(() {});
      }
    } else {
      downT += dt / 1.7;
      if (downT >= 1) {
        _ticker.stop();
        Navigator.of(context).pushReplacement(
          MaterialPageRoute(
            builder: (_) => FlightScreen(d: widget.d, tod: widget.tod, notice: true),
          ),
        );
      }
    }
  }

  String _kind(String sys) {
    final id = widget.d.id;
    if (sys == 'radiation') return 'radiation';
    if (sys == 'heat') {
      if (id == 'venus') return 'melt';
      if (id == 'io' || id == '55cnc') return 'lava';
      return 'burn';
    }
    if (id == 'titan' || id == 'enceladus') return 'freeze';
    if (id == 'hd189733b') return 'glass';
    if (widget.d.gasGiant) return 'crush';
    return 'deflate';
  }

  String _caption(String k) {
    if (Save.i.ar) {
      switch (k) {
        case 'melt':
          return 'البدلة ساحت من حرارة الزهرة';
        case 'burn':
          return 'الحرارة غلبت البدلة';
        case 'lava':
          return 'الأرض فتحت تحته';
        case 'freeze':
          return 'البرد جمّد البدلة';
        case 'crush':
          return 'الضغط كبس البدلة';
        case 'glass':
          return 'الرياح شقّت البدلة';
        case 'radiation':
          return 'الإشعاع عدا الحد';
        default:
          return 'الأكسجين خلص';
      }
    }
    switch (k) {
      case 'melt':
        return 'The suit gave way in the heat';
      case 'burn':
        return 'The heat beat the suit';
      case 'lava':
        return 'The ground opened under him';
      case 'freeze':
        return 'The cold froze the suit';
      case 'crush':
        return 'The pressure crushed the suit';
      case 'glass':
        return 'The wind cut through the suit';
      case 'radiation':
        return 'Radiation went past the limit';
      default:
        return 'The oxygen ran out';
    }
  }

  void _plant() {
    setState(() => planted = true);
    Sfx.i.win();
    Future<void>.delayed(const Duration(milliseconds: 900), () {
      if (!mounted) return;
      Navigator.of(context).pushReplacement(
        MaterialPageRoute(
          builder: (_) => WinScreen(
            d: widget.d,
            sim: widget.sim,
            suitLeft: (heat + pressure + radiation + oxygen) / 4,
          ),
        ),
      );
    });
  }

  @override
  Widget build(BuildContext context) {
    final d = widget.d;
    final near = (x - flagX).abs() < 6;
    return Scaffold(
      backgroundColor: P.navy,
      body: Stack(children: [
        Positioned.fill(child: CustomPaint(painter: EvaScenePainter(
          d: d, tod: widget.tod, x: x, walk: walkPhase, y: y, planted: planted, flagX: flagX,
          down: down, downT: downT,
        ))),
        SafeArea(
          child: Column(children: [
            Padding(
              padding: const EdgeInsets.symmetric(horizontal: 8),
              child: Row(children: [
                IconButton(
                  onPressed: () => Navigator.of(context).popUntil((r) => r.isFirst),
                  icon: const Icon(Icons.close, color: P.dim, size: 20),
                ),
                Expanded(
                  child: Text('${L.t('evа')} • ${d.name}',
                      textAlign: TextAlign.center,
                      style: const TextStyle(
                          fontSize: 12.5, fontWeight: FontWeight.w800, color: P.ink)),
                ),
                const SizedBox(width: 40),
              ]),
            ),
            Padding(
              padding: const EdgeInsets.symmetric(horizontal: 16),
              child: Panel(
                pad: const EdgeInsets.all(10),
                child: Column(children: [
                  Row(mainAxisAlignment: MainAxisAlignment.spaceBetween, children: [
                    Text(L.t('oxygen'),
                        style: const TextStyle(fontSize: 10, color: P.green)),
                    Text(
                      '${(oxygen * oxyTotal).clamp(0, oxyTotal) ~/ 60}:'
                      '${((oxygen * oxyTotal).clamp(0, oxyTotal) % 60).toStringAsFixed(0).padLeft(2, '0')}',
                      style: const TextStyle(
                          fontSize: 13, fontWeight: FontWeight.w900, color: P.green),
                    ),
                  ]),
                  const SizedBox(height: 4),
                  _sbar(oxygen, P.green),
                  const SizedBox(height: 6),
                  _srow(L.t('thermal'), heat, P.orange),
                  _srow(L.t('pressRate'), pressure, P.cyan),
                  _srow(L.t('radRate'), radiation, P.violet),
                ]),
              ),
            ),
            const Spacer(),
            if (down != null)
              Padding(
                padding: const EdgeInsets.only(bottom: 16, left: 20, right: 20),
                child: Opacity(
                  opacity: (1 - downT * 0.5).clamp(0.0, 1.0),
                  child: Container(
                    padding: const EdgeInsets.symmetric(horizontal: 16, vertical: 10),
                    decoration: BoxDecoration(
                      color: P.card.withValues(alpha: 0.92),
                      borderRadius: BorderRadius.circular(14),
                      border: Border.all(color: P.dim.withValues(alpha: 0.5)),
                    ),
                    child: Text(_caption(down!),
                        textAlign: TextAlign.center,
                        style: const TextStyle(fontSize: 12.5, color: P.ink, height: 1.5)),
                  ),
                ),
              ),
            if (near && !planted && down == null)
              Padding(
                padding: const EdgeInsets.only(bottom: 10),
                child: GestureDetector(
                  onTap: _plant,
                  child: Container(
                    padding: const EdgeInsets.symmetric(horizontal: 22, vertical: 12),
                    decoration: BoxDecoration(
                      color: P.gold.withValues(alpha: 0.18),
                      borderRadius: BorderRadius.circular(30),
                      border: Border.all(color: P.gold),
                    ),
                    child: Row(mainAxisSize: MainAxisSize.min, children: [
                      const Icon(Icons.flag, color: P.gold, size: 18),
                      const SizedBox(width: 8),
                      Text(Save.i.ar ? 'احط العلم' : 'Plant the flag',
                          style: const TextStyle(
                              color: P.gold, fontWeight: FontWeight.w800, fontSize: 13)),
                    ]),
                  ),
                ),
              ),
            Padding(
              padding: const EdgeInsets.fromLTRB(16, 0, 16, 16),
              child: Row(children: [
                _holdBtn(Icons.arrow_back, L.t('left')),
                const SizedBox(width: 10),
                GestureDetector(
                  onTap: () {
                    if (y == 0) vy = widget.d.gravity * 0.75;
                  },
                  child: Container(
                    width: 64,
                    height: 64,
                    decoration: BoxDecoration(
                      shape: BoxShape.circle,
                      color: P.card.withValues(alpha: 0.85),
                      border: Border.all(color: P.line),
                    ),
                    child: Column(mainAxisAlignment: MainAxisAlignment.center, children: [
                      const Icon(Icons.arrow_upward, color: P.cyan, size: 22),
                      Text(L.t('jump'),
                          style: const TextStyle(fontSize: 9, color: P.dim)),
                    ]),
                  ),
                ),
                const SizedBox(width: 10),
                _holdBtn(Icons.arrow_forward, L.t('right')),
                const Spacer(),
                Text('${x.toStringAsFixed(0)} m',
                    style: const TextStyle(fontSize: 11, color: P.dim)),
              ]),
            ),
          ]),
        ),
      ]),
    );
  }

  Widget _sbar(double v, Color c) => ClipRRect(
        borderRadius: BorderRadius.circular(4),
        child: Container(
          height: 6,
          color: P.line.withValues(alpha: 0.5),
          child: FractionallySizedBox(
            alignment: AlignmentDirectional.centerStart,
            widthFactor: v.clamp(0.0, 1.0),
            child: Container(color: c),
          ),
        ),
      );

  Widget _srow(String label, double v, Color c) => Padding(
        padding: const EdgeInsets.only(top: 5),
        child: Row(children: [
          SizedBox(
            width: 52,
            child: Text(label, style: TextStyle(fontSize: 9, color: c)),
          ),
          Expanded(child: _sbar(v, c)),
        ]),
      );

  Widget _holdBtn(IconData icon, String label) {
    return GestureDetector(
      onTapDown: (_) => setState(() => moving = true),
      onTapUp: (_) => setState(() => moving = false),
      onTapCancel: () => setState(() => moving = false),
      child: Container(
        width: 64,
        height: 64,
        decoration: BoxDecoration(
          shape: BoxShape.circle,
          color: P.card.withValues(alpha: 0.85),
          border: Border.all(color: P.line),
        ),
        child: Column(mainAxisAlignment: MainAxisAlignment.center, children: [
          Icon(icon, color: P.cyan, size: 22),
          Text(label, style: const TextStyle(fontSize: 9, color: P.dim)),
        ]),
      ),
    );
  }
}

class EvaScenePainter extends CustomPainter {
  final Dest d;
  final int tod;
  final double x;
  final double walk;
  final double y;
  final bool planted;
  final double flagX;
  final String? down;
  final double downT;
  EvaScenePainter({
    required this.d,
    required this.tod,
    required this.x,
    required this.walk,
    required this.y,
    required this.planted,
    required this.flagX,
    this.down,
    this.downT = 0,
  });

  @override
  void paint(Canvas c, Size s) {
    final sky = d.skyFor(tod);
    c.drawRect(
      Offset.zero & s,
      Paint()
        ..shader = LinearGradient(
          begin: Alignment.topCenter,
          end: Alignment.bottomCenter,
          colors: [
            Color.lerp(const Color(0xFF05070F), sky, d.density > 0 ? 0.85 : 0.25)!,
            Color.lerp(const Color(0xFF0A0E1A), sky, 0.45)!,
          ],
        ).createShader(Offset.zero & s),
    );
    if (d.density <= 0) {
      final r = math.Random(5);
      for (var i = 0; i < 80; i++) {
        c.drawCircle(
          Offset(r.nextDouble() * s.width, r.nextDouble() * s.height * 0.6),
          r.nextDouble() * 1.2 + 0.2,
          _fill(const Color(0xFFFFFFFF).withValues(alpha: 0.3 + r.nextDouble() * 0.5)),
        );
      }
    }
    final horizon = s.height * 0.52;
    final groundRect = Rect.fromLTRB(0, horizon, s.width, s.height);
    c.drawRect(
      groundRect,
      Paint()
        ..shader = LinearGradient(
          begin: Alignment.topCenter,
          end: Alignment.bottomCenter,
          colors: [
            Color.lerp(d.groundA, const Color(0xFFFFFFFF), 0.08)!,
            d.groundB,
          ],
        ).createShader(groundRect),
    );
    c.save();
    c.clipRect(groundRect);
    drawSurfaceDetails(c, groundRect, d, x * 1.2, 1.6);
    c.restore();

    // العلم
    final fx = s.width * 0.5 + (flagX - x) * 1.6;
    if (fx > -60 && fx < s.width + 60) {
      final baseY = horizon + 40;
      c.drawLine(Offset(fx, baseY), Offset(fx, baseY - 62),
          _stroke(const Color(0xFFE8EEF8), 2.6));
      c.drawCircle(Offset(fx, baseY - 63), 2.2, _fill(P.gold));
      if (planted) {
        drawFlagCloth(
          c,
          Rect.fromLTWH(fx + 1.6, baseY - 61, 30, 20),
          Save.i.flag,
          walk * 0.15,
        );
      } else {
        c.drawLine(Offset(fx, baseY - 58), Offset(fx + 22, baseY - 51),
            _stroke(P.dim.withValues(alpha: 0.5), 2));
      }
    }

    // رائد الفضاء
    final ax = s.width * 0.5;
    final ay = horizon + 40 - y * 1.6;
    final t = down == null ? 0.0 : downT.clamp(0.0, 1.0);
    var sx = 1.0;
    var sy = 1.0;
    var rot = math.sin(walk) * 0.04;
    var dy = 0.0;
    switch (down) {
      case 'melt':
        sy = 1 - 0.45 * t;
        sx = 1 + 0.28 * t;
        break;
      case 'deflate':
        sy = 1 - 0.52 * t;
        sx = 1 - 0.14 * t;
        break;
      case 'crush':
        sx = 1 - 0.46 * t;
        sy = 1 - 0.22 * t;
        break;
      case 'lava':
        dy = 34 * t;
        break;
      case 'radiation':
        rot = rot + 1.1 * t;
        break;
      case 'glass':
        rot = rot + 0.5 * t;
        break;
      default:
        break;
    }
    c.save();
    c.translate(ax - 26, ay - 74 + dy);
    c.save();
    c.rotate(rot);
    c.scale(sx, sy);
    drawSuit(c, const Size(52, 78), Save.i.curSuit);
    c.restore();
    // تأثيرات النهاية
    if (down != null) {
      final rect = Rect.fromLTWH(-4, -4, 60, 86);
      if (down == 'freeze') {
        c.drawRect(rect, _fill(const Color(0xFFFFFFFF).withValues(alpha: 0.55 * t)));
        c.drawCircle(const Offset(22, 12), 14 + 6 * t,
            _fill(const Color(0xFFFFFFFF).withValues(alpha: 0.7 * t)));
      } else if (down == 'melt' || down == 'lava') {
        c.drawOval(
          Rect.fromCenter(center: const Offset(26, 80), width: 70, height: 22),
          _glow(P.orange.withValues(alpha: 0.7 * t), 18),
        );
        c.drawRect(rect, _fill(P.orange.withValues(alpha: 0.30 * t)));
      } else if (down == 'burn') {
        c.drawRect(rect, _fill(const Color(0xFFFF7A2E).withValues(alpha: 0.45 * t)));
        c.drawCircle(const Offset(26, 40), 26, _glow(P.gold.withValues(alpha: 0.6 * t), 20));
      } else if (down == 'crush') {
        c.drawRect(rect, _fill(const Color(0xFF000000).withValues(alpha: 0.55 * t)));
      } else if (down == 'radiation') {
        c.drawRect(rect, _fill(P.violet.withValues(alpha: 0.45 * t)));
        for (var i = 0; i < 5; i++) {
          c.drawCircle(Offset(26 + math.sin(i * 2.1) * 26, 40 + math.cos(i * 1.7) * 30),
              3 + 6 * t, _fill(const Color(0xFFFFFFFF).withValues(alpha: 0.30 * t)));
        }
      } else if (down == 'glass') {
        for (var i = 0; i < 4; i++) {
          c.drawLine(
            Offset(-10 + i * 8, -6),
            Offset(10 + i * 14, 90),
            _stroke(const Color(0xFFFFFFFF).withValues(alpha: 0.55 * t), 1.4),
          );
        }
      }
    }
    c.restore();
  }

  @override
  bool shouldRepaint(covariant EvaScenePainter old) => true;
}

// ---------------------------------------------------------------------------
//  الفوز
// ---------------------------------------------------------------------------
class WinScreen extends StatefulWidget {
  final Dest d;
  final FlightSim sim;
  final double suitLeft;
  const WinScreen({super.key, required this.d, required this.sim, required this.suitLeft});
  @override
  State<WinScreen> createState() => _WinScreenState();
}

class _WinScreenState extends State<WinScreen> {
  int gainedScore = 0;
  int gainedCoins = 0;

  @override
  void initState() {
    super.initState();
    final d = widget.d;
    final land = ((widget.sim.vLimit - widget.sim.impact).clamp(0.0, 12.0) * 8).round();
    final fuel = (widget.sim.fuel / widget.sim.fuelMax * 40).round();
    final suit = (widget.suitLeft * 80).round();
    gainedScore = d.scoreBase + land + fuel + suit;
    gainedCoins = (d.coinBase * (0.7 + 0.3 * widget.suitLeft)).round() + 30;
    Save.i.addResult(d.id, gainedScore, gainedCoins);
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      body: Bg(
        child: SafeArea(
          child: Padding(
            padding: const EdgeInsets.fromLTRB(20, 10, 20, 20),
            child: Column(children: [
              const SizedBox(height: 8),
              const Icon(Icons.workspace_premium, color: P.gold, size: 44),
              const SizedBox(height: 8),
              Text(L.t('win'),
                  style: const TextStyle(
                      fontSize: 24, fontWeight: FontWeight.w900, color: P.ink)),
              Text(widget.d.name, style: const TextStyle(fontSize: 12.5, color: P.dim)),
              const Spacer(),
              Panel(
                child: Column(children: [
                  Row(mainAxisAlignment: MainAxisAlignment.spaceEvenly, children: [
                    Column(children: [
                      Text(L.t('scoreEarned'),
                          style: const TextStyle(fontSize: 10, color: P.dim)),
                      Text('+$gainedScore',
                          style: const TextStyle(
                              fontSize: 24, fontWeight: FontWeight.w900, color: P.cyan)),
                    ]),
                    Column(children: [
                      Text(L.t('coinsEarned'),
                          style: const TextStyle(fontSize: 10, color: P.dim)),
                      Text('+$gainedCoins',
                          style: const TextStyle(
                              fontSize: 24, fontWeight: FontWeight.w900, color: P.gold)),
                    ]),
                  ]),
                  const SizedBox(height: 12),
                  Text('${L.t('score')}: ${Save.i.score}   •   ${L.t('coins')}: ${Save.i.coins}',
                      style: const TextStyle(fontSize: 11.5, color: P.dim)),
                ]),
              ),
              const Spacer(),
              BigBtn(
                label: L.t('menu'),
                icon: Icons.home_outlined,
                color: P.green,
                onTap: () => Navigator.of(context).popUntil((r) => r.isFirst),
              ),
              const SizedBox(height: 10),
              BigBtn(
                label: L.t('play'),
                icon: Icons.replay,
                color: P.cyan,
                onTap: () => Navigator.of(context).popUntil((r) => r.isFirst),
              ),
            ]),
          ),
        ),
      ),
    );
  }
}

// ---------------------------------------------------------------------------
//  التطبيق
// ---------------------------------------------------------------------------
class App extends StatelessWidget {
  const App({super.key});

  @override
  Widget build(BuildContext context) {
    return AnimatedBuilder(
      animation: Save.i,
      builder: (context, _) {
        return MaterialApp(
          title: 'Space Landing',
          debugShowCheckedModeBanner: false,
          theme: ThemeData(
            brightness: Brightness.dark,
            scaffoldBackgroundColor: P.navy,
            colorScheme: const ColorScheme.dark(
              primary: P.cyan,
              secondary: P.gold,
              surface: P.card,
            ),
            fontFamily: null,
            textTheme: const TextTheme(
              bodyMedium: TextStyle(color: P.ink),
              bodySmall: TextStyle(color: P.dim),
            ),
            splashFactory: NoSplash.splashFactory,
          ),
          builder: (context, child) {
            return Directionality(
              textDirection: Save.i.ar ? TextDirection.rtl : TextDirection.ltr,
              child: child ?? const SizedBox.shrink(),
            );
          },
          home: Save.i.introSeen ? const MenuScreen() : const IntroScreen(),
        );
      },
    );
  }
}

Future<void> main() async {
  WidgetsFlutterBinding.ensureInitialized();
  await SystemChrome.setPreferredOrientations([DeviceOrientation.portraitUp]);
  await Save.i.load();
  unawaited(Sfx.i.init());
  runApp(const App());
}