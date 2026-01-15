import 'package:flutter/material.dart';
import 'package:font_awesome_flutter/font_awesome_flutter.dart';
import 'package:google_fonts/google_fonts.dart';
import 'package:url_launcher/url_launcher.dart';

void main() {
  runApp(const MyApp());
}

class MyApp extends StatefulWidget {
  const MyApp({super.key});

  @override
  State<MyApp> createState() => _MyAppState();
}

class _MyAppState extends State<MyApp> {
  ThemeMode _themeMode = ThemeMode.light;

  void _toggleThemeMode() {
    setState(() {
      _themeMode =
          _themeMode == ThemeMode.light ? ThemeMode.dark : ThemeMode.light;
    });
  }

  @override
  Widget build(BuildContext context) {
    return MaterialApp(
      themeMode: _themeMode,
      theme: ThemeData(
        brightness: Brightness.light,
        textTheme: GoogleFonts.barlowTextTheme(),
      ),
      darkTheme: ThemeData(
        brightness: Brightness.dark,
        textTheme: GoogleFonts.barlowTextTheme(
          ThemeData(brightness: Brightness.dark).textTheme,
        ),
      ),
      title: 'Flutter Demo',
      home: PortfolioPage(onToggleTheme: _toggleThemeMode),
    );
  }
}

class PortfolioPage extends StatefulWidget {
  final VoidCallback onToggleTheme;

  const PortfolioPage({super.key, required this.onToggleTheme});

  @override
  State<PortfolioPage> createState() => _PortfolioPageState();
}

class _PortfolioPageState extends State<PortfolioPage> {
  bool _show = false;

  @override
  void initState() {
    super.initState();
    // Trigger entrance animations after first frame.
    WidgetsBinding.instance.addPostFrameCallback((_) {
      if (mounted) {
        setState(() => _show = true);
      }
    });
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      floatingActionButton: AnimatedFadeSlide(
        show: _show,
        delay: const Duration(milliseconds: 420),
        duration: const Duration(milliseconds: 450),
        offset: const Offset(0, 0.04),
        child: FloatingActionButton(
          tooltip: 'Jour / Nuit',
          onPressed: widget.onToggleTheme,
          child: Icon(
            Theme.of(context).brightness == Brightness.dark
                ? Icons.light_mode
                : Icons.dark_mode,
          ),
        ),
      ),
      body: SafeArea(
        child: Column(
          children: [
            AnimatedFadeSlide(
              show: _show,
              duration: const Duration(milliseconds: 650),
              curve: Curves.easeOutCubic,
              offset: const Offset(0, 0.05),
              child: ProfileHeader(
                backgroundImage: 'assets/images/background.jpg',
                profileImage: 'assets/images/profil.png',
                onToggleTheme: widget.onToggleTheme,
              ),
            ),
            const SizedBox(height: 80),
            Padding(
              padding: const EdgeInsets.all(16),
              child: IntrinsicHeight(
                child: Row(
                  children: [
                    // Carte d'info (légèrement tournée à gauche)
                    Expanded(
                      child: AnimatedFadeSlide(
                        show: _show,
                        delay: const Duration(milliseconds: 120),
                        duration: const Duration(milliseconds: 650),
                        curve: Curves.easeOutCubic,
                        offset: const Offset(-0.06, 0),
                        child: Transform.rotate(
                          angle: -0.05,
                          child: Transform.translate(
                            offset: const Offset(10, -3),
                            child: const InfoCard(
                              name: 'François',
                              birthDate: '06/12/2005',
                              city: 'Limoges',
                              profession: 'Développeur',
                            ),
                          ),
                        ),
                      ),
                    ),
                    const SizedBox(width: 16),
                    // Carte QR Code (légèrement tournée à droite)
                    Expanded(
                      child: AnimatedFadeSlide(
                        show: _show,
                        delay: const Duration(milliseconds: 180),
                        duration: const Duration(milliseconds: 650),
                        curve: Curves.easeOutCubic,
                        offset: const Offset(0.06, 0),
                        child: Transform.rotate(
                          angle: 0.07,
                          child: Transform.translate(
                            offset: const Offset(-10, 5),
                            child: const QrCard(
                              qrCodeImage: 'assets/images/qrcode.png',
                              label: 'Github',
                            ),
                          ),
                        ),
                      ),
                    ),
                  ],
                ),
              ),
            ),
            const SizedBox(height: 20),
            AnimatedFadeSlide(
              show: _show,
              delay: const Duration(milliseconds: 260),
              duration: const Duration(milliseconds: 600),
              curve: Curves.easeOutCubic,
              offset: const Offset(0, 0.03),
              child: const TechIconsRow(),
            ),
            const Spacer(),
            // On va ajouter la suite ici
            AnimatedFadeSlide(
              show: _show,
              delay: const Duration(milliseconds: 340),
              duration: const Duration(milliseconds: 600),
              curve: Curves.easeOutCubic,
              offset: const Offset(0, 0.02),
              child: Image.asset('assets/images/logo.png', width: 100),
            ),
          ],
        ),
      ),
    );
  }
}

