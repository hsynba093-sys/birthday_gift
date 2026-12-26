import 'package:flutter/material.dart';
import 'package:flutter/services.dart';
import 'dart:async';
import 'dart:math' as math;

void main() {
  SystemChrome.setSystemUIOverlayStyle(const SystemUiOverlayStyle(
    statusBarColor: Colors.transparent,
    statusBarIconBrightness: Brightness.light,
  ));
  runApp(const GiftApp());
}

void buzz([int ms = 15]) {
  HapticFeedback.lightImpact();
}

class GiftApp extends StatelessWidget {
  const GiftApp({super.key});

  @override
  Widget build(BuildContext context) {
    return MaterialApp(
      title: 'عيد ميلاد سعيد',
      debugShowCheckedModeBanner: false,
      theme: ThemeData(
        brightness: Brightness.dark,
        scaffoldBackgroundColor: const Color(0xFF1A0B1F),
        colorScheme: const ColorScheme.dark(
          primary: Color(0xFFFF5C8A),
          secondary: Color(0xFFFFC857),
        ),
        fontFamily: 'sans-serif',
      ),
      home: const GiftBoxPage(),
    );
  }
}

// ============ الشاشة 1: الصندوق ============
class GiftBoxPage extends StatefulWidget {
  const GiftBoxPage({super.key});

  @override
  State<GiftBoxPage> createState() => _GiftBoxPageState();
}

class _GiftBoxPageState extends State<GiftBoxPage>
    with SingleTickerProviderStateMixin {
  late AnimationController _controller;
  late Animation<double> _scaleAnim;
  late Animation<double> _rotateAnim;
  bool _opened = false;

  @override
  void initState() {
    super.initState();
    _controller = AnimationController(
      vsync: this,
      duration: const Duration(milliseconds: 900),
    );
    _scaleAnim = Tween(begin: 1.0, end: 1.6).animate(
      CurvedAnimation(parent: _controller, curve: Curves.easeOutBack),
    );
    _rotateAnim = Tween(begin: 0.0, end: 0.2).animate(
      CurvedAnimation(parent: _controller, curve: Curves.easeInOut),
    );
  }

  void _openGift() {
    if (_opened) return;
    buzz(50);
    setState(() => _opened = true);
    _controller.forward();
    Future.delayed(const Duration(milliseconds: 1000), () {
      if (!mounted) return;
      Navigator.of(context).pushReplacement(
        PageRouteBuilder(
          transitionDuration: const Duration(milliseconds: 700),
          pageBuilder: (_, __, ___) => const LoveMessagePage(),
          transitionsBuilder: (_, anim, __, child) {
            return FadeTransition(opacity: anim, child: child);
          },
        ),
      );
    });
  }

  @override
  void dispose() {
    _controller.dispose();
    super.dispose();
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      body: Container(
        decoration: const BoxDecoration(
          gradient: RadialGradient(
            center: Alignment.center,
            radius: 1.2,
            colors: [
              Color(0xFF3D1635),
              Color(0xFF1A0B1F),
            ],
          ),
        ),
        child: SafeArea(
          child: Center(
            child: Column(
              mainAxisAlignment: MainAxisAlignment.center,
              children: [
                const Text(
                  '🎁',
                  style: TextStyle(fontSize: 20, color: Color(0xFFFFC857)),
                ),
                const SizedBox(height: 8),
                const Text(
                  'اضغط على الصندوق',
                  style: TextStyle(
                    color: Colors.white70,
                    fontSize: 16,
                    letterSpacing: 1.2,
                  ),
                ),
                const SizedBox(height: 40),
                GestureDetector(
                  onTap: _openGift,
                  child: AnimatedBuilder(
                    animation: _controller,
                    builder: (_, child) {
                      return Transform.scale(
                        scale: _scaleAnim.value,
                        child: Transform.rotate(
                          angle: _rotateAnim.value,
                          child: child,
                        ),
                      );
                    },
                    child: Container(
                      width: 180,
                      height: 180,
                      decoration: BoxDecoration(
                        gradient: const LinearGradient(
                          begin: Alignment.topLeft,
                          end: Alignment.bottomRight,
                          colors: [Color(0xFFFF5C8A), Color(0xFFFFC857)],
                        ),
                        borderRadius: BorderRadius.circular(28),
                        boxShadow: [
                          BoxShadow(
                            color: const Color(0xFFFF5C8A).withOpacity(0.5),
                            blurRadius: 40,
                            spreadRadius: 4,
                          ),
                        ],
                      ),
                      child: const Center(
                        child: Text(
                          '🎁',
                          style: TextStyle(fontSize: 90),
                        ),
                      ),
                    ),
                  ),
                ),
                const SizedBox(height: 40),
                const Text(
                  'لحظة واحدة... وتبدأ المفاجأة',
                  style: TextStyle(
                    color: Colors.white54,
                    fontSize: 13,
                  ),
                ),
              ],
            ),
          ),
        ),
      ),
    );
  }
}

