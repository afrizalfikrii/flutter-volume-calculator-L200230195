import 'package:flutter/material.dart';
import 'dart:ui';
import 'dart:math';

void main() {
  runApp(const VolumeCalculatorApp());
}

// ===================== APP ENTRY =====================
class VolumeCalculatorApp extends StatelessWidget {
  const VolumeCalculatorApp({super.key});

  @override
  Widget build(BuildContext context) {
    return MaterialApp(
      title: 'Kalkulator Volume 3D',
      debugShowCheckedModeBanner: false,
      theme: ThemeData.dark().copyWith(
        scaffoldBackgroundColor: const Color(0xFF0A0E1A),
        appBarTheme: const AppBarTheme(
          backgroundColor: Colors.transparent,
          elevation: 0,
          centerTitle: true,
          titleTextStyle: TextStyle(
            color: Colors.white,
            fontSize: 22,
            fontWeight: FontWeight.w800,
            letterSpacing: 1.2,
          ),
          iconTheme: IconThemeData(color: Colors.white),
        ),
      ),
      home: const HomePage(),
    );
  }
}

// ===================== ANIMATED BACKGROUND =====================
class AnimatedBackground extends StatefulWidget {
  final Widget child;
  const AnimatedBackground({super.key, required this.child});

  @override
  State<AnimatedBackground> createState() => _AnimatedBackgroundState();
}

class _AnimatedBackgroundState extends State<AnimatedBackground>
    with TickerProviderStateMixin {
  late AnimationController _orb1;
  late AnimationController _orb2;
  late AnimationController _orb3;

  @override
  void initState() {
    super.initState();
    _orb1 = AnimationController(
      vsync: this,
      duration: const Duration(seconds: 8),
    )..repeat(reverse: true);
    _orb2 = AnimationController(
      vsync: this,
      duration: const Duration(seconds: 11),
    )..repeat(reverse: true);
    _orb3 = AnimationController(
      vsync: this,
      duration: const Duration(seconds: 14),
    )..repeat(reverse: true);
  }

  @override
  void dispose() {
    _orb1.dispose();
    _orb2.dispose();
    _orb3.dispose();
    super.dispose();
  }

  @override
  Widget build(BuildContext context) {
    final size = MediaQuery.of(context).size;
    return Stack(
      children: [
        // Dark base gradient
        Container(
          decoration: const BoxDecoration(
            gradient: LinearGradient(
              begin: Alignment.topLeft,
              end: Alignment.bottomRight,
              colors: [Color(0xFF0A0E1A), Color(0xFF0D1220), Color(0xFF0A0E1A)],
            ),
          ),
        ),
        // Orb 1 – Violet
        AnimatedBuilder(
          animation: _orb1,
          builder: (_, __) => Positioned(
            top: -60 + _orb1.value * 40,
            left: -60 + _orb1.value * 30,
            child: _glowOrb(320, const Color(0xFF7C3AED), 0.35),
          ),
        ),
        // Orb 2 – Cyan
        AnimatedBuilder(
          animation: _orb2,
          builder: (_, __) => Positioned(
            bottom: -80 + _orb2.value * 50,
            right: -80 + _orb2.value * 40,
            child: _glowOrb(300, const Color(0xFF06B6D4), 0.3),
          ),
        ),
        // Orb 3 – Pink
        AnimatedBuilder(
          animation: _orb3,
          builder: (_, __) => Positioned(
            top: size.height * 0.3 + _orb3.value * 60,
            left: size.width * 0.55 + _orb3.value * 20,
            child: _glowOrb(220, const Color(0xFFEC4899), 0.25),
          ),
        ),
        // Blur overlay
        BackdropFilter(
          filter: ImageFilter.blur(sigmaX: 70, sigmaY: 70),
          child: Container(color: Colors.transparent),
        ),
        SafeArea(child: widget.child),
      ],
    );
  }

  Widget _glowOrb(double size, Color color, double opacity) {
    return Container(
      width: size,
      height: size,
      decoration: BoxDecoration(
        shape: BoxShape.circle,
        color: color.withValues(alpha: opacity),
        boxShadow: [
          BoxShadow(
            color: color.withValues(alpha: 0.15),
            blurRadius: 80,
            spreadRadius: 30,
          ),
        ],
      ),
    );
  }
}

// ===================== GLASS CARD =====================
class GlassCard extends StatelessWidget {
  final Widget child;
  final EdgeInsetsGeometry padding;
  final VoidCallback? onTap;
  final Color? borderColor;