class ProfileHeader extends StatelessWidget {
  final String backgroundImage;
  final String profileImage;
  final VoidCallback onToggleTheme;

  const ProfileHeader({
    super.key,
    required this.backgroundImage,
    required this.profileImage,
    required this.onToggleTheme,
  });

  @override
  Widget build(BuildContext context) {
    return Padding(
      padding: const EdgeInsets.all(8),
      child: Stack(
        alignment: Alignment.center,
        children: [
          // Image de fond
          Container(
            height: 300,
            width: double.infinity,
            clipBehavior: Clip.hardEdge,
            decoration: BoxDecoration(
              borderRadius: const BorderRadius.all(Radius.circular(50)),
              image: DecorationImage(
                image: AssetImage(backgroundImage),
                fit: BoxFit.cover,
              ),
            ),
            child: Container(
              decoration: BoxDecoration(
                gradient: LinearGradient(
                  colors: [
                    Colors.black.withAlpha(100),
                    Colors.black.withAlpha(50),
                  ],
                  begin: Alignment.topCenter,
                  end: Alignment.bottomCenter,
                ),
              ),
            ),
          ),
          // Photo de profil qui déborde en bas
          Positioned(
            bottom: 0,
            child: Transform.translate(
              offset: const Offset(0, 80),
              child: TweenAnimationBuilder<double>(
                tween: Tween(begin: 0.96, end: 1),
                duration: const Duration(milliseconds: 900),
                curve: Curves.easeOutBack,
                builder: (context, value, child) {
                  return Transform.scale(scale: value, child: child);
                },
                child: Container(
                  height: 250,
                  width: 250,
                  clipBehavior: Clip.hardEdge,
                  decoration: BoxDecoration(
                    boxShadow: [
                      BoxShadow(
                        color: Colors.black.withAlpha(50),
                        blurRadius: 10,
                        offset: const Offset(0, 4),
                      ),
                    ],
                    borderRadius: BorderRadius.circular(50),
                    image: DecorationImage(
                      image: AssetImage(profileImage),
                      fit: BoxFit.cover,
                    ),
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

class InfoCard extends StatelessWidget {
  final String name;
  final String birthDate;
  final String city;
  final String profession;

  const InfoCard({
    super.key,
    required this.name,
    required this.birthDate,
    required this.city,
    required this.profession,
  });

  @override
  Widget build(BuildContext context) {
    return Container(
      padding: const EdgeInsets.all(16),
      decoration: BoxDecoration(
        boxShadow: [
          BoxShadow(
            color: Colors.black.withAlpha(50),
            blurRadius: 8,
            offset: const Offset(0, 4),
          ),
        ],
        gradient: const LinearGradient(
          colors: [Color(0xffba7f4c), Color.fromARGB(255, 192, 112, 59)],
          begin: Alignment.topLeft,
          end: Alignment.bottomRight,
        ),
        borderRadius: BorderRadius.circular(20),
      ),
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        mainAxisAlignment: MainAxisAlignment.spaceAround,
        children: [
          Text(
            name,
            style: const TextStyle(
              color: Colors.white,
              fontSize: 24,
              fontWeight: FontWeight.bold,
            ),
          ),
          InfoField(label: 'Date de naissance', value: birthDate),
          InfoField(label: 'Ville', value: city),
          InfoField(label: 'Profession', value: profession),
        ],
      ),
    );
  }
}

class InfoField extends StatelessWidget {
  final String label;
  final String value;

  const InfoField({super.key, required this.label, required this.value});

  @override
  Widget build(BuildContext context) {
    return Column(
      crossAxisAlignment: CrossAxisAlignment.start,
      children: [
        Text(label, style: TextStyle(color: Colors.grey.shade200)),
        Text(
          value,
          style: const TextStyle(
            color: Colors.white,
            fontWeight: FontWeight.w700,
          ),
        ),
      ],
    );
  }
}

class QrCard extends StatelessWidget {
  final String qrCodeImage;
  final String label;

  const QrCard({super.key, required this.qrCodeImage, required this.label});

  @override
  Widget build(BuildContext context) {
    return Container(
      padding: const EdgeInsets.all(16),
      decoration: BoxDecoration(
        boxShadow: [
          BoxShadow(
            color: Colors.black.withAlpha(50),
            blurRadius: 8,
            offset: const Offset(0, 4),
          ),
        ],
        gradient: const LinearGradient(
          colors: [Color(0xFF5ea3c5), Color(0xFFa1c4d9)],
          begin: Alignment.topLeft,
          end: Alignment.bottomRight,
        ),
        borderRadius: BorderRadius.circular(20),
      ),
      child: Column(
        children: [
          Image.asset(qrCodeImage, width: double.infinity),
          Text(
            label,
            style: const TextStyle(
              color: Colors.white,
              fontSize: 18,
              fontWeight: FontWeight.bold,
            ),
          ),
        ],
      ),
    );
  }
}

class TechIconsRow extends StatelessWidget {
  const TechIconsRow({super.key});

  @override
  Widget build(BuildContext context) {
    return const Padding(
      padding: EdgeInsets.symmetric(horizontal: 32),
      child: Row(
        mainAxisAlignment: MainAxisAlignment.spaceBetween,
        children: [
          TechIcon(
            icon: FontAwesomeIcons.flutter,
            gradientColors: [Color(0xFFEA842B), Color.fromARGB(255, 237, 171, 114)],
            url: 'https://flutter.dev',
          ),
          TechIcon(
            icon: FontAwesomeIcons.angular,
            gradientColors: [Color(0xffdd0031), Color.fromARGB(255, 239, 100, 79)],
            url: 'https://angular.dev',
          ),
          TechIcon(
            icon: FontAwesomeIcons.react,
            gradientColors: [Color(0xFF43D6FF), Color.fromARGB(255, 130, 223, 250)],
            url: 'https://react.dev',
          ),
          TechIcon(
            icon: FontAwesomeIcons.wordpress,
            gradientColors: [Color(0xfff05032), Color.fromARGB(255, 248, 130, 100)],
            url: 'https://wordpress.org',
          ),
          TechIcon(
            icon: FontAwesomeIcons.vuejs,
            gradientColors: [Color(0xff764abc), Color.fromARGB(255, 130, 100, 223)],
            url: 'https://vuejs.org',
          ),
        ],
      ),
    );
  }
}

class TechIcon extends StatelessWidget {
  final IconData icon;
  final List<Color> gradientColors;
  final String url;

  const TechIcon({
    super.key,
    required this.icon,
    required this.gradientColors,
    required this.url,
  });

  @override
  Widget build(BuildContext context) {
    return _Pressable(
      onTap: () async {
        final uri = Uri.parse(url);
        if (await canLaunchUrl(uri)) {
          await launchUrl(uri, mode: LaunchMode.externalApplication);
        }
      },
      child: Container(
        width: 60,
        height: 60,
        alignment: Alignment.center,
        padding: const EdgeInsets.symmetric(horizontal: 8),
        decoration: BoxDecoration(
          boxShadow: [
            BoxShadow(
              color: Colors.black.withAlpha(30),
              blurRadius: 4,
              offset: const Offset(0, 4),
            ),
          ],
          gradient: LinearGradient(
            colors: gradientColors,
            begin: Alignment.topLeft,
            end: Alignment.bottomRight,
          ),
          borderRadius: BorderRadius.circular(16),
        ),
        child: FaIcon(icon, color: Colors.white),
      ),
    );
  }
}

class AnimatedFadeSlide extends StatefulWidget {
  final bool show;
  final Widget child;
  final Offset offset;
  final Duration duration;
  final Duration delay;
  final Curve curve;

  const AnimatedFadeSlide({
    super.key,
    required this.show,
    required this.child,
    this.offset = const Offset(0, 0.04),
    this.duration = const Duration(milliseconds: 500),
    this.delay = Duration.zero,
    this.curve = Curves.easeOutCubic,
  });

  @override
  State<AnimatedFadeSlide> createState() => _AnimatedFadeSlideState();
}

class _AnimatedFadeSlideState extends State<AnimatedFadeSlide> {
  bool _run = false;

  @override
  void didUpdateWidget(covariant AnimatedFadeSlide oldWidget) {
    super.didUpdateWidget(oldWidget);
    if (widget.show && !oldWidget.show) {
      _startWithDelay();
    }
  }

  @override
  void initState() {
    super.initState();
    if (widget.show) {
      _startWithDelay();
    }
  }

  void _startWithDelay() {
    if (widget.delay == Duration.zero) {
      setState(() => _run = true);
      return;
    }
    Future.delayed(widget.delay, () {
      if (mounted) setState(() => _run = true);
    });
  }

  @override
  Widget build(BuildContext context) {
    final targetOffset = _run ? Offset.zero : widget.offset;
    final targetOpacity = _run ? 1.0 : 0.0;
    return AnimatedSlide(
      offset: targetOffset,
      duration: widget.duration,
      curve: widget.curve,
      child: AnimatedOpacity(
        opacity: targetOpacity,
        duration: widget.duration,
        curve: widget.curve,
        child: widget.child,
      ),
    );
  }
}

class _Pressable extends StatefulWidget {
  final Widget child;
  final Future<void> Function() onTap;

  const _Pressable({required this.child, required this.onTap});

  @override
  State<_Pressable> createState() => _PressableState();
}

class _PressableState extends State<_Pressable> {
  bool _pressed = false;

  @override
  Widget build(BuildContext context) {
    return GestureDetector(
      behavior: HitTestBehavior.translucent,
      onTapDown: (_) => setState(() => _pressed = true),
      onTapUp: (_) => setState(() => _pressed = false),
      onTapCancel: () => setState(() => _pressed = false),
      onTap: () async {
        await widget.onTap();
      },
      child: AnimatedScale(
        scale: _pressed ? 0.94 : 1.0,
        duration: const Duration(milliseconds: 120),
        curve: Curves.easeOut,
        child: widget.child,
      ),
    );
  }
}