// ============ الشاشة 2: رسالة الحب ============
class LoveMessagePage extends StatefulWidget {
  const LoveMessagePage({super.key});

  @override
  State<LoveMessagePage> createState() => _LoveMessagePageState();
}

class _LoveMessagePageState extends State<LoveMessagePage> {
  final String _fullMessage =
      'كل عام وأنتِ الحب الأجمل،\n'
      'وكل عام وأنتِ الضحكة التي تشرق\n'
      'في كل أيامي،\n'
      'يا أجمل ما حدث لي في هذه الحياة. ❤️';

  String _displayed = '';
  int _index = 0;
  Timer? _timer;

  @override
  void initState() {
    super.initState();
    _startTyping();
  }

  void _startTyping() {
    _timer = Timer.periodic(const Duration(milliseconds: 60), (t) {
      if (_index >= _fullMessage.length) {
        t.cancel();
        return;
      }
      setState(() {
        _displayed += _fullMessage[_index];
        _index++;
      });
    });
  }

  @override
  void dispose() {
    _timer?.cancel();
    super.dispose();
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      body: Container(
        decoration: const BoxDecoration(
          gradient: LinearGradient(
            begin: Alignment.topCenter,
            end: Alignment.bottomCenter,
            colors: [Color(0xFF3D1635), Color(0xFF1A0B1F)],
          ),
        ),
        child: SafeArea(
          child: Padding(
            padding: const EdgeInsets.all(28),
            child: Column(
              mainAxisAlignment: MainAxisAlignment.center,
              children: [
                const Text(
                  '💌',
                  style: TextStyle(fontSize: 60),
                ),
                const SizedBox(height: 24),
                Expanded(
                  child: Center(
                    child: Text(
                      _displayed,
                      textAlign: TextAlign.center,
                      style: const TextStyle(
                        fontSize: 20,
                        height: 1.8,
                        color: Colors.white,
                        fontWeight: FontWeight.w500,
                      ),
                    ),
                  ),
                ),
                if (_index >= _fullMessage.length)
                  ElevatedButton(
                    onPressed: () {
                      buzz();
                      Navigator.of(context).push(
                        MaterialPageRoute(
                          builder: (_) => const CakePage(),
                        ),
                      );
                    },
                    style: ElevatedButton.styleFrom(
                      backgroundColor: const Color(0xFFFF5C8A),
                      padding: const EdgeInsets.symmetric(
                        horizontal: 40,
                        vertical: 14,
                      ),
                      shape: RoundedRectangleBorder(
                        borderRadius: BorderRadius.circular(30),
                      ),
                    ),
                    child: const Text(
                      'التالي 🎂',
                      style: TextStyle(
                        fontSize: 16,
                        fontWeight: FontWeight.bold,
                        color: Colors.white,
                      ),
                    ),
                  ),
              ],
            ),
          ),
        ),
      ),
    );
  }
}

// ============ الشاشة 3: الكيكة والشموع ============
class CakePage extends StatefulWidget {
  const CakePage({super.key});

  @override
  State<CakePage> createState() => _CakePageState();
}