  const GlassCard({
    super.key,
    required this.child,
    this.padding = const EdgeInsets.all(20),
    this.onTap,
    this.borderColor,
  });

  @override
  Widget build(BuildContext context) {
    return GestureDetector(
      onTap: onTap,
      child: ClipRRect(
        borderRadius: BorderRadius.circular(28),
        child: BackdropFilter(
          filter: ImageFilter.blur(sigmaX: 20, sigmaY: 20),
          child: AnimatedContainer(
            duration: const Duration(milliseconds: 200),
            padding: padding,
            decoration: BoxDecoration(
              color: Colors.white.withValues(alpha: 0.07),
              borderRadius: BorderRadius.circular(28),
              border: Border.all(
                color: (borderColor ?? Colors.white).withValues(alpha: 0.18),
                width: 1.5,
              ),
              boxShadow: [
                BoxShadow(
                  color: Colors.black.withValues(alpha: 0.2),
                  blurRadius: 20,
                  offset: const Offset(0, 8),
                ),
              ],
            ),
            child: child,
          ),
        ),
      ),
    );
  }
}

// ===================== TAPPABLE MENU CARD =====================
class _MenuCard extends StatefulWidget {
  final String title;
  final String subtitle;
  final String formula;
  final IconData icon;
  final List<Color> gradient;
  final VoidCallback onTap;

  const _MenuCard({
    required this.title,
    required this.subtitle,
    required this.formula,
    required this.icon,
    required this.gradient,
    required this.onTap,
  });

  @override
  State<_MenuCard> createState() => _MenuCardState();
}