class _CakePageState extends State<CakePage>
    with SingleTickerProviderStateMixin {
  int _candlesLeft = 5;
  late AnimationController _celebrateCtrl;
  bool _celebrating = false;

  @override
  void initState() {
    super.initState();
    _celebrateCtrl = AnimationController(
      vsync: this,
      duration: const Duration(seconds: 3),
    );
  }

  void _blowCandle() {
    if (_candlesLeft <= 0) return;
    buzz(30);
    setState(() => _candlesLeft--);
    if (_candlesLeft == 0) {
      setState(() => _celebrating = true);
      _celebrateCtrl.forward();
    }
  }

  @override
  void dispose() {
    _celebrateCtrl.dispose();
    super.dispose();
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      body: Container(
        decoration: const BoxDecoration(
          gradient: LinearGradient(
            begin: Alignment.topCenter,
            end: Alignment.bottomCenter,
            colors: [Color(0xFF3D1635), Color(0xFF1A0B1F)],
          ),
        ),
        child: SafeArea(
          child: Center(
            child: Padding(
              padding: const EdgeInsets.all(20),
              child: Column(
                mainAxisAlignment: MainAxisAlignment.center,
                children: [
                  const Text(
                    'عيد ميلاد سعيد 💖',
                    style: TextStyle(
                      fontSize: 26,
                      fontWeight: FontWeight.bold,
                      color: Color(0xFFFFC857),
                    ),
                  ),
                  const SizedBox(height: 40),
                  // الكيكة
                  Container(
                    width: 240,
                    height: 200,
                    decoration: BoxDecoration(
                      color: const Color(0xFFFFE0EC),
                      borderRadius: BorderRadius.circular(20),
                      boxShadow: [
                        BoxShadow(
                          color: const Color(0xFFFF5C8A).withOpacity(0.4),
                          blurRadius: 30,
                          spreadRadius: 5,
                        ),
                      ],
                    ),
                    child: Stack(
                      alignment: Alignment.topCenter,
                      children: [
                        // الشموع
                        Positioned(
                          top: -20,
                          child: Row(
                            mainAxisAlignment: MainAxisAlignment.center,
                            children: List.generate(5, (i) {
                              final isLit = i < _candlesLeft;
                              return GestureDetector(
                                onTap: _blowCandle,
                                child: Container(
                                  margin: const EdgeInsets.symmetric(horizontal: 8),
                                  width: 20,
                                  child: Column(
                                    children: [
                                      if (isLit)
                                        const Text('🔥', style: TextStyle(fontSize: 18)),
                                      Container(
                                        width: 8,
                                        height: 45,
                                        decoration: BoxDecoration(
                                          color: const Color(0xFFFF5C8A),
                                          borderRadius: BorderRadius.circular(4),
                                        ),
                                      ),
                                    ],
                                  ),
                                ),
                              );
                            }),
                          ),
                        ),
                        const Center(
                          child: Text(
                            '🎂',
                            style: TextStyle(fontSize: 100),
                          ),
                        ),
                      ],
                    ),
                  ),
                  const SizedBox(height: 30),
                  if (_candlesLeft > 0)
                    Text(
                      'اضغط على الشموع لإطفائها ($_candlesLeft)',
                      style: const TextStyle(color: Colors.white70, fontSize: 15),
                    ),
                  if (_celebrating)
                    AnimatedBuilder(
                      animation: _celebrateCtrl,
                      builder: (_, __) {
                        return Column(
                          children: [
                            const Text(
                              '🎉🎊 كل عام وأنتِ بخير 🎊🎉',
                              textAlign: TextAlign.center,
                              style: TextStyle(
                                fontSize: 22,
                                fontWeight: FontWeight.bold,
                                color: Color(0xFFFFC857),
                              ),
                            ),
                            const SizedBox(height: 30),
                            ElevatedButton(
                              onPressed: () {
                                buzz();
                                Navigator.of(context).push(
                                  MaterialPageRoute(
                                    builder: (_) => const GiftsPage(),
                                  ),
                                );
                              },
                              style: ElevatedButton.styleFrom(
                                backgroundColor: const Color(0xFFFF5C8A),
                                padding: const EdgeInsets.symmetric(
                                  horizontal: 40,
                                  vertical: 14,
                                ),
                                shape: RoundedRectangleBorder(
                                  borderRadius: BorderRadius.circular(30),
                                ),
                              ),
                              child: const Text(
                                '🎁 هدايا لك',
                                style: TextStyle(
                                  fontSize: 16,
                                  fontWeight: FontWeight.bold,
                                  color: Colors.white,
                                ),
                              ),
                            ),
                          ],
                        );
                      },
                    ),
                ],
              ),
            ),
          ),
        ),
      ),
    );
  }
}

// ============ الشاشة 4: بطاقات الهدايا ============
class GiftsPage extends StatefulWidget {
  const GiftsPage({super.key});

  @override
  State<GiftsPage> createState() => _GiftsPageState();
}