class _MenuCardState extends State<_MenuCard>
    with SingleTickerProviderStateMixin {
  late AnimationController _ctrl;
  late Animation<double> _scale;

  @override
  void initState() {
    super.initState();
    _ctrl = AnimationController(
      vsync: this,
      duration: const Duration(milliseconds: 120),
      lowerBound: 0.95,
      upperBound: 1.0,
    )..value = 1.0;
    _scale = _ctrl;
  }

  @override
  void dispose() {
    _ctrl.dispose();
    super.dispose();
  }

  @override
  Widget build(BuildContext context) {
    return GestureDetector(
      onTapDown: (_) => _ctrl.reverse(),
      onTapUp: (_) {
        _ctrl.forward();
        widget.onTap();
      },
      onTapCancel: () => _ctrl.forward(),
      child: ScaleTransition(
        scale: _scale,
        child: ClipRRect(
          borderRadius: BorderRadius.circular(28),
          child: BackdropFilter(
            filter: ImageFilter.blur(sigmaX: 20, sigmaY: 20),
            child: Container(
              padding: const EdgeInsets.all(20),
              decoration: BoxDecoration(
                color: Colors.white.withValues(alpha: 0.07),
                borderRadius: BorderRadius.circular(28),
                border: Border.all(
                  color: widget.gradient.first.withValues(alpha: 0.4),
                  width: 1.5,
                ),
                boxShadow: [
                  BoxShadow(
                    color: widget.gradient.first.withValues(alpha: 0.12),
                    blurRadius: 24,
                    offset: const Offset(0, 8),
                  ),
                ],
              ),
              child: Row(
                children: [
                  // Ikon
                  Container(
                    width: 68,
                    height: 68,
                    decoration: BoxDecoration(
                      gradient: LinearGradient(
                        colors: widget.gradient,
                        begin: Alignment.topLeft,
                        end: Alignment.bottomRight,
                      ),
                      borderRadius: BorderRadius.circular(22),
                      boxShadow: [
                        BoxShadow(
                          color: widget.gradient.last.withValues(alpha: 0.45),
                          blurRadius: 16,
                          offset: const Offset(0, 6),
                        ),
                      ],
                    ),
                    child: Icon(widget.icon, size: 34, color: Colors.white),
                  ),
                  const SizedBox(width: 18),
                  // Text
                  Expanded(
                    child: Column(
                      crossAxisAlignment: CrossAxisAlignment.start,
                      children: [
                        Text(
                          widget.title,
                          style: const TextStyle(
                            fontSize: 20,
                            fontWeight: FontWeight.w800,
                            color: Colors.white,
                            letterSpacing: 0.5,
                          ),
                        ),
                        const SizedBox(height: 4),
                        Text(
                          widget.subtitle,
                          style: TextStyle(
                            fontSize: 13,
                            color: Colors.white.withValues(alpha: 0.55),
                          ),
                        ),
                        const SizedBox(height: 6),
                        Container(
                          padding: const EdgeInsets.symmetric(
                            horizontal: 10,
                            vertical: 4,
                          ),
                          decoration: BoxDecoration(
                            color: widget.gradient.first.withValues(alpha: 0.18),
                            borderRadius: BorderRadius.circular(10),
                          ),
                          child: Text(
                            widget.formula,
                            style: TextStyle(
                              fontSize: 12,
                              color: widget.gradient.first.withValues(alpha: 0.9),
                              fontWeight: FontWeight.w600,
                              letterSpacing: 0.3,
                            ),
                          ),
                        ),
                      ],
                    ),
                  ),
                  const SizedBox(width: 8),
                  Icon(
                    Icons.arrow_forward_ios_rounded,
                    color: Colors.white.withValues(alpha: 0.4),
                    size: 18,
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

// ===================== HOME PAGE =====================
class HomePage extends StatelessWidget {
  const HomePage({super.key});

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      extendBodyBehindAppBar: true,
      body: AnimatedBackground(
        child: CustomScrollView(
          physics: const BouncingScrollPhysics(),
          slivers: [
            // ---- Hero Header ----
            SliverToBoxAdapter(
              child: Padding(
                padding: const EdgeInsets.fromLTRB(24, 20, 24, 0),
                child: Column(
                  crossAxisAlignment: CrossAxisAlignment.start,
                  children: [
                    // Badge
                    Container(
                      padding: const EdgeInsets.symmetric(
                        horizontal: 14,
                        vertical: 6,
                      ),
                      decoration: BoxDecoration(
                        gradient: const LinearGradient(
                          colors: [Color(0xFF7C3AED), Color(0xFF06B6D4)],
                        ),
                        borderRadius: BorderRadius.circular(30),
                      ),
                      child: const Text(
                        '✦  KALKULATOR 3D',
                        style: TextStyle(
                          color: Colors.white,
                          fontSize: 11,
                          fontWeight: FontWeight.w700,
                          letterSpacing: 2,
                        ),
                      ),
                    ),
                    const SizedBox(height: 16),
                    ShaderMask(
                      shaderCallback: (bounds) => const LinearGradient(
                        colors: [Color(0xFFE2D9F3), Colors.white],
                        begin: Alignment.topLeft,
                        end: Alignment.bottomRight,
                      ).createShader(bounds),
                      child: const Text(
                        'Hitung Volume\nBangun Ruang',
                        style: TextStyle(
                          fontSize: 34,
                          fontWeight: FontWeight.w900,
                          color: Colors.white,
                          height: 1.2,
                          letterSpacing: 0.5,
                        ),
                      ),
                    ),
                    const SizedBox(height: 10),
                    Text(
                      'Pilih bangun di bawah untuk mulai menghitung.',
                      style: TextStyle(
                        fontSize: 15,
                        color: Colors.white.withValues(alpha: 0.5),
                        height: 1.5,
                      ),
                    ),
                    const SizedBox(height: 32),
                  ],
                ),
              ),
            ),

            // ---- Menu Cards ----
            SliverPadding(
              padding: const EdgeInsets.symmetric(horizontal: 24),
              sliver: SliverList(
                delegate: SliverChildListDelegate([
                  _MenuCard(
                    title: 'Kubus',
                    subtitle: 'Bangun ruang dengan 6 sisi persegi',
                    formula: 'V = s³',
                    icon: Icons.view_in_ar_rounded,
                    gradient: const [Color(0xFF7C3AED), Color(0xFFA855F7)],
                    onTap: () =>
                        Navigator.push(context, _slideRoute(const KubusPage())),
                  ),
                  const SizedBox(height: 16),
                  _MenuCard(
                    title: 'Tabung',
                    subtitle: 'Bangun ruang berbentuk silinder',
                    formula: 'V = π × r² × t',
                    icon: Icons.storage_rounded,
                    gradient: const [Color(0xFF0891B2), Color(0xFF06B6D4)],
                    onTap: () => Navigator.push(
                      context,
                      _slideRoute(const TabungPage()),
                    ),
                  ),
                  const SizedBox(height: 16),
                  _MenuCard(
                    title: 'Kerucut',
                    subtitle: 'Bangun ruang dengan alas lingkaran',
                    formula: 'V = ⅓ × π × r² × t',
                    icon: Icons.change_history_rounded,
                    gradient: const [Color(0xFFBE185D), Color(0xFFEC4899)],
                    onTap: () => Navigator.push(
                      context,
                      _slideRoute(const KerucutPage()),
                    ),
                  ),
                  const SizedBox(height: 40),
                ]),
              ),
            ),

            // ---- Footer ----
            SliverToBoxAdapter(
              child: Center(
                child: Container(
                  margin: const EdgeInsets.only(bottom: 32),
                  padding: const EdgeInsets.symmetric(
                    horizontal: 20,
                    vertical: 10,
                  ),
                  decoration: BoxDecoration(
                    color: Colors.white.withValues(alpha: 0.07),
                    borderRadius: BorderRadius.circular(30),
                    border: Border.all(color: Colors.white.withValues(alpha: 0.13)),
                  ),
                  child: Row(
                    mainAxisSize: MainAxisSize.min,
                    children: [
                      Container(
                        width: 8,
                        height: 8,
                        decoration: const BoxDecoration(
                          shape: BoxShape.circle,
                          color: Color(0xFFA855F7),
                        ),
                      ),
                      const SizedBox(width: 10),
                      Text(
                        'L200230195  ·  Teknik Informatika',
                        style: TextStyle(
                          color: Colors.white.withValues(alpha: 0.6),
                          fontSize: 12,
                          fontWeight: FontWeight.w600,
                          letterSpacing: 0.8,
                        ),
                      ),
                    ],
                  ),
                ),
              ),
            ),
          ],
        ),
      ),
    );
  }
}

PageRoute _slideRoute(Widget page) {
  return PageRouteBuilder(
    pageBuilder: (_, __, ___) => page,
    transitionsBuilder: (_, anim, __, child) {
      final curved = CurvedAnimation(parent: anim, curve: Curves.easeOutCubic);
      return SlideTransition(
        position: Tween<Offset>(
          begin: const Offset(1.0, 0.0),
          end: Offset.zero,
        ).animate(curved),
        child: FadeTransition(opacity: anim, child: child),
      );
    },
    transitionDuration: const Duration(milliseconds: 400),
  );
}

// ===================== GLASS TEXT FIELD =====================
class GlassTextField extends StatelessWidget {
  final TextEditingController controller;
  final String label;
  final IconData icon;
  final Color accentColor;

  const GlassTextField({
    super.key,
    required this.controller,
    required this.label,
    required this.icon,
    required this.accentColor,
  });

  @override
  Widget build(BuildContext context) {
    return Container(
      decoration: BoxDecoration(
        color: Colors.white.withValues(alpha: 0.06),
        borderRadius: BorderRadius.circular(20),
        border: Border.all(color: accentColor.withValues(alpha: 0.25), width: 1.5),
      ),
      child: TextField(
        controller: controller,
        keyboardType: const TextInputType.numberWithOptions(decimal: true),
        style: const TextStyle(
          color: Colors.white,
          fontSize: 18,
          fontWeight: FontWeight.w600,
        ),
        decoration: InputDecoration(
          labelText: label,
          labelStyle: TextStyle(color: Colors.white.withValues(alpha: 0.5)),
          prefixIcon: Icon(icon, color: accentColor),
          border: InputBorder.none,
          contentPadding: const EdgeInsets.symmetric(
            horizontal: 20,
            vertical: 20,
          ),
        ),
      ),
    );
  }
}

// ===================== GRADIENT BUTTON =====================
class GradientButton extends StatefulWidget {
  final VoidCallback onPressed;
  final String label;
  final List<Color> gradient;

  const GradientButton({
    super.key,
    required this.onPressed,
    required this.label,
    required this.gradient,
  });

  @override
  State<GradientButton> createState() => _GradientButtonState();
}

class _GradientButtonState extends State<GradientButton>
    with SingleTickerProviderStateMixin {
  late AnimationController _ctrl;
  late Animation<double> _scale;

  @override
  void initState() {
    super.initState();
    _ctrl = AnimationController(
      vsync: this,
      duration: const Duration(milliseconds: 100),
      lowerBound: 0.96,
      upperBound: 1.0,
    )..value = 1.0;
    _scale = _ctrl;
  }

  @override
  void dispose() {
    _ctrl.dispose();
    super.dispose();
  }

  @override
  Widget build(BuildContext context) {
    return GestureDetector(
      onTapDown: (_) => _ctrl.reverse(),
      onTapUp: (_) {
        _ctrl.forward();
        widget.onPressed();
      },
      onTapCancel: () => _ctrl.forward(),
      child: ScaleTransition(
        scale: _scale,
        child: Container(
          height: 58,
          width: double.infinity,
          decoration: BoxDecoration(
            gradient: LinearGradient(
              colors: widget.gradient,
              begin: Alignment.centerLeft,
              end: Alignment.centerRight,
            ),
            borderRadius: BorderRadius.circular(20),
            boxShadow: [
              BoxShadow(
                color: widget.gradient.last.withValues(alpha: 0.5),
                blurRadius: 20,
                offset: const Offset(0, 8),
              ),
            ],
          ),
          child: Center(
            child: Text(
              widget.label,
              style: const TextStyle(
                color: Colors.white,
                fontWeight: FontWeight.w800,
                fontSize: 16,
                letterSpacing: 1.8,
              ),
            ),
          ),
        ),
      ),
    );
  }
}

// ===================== RESULT BOX =====================
class AnimatedResultBox extends StatelessWidget {
  final String hasil;
  final List<Color> gradient;
  final String unitLabel;

  const AnimatedResultBox({
    super.key,
    required this.hasil,
    required this.gradient,
    this.unitLabel = 'Volume',
  });

  @override
  Widget build(BuildContext context) {
    return AnimatedSwitcher(
      duration: const Duration(milliseconds: 450),
      transitionBuilder: (child, anim) {
        return SlideTransition(
          position: Tween<Offset>(
            begin: const Offset(0, 0.3),
            end: Offset.zero,
          ).animate(CurvedAnimation(parent: anim, curve: Curves.easeOutCubic)),
          child: FadeTransition(opacity: anim, child: child),
        );
      },
      child: hasil.isEmpty
          ? const SizedBox.shrink()
          : Container(
              key: ValueKey<String>(hasil),
              width: double.infinity,
              padding: const EdgeInsets.all(28),
              decoration: BoxDecoration(
                gradient: LinearGradient(
                  colors: gradient,
                  begin: Alignment.topLeft,
                  end: Alignment.bottomRight,
                ),
                borderRadius: BorderRadius.circular(28),
                boxShadow: [
                  BoxShadow(
                    color: gradient.last.withValues(alpha: 0.45),
                    blurRadius: 30,
                    offset: const Offset(0, 12),
                  ),
                ],
              ),
              child: Column(
                children: [
                  Row(
                    mainAxisAlignment: MainAxisAlignment.center,
                    children: [
                      const Icon(
                        Icons.check_circle_rounded,
                        color: Colors.white70,
                        size: 16,
                      ),
                      const SizedBox(width: 6),
                      Text(
                        'HASIL $unitLabel'.toUpperCase(),
                        style: const TextStyle(
                          color: Colors.white70,
                          fontSize: 12,
                          fontWeight: FontWeight.w700,
                          letterSpacing: 2.5,
                        ),
                      ),
                    ],
                  ),
                  const SizedBox(height: 12),
                  Text(
                    hasil,
                    style: const TextStyle(
                      color: Colors.white,
                      fontSize: 40,
                      fontWeight: FontWeight.w900,
                      letterSpacing: 1.0,
                    ),
                    textAlign: TextAlign.center,
                  ),
                ],
              ),
            ),
    );
  }
}

// ===================== FORMULA DISPLAY =====================
class FormulaCard extends StatelessWidget {
  final String formula;
  final List<Color> gradient;

  const FormulaCard({super.key, required this.formula, required this.gradient});

  @override
  Widget build(BuildContext context) {
    return Container(
      width: double.infinity,
      padding: const EdgeInsets.symmetric(horizontal: 20, vertical: 14),
      decoration: BoxDecoration(
        color: gradient.first.withValues(alpha: 0.12),
        borderRadius: BorderRadius.circular(18),
        border: Border.all(color: gradient.first.withValues(alpha: 0.3), width: 1.5),
      ),
      child: Row(
        children: [
          Icon(Icons.functions_rounded, color: gradient.first, size: 22),
          const SizedBox(width: 12),
          Expanded(
            child: Text(
              formula,
              style: TextStyle(
                color: gradient.first.withValues(alpha: 0.9),
                fontSize: 15,
                fontWeight: FontWeight.w700,
                letterSpacing: 0.8,
              ),
            ),
          ),
        ],
      ),
    );
  }
}

// ===================== KUBUS PAGE =====================
class KubusPage extends StatefulWidget {
  const KubusPage({super.key});

  @override
  State<KubusPage> createState() => _KubusPageState();
}

class _KubusPageState extends State<KubusPage> {
  final TextEditingController _sisiController = TextEditingController();
  String _hasil = '';

  static const _gradient = [Color(0xFF7C3AED), Color(0xFFA855F7)];
  static const _accent = Color(0xFFA855F7);

  void _hitungVolume() {
    final sisi = double.tryParse(_sisiController.text);
    if (sisi != null && sisi > 0) {
      setState(() => _hasil = '${pow(sisi, 3).toStringAsFixed(2)} cm³');
    } else {
      setState(() => _hasil = 'Input tidak valid');
    }
  }

  @override
  void dispose() {
    _sisiController.dispose();
    super.dispose();
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      extendBodyBehindAppBar: true,
      appBar: AppBar(title: const Text('Volume Kubus')),
      body: AnimatedBackground(
        child: SingleChildScrollView(
          physics: const BouncingScrollPhysics(),
          padding: const EdgeInsets.fromLTRB(24, 24, 24, 40),
          child: Column(
            crossAxisAlignment: CrossAxisAlignment.start,
            children: [
              const SizedBox(height: 16),
              _pageHeader('Kubus', Icons.view_in_ar_rounded, _gradient),
              const SizedBox(height: 24),
              FormulaCard(formula: 'V  =  s³', gradient: _gradient),
              const SizedBox(height: 20),
              GlassCard(
                borderColor: _accent,
                child: Column(
                  children: [
                    GlassTextField(
                      controller: _sisiController,
                      label: 'Panjang Sisi / s (cm)',
                      icon: Icons.straighten_rounded,
                      accentColor: _accent,
                    ),
                    const SizedBox(height: 24),
                    GradientButton(
                      onPressed: _hitungVolume,
                      label: 'HITUNG',
                      gradient: _gradient,
                    ),
                  ],
                ),
              ),
              const SizedBox(height: 28),
              AnimatedResultBox(
                hasil: _hasil,
                gradient: _gradient,
                unitLabel: 'Kubus',
              ),
            ],
          ),
        ),
      ),
    );
  }
}

// ===================== TABUNG PAGE =====================
class TabungPage extends StatefulWidget {
  const TabungPage({super.key});

  @override
  State<TabungPage> createState() => _TabungPageState();
}

class _TabungPageState extends State<TabungPage> {
  final TextEditingController _jariController = TextEditingController();
  final TextEditingController _tinggiController = TextEditingController();
  String _hasil = '';

  static const _gradient = [Color(0xFF0891B2), Color(0xFF06B6D4)];
  static const _accent = Color(0xFF06B6D4);

  void _hitungVolume() {
    final r = double.tryParse(_jariController.text);
    final t = double.tryParse(_tinggiController.text);
    if (r != null && t != null && r > 0 && t > 0) {
      setState(() => _hasil = '${(pi * pow(r, 2) * t).toStringAsFixed(2)} cm³');
    } else {
      setState(() => _hasil = 'Input tidak valid');
    }
  }

  @override
  void dispose() {
    _jariController.dispose();
    _tinggiController.dispose();
    super.dispose();
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      extendBodyBehindAppBar: true,
      appBar: AppBar(title: const Text('Volume Tabung')),
      body: AnimatedBackground(
        child: SingleChildScrollView(
          physics: const BouncingScrollPhysics(),
          padding: const EdgeInsets.fromLTRB(24, 24, 24, 40),
          child: Column(
            crossAxisAlignment: CrossAxisAlignment.start,
            children: [
              const SizedBox(height: 16),
              _pageHeader('Tabung', Icons.storage_rounded, _gradient),
              const SizedBox(height: 24),
              FormulaCard(formula: 'V  =  π  ×  r²  ×  t', gradient: _gradient),
              const SizedBox(height: 20),
              GlassCard(
                borderColor: _accent,
                child: Column(
                  children: [
                    GlassTextField(
                      controller: _jariController,
                      label: 'Jari-jari / r (cm)',
                      icon: Icons.radio_button_unchecked_rounded,
                      accentColor: _accent,
                    ),
                    const SizedBox(height: 16),
                    GlassTextField(
                      controller: _tinggiController,
                      label: 'Tinggi / t (cm)',
                      icon: Icons.height_rounded,
                      accentColor: _accent,
                    ),
                    const SizedBox(height: 24),
                    GradientButton(
                      onPressed: _hitungVolume,
                      label: 'HITUNG',
                      gradient: _gradient,
                    ),
                  ],
                ),
              ),
              const SizedBox(height: 28),
              AnimatedResultBox(
                hasil: _hasil,
                gradient: _gradient,
                unitLabel: 'Tabung',
              ),
            ],
          ),
        ),
      ),
    );
  }
}

// ===================== KERUCUT PAGE =====================
class KerucutPage extends StatefulWidget {
  const KerucutPage({super.key});

  @override
  State<KerucutPage> createState() => _KerucutPageState();
}

class _KerucutPageState extends State<KerucutPage> {
  final TextEditingController _jariController = TextEditingController();
  final TextEditingController _tinggiController = TextEditingController();
  String _hasil = '';

  static const _gradient = [Color(0xFFBE185D), Color(0xFFEC4899)];
  static const _accent = Color(0xFFEC4899);

  void _hitungVolume() {
    final r = double.tryParse(_jariController.text);
    final t = double.tryParse(_tinggiController.text);
    if (r != null && t != null && r > 0 && t > 0) {
      setState(
        () =>
            _hasil = '${((1 / 3) * pi * pow(r, 2) * t).toStringAsFixed(2)} cm³',
      );
    } else {
      setState(() => _hasil = 'Input tidak valid');
    }
  }

  @override
  void dispose() {
    _jariController.dispose();
    _tinggiController.dispose();
    super.dispose();
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      extendBodyBehindAppBar: true,
      appBar: AppBar(title: const Text('Volume Kerucut')),
      body: AnimatedBackground(
        child: SingleChildScrollView(
          physics: const BouncingScrollPhysics(),
          padding: const EdgeInsets.fromLTRB(24, 24, 24, 40),
          child: Column(
            crossAxisAlignment: CrossAxisAlignment.start,
            children: [
              const SizedBox(height: 16),
              _pageHeader('Kerucut', Icons.change_history_rounded, _gradient),
              const SizedBox(height: 24),
              FormulaCard(
                formula: 'V  =  ⅓  ×  π  ×  r²  ×  t',
                gradient: _gradient,
              ),
              const SizedBox(height: 20),
              GlassCard(
                borderColor: _accent,
                child: Column(
                  children: [
                    GlassTextField(
                      controller: _jariController,
                      label: 'Jari-jari / r (cm)',
                      icon: Icons.radio_button_unchecked_rounded,
                      accentColor: _accent,
                    ),
                    const SizedBox(height: 16),
                    GlassTextField(
                      controller: _tinggiController,
                      label: 'Tinggi / t (cm)',
                      icon: Icons.height_rounded,
                      accentColor: _accent,
                    ),
                    const SizedBox(height: 24),
                    GradientButton(
                      onPressed: _hitungVolume,
                      label: 'HITUNG',
                      gradient: _gradient,
                    ),
                  ],
                ),
              ),
              const SizedBox(height: 28),
              AnimatedResultBox(
                hasil: _hasil,
                gradient: _gradient,
                unitLabel: 'Kerucut',
              ),
            ],
          ),
        ),
      ),
    );
  }
}

// ===================== SHARED PAGE HEADER =====================
Widget _pageHeader(String title, IconData icon, List<Color> gradient) {
  return Row(
    children: [
      Container(
        width: 56,
        height: 56,
        decoration: BoxDecoration(
          gradient: LinearGradient(
            colors: gradient,
            begin: Alignment.topLeft,
            end: Alignment.bottomRight,
          ),
          borderRadius: BorderRadius.circular(18),
          boxShadow: [
            BoxShadow(
              color: gradient.last.withValues(alpha: 0.5),
              blurRadius: 16,
              offset: const Offset(0, 6),
            ),
          ],
        ),
        child: Icon(icon, color: Colors.white, size: 28),
      ),
      const SizedBox(width: 16),
      Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          Text(
            title,
            style: const TextStyle(
              fontSize: 26,
              fontWeight: FontWeight.w900,
              color: Colors.white,
              letterSpacing: 0.5,
            ),
          ),
          Text(
            'Kalkulator Volume',
            style: TextStyle(
              fontSize: 13,
              color: Colors.white.withValues(alpha: 0.45),
            ),
          ),
        ],
      ),
    ],
  );
}