class _GiftsPageState extends State<GiftsPage> {
  final List<Map<String, String>> _gifts = [
    {'icon': '💍', 'title': 'هدية 1', 'desc': 'تفاصيلها ستكون مفاجأة…'},
    {'icon': '🌹', 'title': 'هدية 2', 'desc': 'وردة لكل يوم جميل معك'},
    {'icon': '✈️', 'title': 'هدية 3', 'desc': 'رحلة إلى مكان تحلمين به'},
  ];

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      body: Container(
        decoration: const BoxDecoration(
          gradient: LinearGradient(
            begin: Alignment.topCenter,
            end: Alignment.bottomCenter,
            colors: [Color(0xFF3D1635), Color(0xFF1A0B1F)],
          ),
        ),
        child: SafeArea(
          child: Padding(
            padding: const EdgeInsets.all(20),
            child: Column(
              children: [
                const SizedBox(height: 20),
                const Text(
                  'هداياك 🎁',
                  style: TextStyle(
                    fontSize: 28,
                    fontWeight: FontWeight.bold,
                    color: Color(0xFFFFC857),
                  ),
                ),
                const SizedBox(height: 8),
                const Text(
                  'اضغط على كل بطاقة لتكتشف مفاجأتك',
                  style: TextStyle(color: Colors.white60, fontSize: 14),
                ),
                const SizedBox(height: 30),
                Expanded(
                  child: ListView.builder(
                    itemCount: _gifts.length,
                    itemBuilder: (_, i) {
                      final g = _gifts[i];
                      return _GiftCard(
                        icon: g['icon']!,
                        title: g['title']!,
                        desc: g['desc']!,
                      );
                    },
                  ),
                ),
                const SizedBox(height: 10),
                TextButton(
                  onPressed: () {
                    buzz();
                    Navigator.of(context).pushAndRemoveUntil(
                      MaterialPageRoute(builder: (_) => const GiftBoxPage()),
                      (_) => false,
                    );
                  },
                  child: const Text(
                    '🔄 إعادة الرحلة',
                    style: TextStyle(color: Colors.white54),
                  ),
                ),
              ],
            ),
          ),
        ),
      ),
    );
  }
}

class _GiftCard extends StatefulWidget {
  final String icon;
  final String title;
  final String desc;
  const _GiftCard({
    required this.icon,
    required this.title,
    required this.desc,
  });

  @override
  State<_GiftCard> createState() => _GiftCardState();
}

class _GiftCardState extends State<_GiftCard> {
  bool _open = false;

  @override
  Widget build(BuildContext context) {
    return GestureDetector(
      onTap: () {
        buzz(40);
        setState(() => _open = !_open);
      },
      child: AnimatedContainer(
        duration: const Duration(milliseconds: 400),
        curve: Curves.easeOutBack,
        margin: const EdgeInsets.only(bottom: 16),
        padding: const EdgeInsets.all(20),
        decoration: BoxDecoration(
          gradient: LinearGradient(
            colors: _open
                ? [const Color(0xFFFF5C8A), const Color(0xFFFFC857)]
                : [const Color(0xFF3D1635), const Color(0xFF2A0F26)],
          ),
          borderRadius: BorderRadius.circular(20),
          border: Border.all(
            color: const Color(0xFFFFC857).withOpacity(0.4),
            width: 1.5,
          ),
          boxShadow: [
            BoxShadow(
              color: const Color(0xFFFF5C8A).withOpacity(_open ? 0.5 : 0.15),
              blurRadius: _open ? 30 : 12,
              spreadRadius: _open ? 2 : 0,
            ),
          ],
        ),
        child: Row(
          children: [
            AnimatedRotation(
              turns: _open ? 0.1 : 0,
              duration: const Duration(milliseconds: 400),
              child: Text(
                widget.icon,
                style: const TextStyle(fontSize: 42),
              ),
            ),
            const SizedBox(width: 16),
            Expanded(
              child: Column(
                crossAxisAlignment: CrossAxisAlignment.start,
                children: [
                  Text(
                    widget.title,
                    style: const TextStyle(
                      fontSize: 18,
                      fontWeight: FontWeight.bold,
                      color: Colors.white,
                    ),
                  ),
                  const SizedBox(height: 4),
                  AnimatedCrossFade(
                    duration: const Duration(milliseconds: 300),
                    crossFadeState: _open
                        ? CrossFadeState.showSecond
                        : CrossFadeState.showFirst,
                    firstChild: const Text(
                      'اضغط لفتح المفاجأة 🎁',
                      style: TextStyle(color: Colors.white60, fontSize: 13),
                    ),
                    secondChild: Text(
                      widget.desc,
                      style: const TextStyle(
                        color: Colors.white,
                        fontSize: 14,
                        fontWeight: FontWeight.w500,
                      ),
                    ),
                  ),
                ],
              ),
            ),
            Icon(
              _open ? Icons.favorite : Icons.lock_outline,
              color: _open ? Colors.white : const Color(0xFFFFC857),
            ),
          ],
        ),
      ),
    );
  }
}
