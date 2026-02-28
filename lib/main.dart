import 'package:flutter/material.dart';
import 'dart:math';

void main() {
  runApp(const VolumeCalculatorApp());
}

class AppColors {
  // Base
  static const bg = Color(0xFF0F1117);
  static const surface = Color(0xFF1A1D27);
  static const surfaceHigh = Color(0xFF22263A);
  static const border = Color(0xFF2A2D3E);

  // Text
  static const textPrimary = Colors.white;
  static const textSecondary = Color(0xFF8B90A8);
  static const textMuted = Color(0xFF4B5063);

  // Per-shape accent (flat solid colors)
  static const kubus = Color(0xFF6366F1); // Indigo
  static const tabung = Color(0xFF10B981); // Emerald
  static const kerucut = Color(0xFFF59E0B); // Amber
}

class VolumeCalculatorApp extends StatelessWidget {
  const VolumeCalculatorApp({super.key});

  @override
  Widget build(BuildContext context) {
    return MaterialApp(
      title: 'Kalkulator Volume 3D',
      debugShowCheckedModeBanner: false,
      theme: ThemeData.dark().copyWith(
        scaffoldBackgroundColor: AppColors.bg,
        appBarTheme: const AppBarTheme(
          backgroundColor: AppColors.bg,
          elevation: 0,
          centerTitle: true,
          titleTextStyle: TextStyle(
            color: AppColors.textPrimary,
            fontSize: 18,
            fontWeight: FontWeight.w700,
            letterSpacing: 0.5,
          ),
          iconTheme: IconThemeData(color: AppColors.textPrimary),
        ),
      ),
      home: const HomePage(),
    );
  }
}

class HomePage extends StatelessWidget {
  const HomePage({super.key});

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: AppColors.bg,
      body: SafeArea(
        child: ListView(
          padding: const EdgeInsets.symmetric(horizontal: 24, vertical: 28),
          physics: const BouncingScrollPhysics(),
          children: [
            // ---- Header ----
            Row(
              children: [
                Container(
                  padding: const EdgeInsets.symmetric(
                    horizontal: 12,
                    vertical: 6,
                  ),
                  decoration: BoxDecoration(
                    color: AppColors.kubus.withValues(alpha: 0.15),
                    borderRadius: BorderRadius.circular(8),
                  ),
                  child: const Text(
                    'KALKULATOR 3D',
                    style: TextStyle(
                      color: AppColors.kubus,
                      fontSize: 11,
                      fontWeight: FontWeight.w700,
                      letterSpacing: 2,
                    ),
                  ),
                ),
              ],
            ),
            const SizedBox(height: 20),
            const Text(
              'Hitung Volume\nBangun Ruang',
              style: TextStyle(
                fontSize: 32,
                fontWeight: FontWeight.w900,
                color: AppColors.textPrimary,
                height: 1.15,
                letterSpacing: -0.5,
              ),
            ),
            const SizedBox(height: 8),
            const Text(
              'Pilih bangun ruang untuk mulai menghitung.',
              style: TextStyle(fontSize: 14, color: AppColors.textSecondary),
            ),
            const SizedBox(height: 36),

            // ---- Divider label ----
            const _SectionLabel(label: 'Pilih Bangun'),
            const SizedBox(height: 14),

            // ---- Menu Cards ----
            _ShapeCard(
              title: 'Kubus',
              subtitle: 'Enam sisi persegi sama panjang',
              formula: 'V = s³',
              icon: Icons.view_in_ar_rounded,
              accent: AppColors.kubus,
              onTap: () => Navigator.push(context, _route(const KubusPage())),
            ),
            const SizedBox(height: 12),
            _ShapeCard(
              title: 'Tabung',
              subtitle: 'Alas dan tutup berbentuk lingkaran',
              formula: 'V = π × r² × t',
              icon: Icons.storage_rounded,
              accent: AppColors.tabung,
              onTap: () => Navigator.push(context, _route(const TabungPage())),
            ),
            const SizedBox(height: 12),
            _ShapeCard(
              title: 'Kerucut',
              subtitle: 'Alas lingkaran dengan puncak lancip',
              formula: 'V = ⅓ × π × r² × t',
              icon: Icons.change_history_rounded,
              accent: AppColors.kerucut,
              onTap: () => Navigator.push(context, _route(const KerucutPage())),
            ),

            const SizedBox(height: 48),

            // ---- Footer ----
            const Divider(color: AppColors.border, thickness: 1),
            const SizedBox(height: 16),
            Row(
              mainAxisAlignment: MainAxisAlignment.center,
              children: [
                Container(
                  width: 6,
                  height: 6,
                  decoration: const BoxDecoration(
                    color: AppColors.kubus,
                    shape: BoxShape.circle,
                  ),
                ),
                const SizedBox(width: 10),
                const Text(
                  'L200230195  ·  Teknik Informatika',
                  style: TextStyle(
                    color: AppColors.textMuted,
                    fontSize: 12,
                    fontWeight: FontWeight.w600,
                    letterSpacing: 0.8,
                  ),
                ),
              ],
            ),
          ],
        ),
      ),
    );
  }
}

class _SectionLabel extends StatelessWidget {
  final String label;
  const _SectionLabel({required this.label});

  @override
  Widget build(BuildContext context) {
    return Text(
      label.toUpperCase(),
      style: const TextStyle(
        fontSize: 11,
        fontWeight: FontWeight.w700,
        color: AppColors.textMuted,
        letterSpacing: 2,
      ),
    );
  }
}

class _ShapeCard extends StatefulWidget {
  final String title;
  final String subtitle;
  final String formula;
  final IconData icon;
  final Color accent;
  final VoidCallback onTap;

  const _ShapeCard({
    required this.title,
    required this.subtitle,
    required this.formula,
    required this.icon,
    required this.accent,
    required this.onTap,
  });

  @override
  State<_ShapeCard> createState() => _ShapeCardState();
}

class _ShapeCardState extends State<_ShapeCard>
    with SingleTickerProviderStateMixin {
  late AnimationController _ctrl;

  @override
  void initState() {
    super.initState();
    _ctrl = AnimationController(
      vsync: this,
      duration: const Duration(milliseconds: 100),
      lowerBound: 0.97,
      upperBound: 1.0,
    )..value = 1.0;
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
        scale: _ctrl,
        child: Container(
          padding: const EdgeInsets.all(18),
          decoration: BoxDecoration(
            color: AppColors.surface,
            borderRadius: BorderRadius.circular(20),
            border: Border.all(color: AppColors.border, width: 1),
          ),
          child: Row(
            children: [
              // Icon box
              Container(
                width: 52,
                height: 52,
                decoration: BoxDecoration(
                  color: widget.accent.withValues(alpha: 0.12),
                  borderRadius: BorderRadius.circular(14),
                ),
                child: Icon(widget.icon, color: widget.accent, size: 26),
              ),
              const SizedBox(width: 16),
              // Texts
              Expanded(
                child: Column(
                  crossAxisAlignment: CrossAxisAlignment.start,
                  children: [
                    Text(
                      widget.title,
                      style: const TextStyle(
                        fontSize: 17,
                        fontWeight: FontWeight.w700,
                        color: AppColors.textPrimary,
                      ),
                    ),
                    const SizedBox(height: 3),
                    Text(
                      widget.subtitle,
                      style: const TextStyle(
                        fontSize: 12,
                        color: AppColors.textSecondary,
                      ),
                    ),
                    const SizedBox(height: 8),
                    Container(
                      padding: const EdgeInsets.symmetric(
                        horizontal: 8,
                        vertical: 3,
                      ),
                      decoration: BoxDecoration(
                        color: widget.accent.withValues(alpha: 0.1),
                        borderRadius: BorderRadius.circular(6),
                      ),
                      child: Text(
                        widget.formula,
                        style: TextStyle(
                          fontSize: 11,
                          color: widget.accent,
                          fontWeight: FontWeight.w700,
                          letterSpacing: 0.3,
                        ),
                      ),
                    ),
                  ],
                ),
              ),
              const SizedBox(width: 8),
              Icon(
                Icons.chevron_right_rounded,
                color: AppColors.textMuted,
                size: 22,
              ),
            ],
          ),
        ),
      ),
    );
  }
}

PageRoute _route(Widget page) {
  return PageRouteBuilder(
    pageBuilder: (_, __, ___) => page,
    transitionsBuilder: (_, anim, __, child) {
      final curved = CurvedAnimation(parent: anim, curve: Curves.easeOutCubic);
      return SlideTransition(
        position: Tween<Offset>(
          begin: const Offset(1, 0),
          end: Offset.zero,
        ).animate(curved),
        child: child,
      );
    },
    transitionDuration: const Duration(milliseconds: 380),
  );
}

class _FlatTextField extends StatelessWidget {
  final TextEditingController controller;
  final String label;
  final IconData icon;
  final Color accent;

  const _FlatTextField({
    required this.controller,
    required this.label,
    required this.icon,
    required this.accent,
  });

  @override
  Widget build(BuildContext context) {
    return Container(
      decoration: BoxDecoration(
        color: AppColors.surfaceHigh,
        borderRadius: BorderRadius.circular(14),
        border: Border.all(color: AppColors.border, width: 1),
      ),
      child: TextField(
        controller: controller,
        keyboardType: const TextInputType.numberWithOptions(decimal: true),
        style: const TextStyle(
          color: AppColors.textPrimary,
          fontSize: 17,
          fontWeight: FontWeight.w600,
        ),
        decoration: InputDecoration(
          labelText: label,
          labelStyle: const TextStyle(
            color: AppColors.textSecondary,
            fontSize: 14,
          ),
          prefixIcon: Icon(icon, color: accent, size: 22),
          border: InputBorder.none,
          contentPadding: const EdgeInsets.symmetric(
            horizontal: 16,
            vertical: 18,
          ),
        ),
      ),
    );
  }
}

class _FlatButton extends StatefulWidget {
  final VoidCallback onPressed;
  final String label;
  final Color color;

  const _FlatButton({
    required this.onPressed,
    required this.label,
    required this.color,
  });

  @override
  State<_FlatButton> createState() => _FlatButtonState();
}

class _FlatButtonState extends State<_FlatButton>
    with SingleTickerProviderStateMixin {
  late AnimationController _ctrl;

  @override
  void initState() {
    super.initState();
    _ctrl = AnimationController(
      vsync: this,
      duration: const Duration(milliseconds: 90),
      lowerBound: 0.97,
      upperBound: 1.0,
    )..value = 1.0;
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
        scale: _ctrl,
        child: Container(
          height: 54,
          width: double.infinity,
          decoration: BoxDecoration(
            color: widget.color,
            borderRadius: BorderRadius.circular(14),
          ),
          child: Center(
            child: Text(
              widget.label,
              style: const TextStyle(
                color: Colors.white,
                fontWeight: FontWeight.w800,
                fontSize: 15,
                letterSpacing: 1.5,
              ),
            ),
          ),
        ),
      ),
    );
  }
}

class _ResultBox extends StatelessWidget {
  final String hasil;
  final Color accent;
  final String label;

  const _ResultBox({
    required this.hasil,
    required this.accent,
    required this.label,
  });

  @override
  Widget build(BuildContext context) {
    return AnimatedSwitcher(
      duration: const Duration(milliseconds: 400),
      transitionBuilder: (child, anim) => SlideTransition(
        position: Tween<Offset>(
          begin: const Offset(0, 0.25),
          end: Offset.zero,
        ).animate(CurvedAnimation(parent: anim, curve: Curves.easeOutCubic)),
        child: FadeTransition(opacity: anim, child: child),
      ),
      child: hasil.isEmpty
          ? const SizedBox.shrink()
          : Container(
              key: ValueKey<String>(hasil),
              width: double.infinity,
              padding: const EdgeInsets.all(28),
              decoration: BoxDecoration(
                color: accent.withValues(alpha: 0.1),
                borderRadius: BorderRadius.circular(20),
                border: Border.all(
                  color: accent.withValues(alpha: 0.3),
                  width: 1.5,
                ),
              ),
              child: Column(
                children: [
                  Row(
                    mainAxisAlignment: MainAxisAlignment.center,
                    children: [
                      Icon(Icons.check_circle_rounded, color: accent, size: 15),
                      const SizedBox(width: 6),
                      Text(
                        'HASIL VOLUME $label'.toUpperCase(),
                        style: TextStyle(
                          color: accent,
                          fontSize: 11,
                          fontWeight: FontWeight.w700,
                          letterSpacing: 2,
                        ),
                      ),
                    ],
                  ),
                  const SizedBox(height: 14),
                  Text(
                    hasil,
                    style: const TextStyle(
                      color: AppColors.textPrimary,
                      fontSize: 38,
                      fontWeight: FontWeight.w900,
                      letterSpacing: -0.5,
                    ),
                    textAlign: TextAlign.center,
                  ),
                ],
              ),
            ),
    );
  }
}

class _PageHeader extends StatelessWidget {
  final String title;
  final IconData icon;
  final Color accent;

  const _PageHeader({
    required this.title,
    required this.icon,
    required this.accent,
  });

  @override
  Widget build(BuildContext context) {
    return Row(
      children: [
        Container(
          width: 48,
          height: 48,
          decoration: BoxDecoration(
            color: accent.withValues(alpha: 0.12),
            borderRadius: BorderRadius.circular(14),
          ),
          child: Icon(icon, color: accent, size: 24),
        ),
        const SizedBox(width: 14),
        Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            Text(
              title,
              style: const TextStyle(
                fontSize: 24,
                fontWeight: FontWeight.w900,
                color: AppColors.textPrimary,
                letterSpacing: -0.2,
              ),
            ),
            const Text(
              'Kalkulator Volume',
              style: TextStyle(fontSize: 12, color: AppColors.textSecondary),
            ),
          ],
        ),
      ],
    );
  }
}

class KubusPage extends StatefulWidget {
  const KubusPage({super.key});

  @override
  State<KubusPage> createState() => _KubusPageState();
}

class _KubusPageState extends State<KubusPage> {
  final _sisiCtrl = TextEditingController();
  String _hasil = '';

  void _hitung() {
    final s = double.tryParse(_sisiCtrl.text);
    if (s != null && s > 0) {
      setState(() => _hasil = '${pow(s, 3).toStringAsFixed(2)} cm³');
    } else {
      setState(() => _hasil = 'Input tidak valid');
    }
  }

  @override
  void dispose() {
    _sisiCtrl.dispose();
    super.dispose();
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: AppColors.bg,
      appBar: AppBar(title: const Text('Volume Kubus')),
      body: SafeArea(
        child: SingleChildScrollView(
          physics: const BouncingScrollPhysics(),
          padding: const EdgeInsets.all(24),
          child: Column(
            crossAxisAlignment: CrossAxisAlignment.start,
            children: [
              const _PageHeader(
                title: 'Kubus',
                icon: Icons.view_in_ar_rounded,
                accent: AppColors.kubus,
              ),
              const SizedBox(height: 28),
              _FormulaRow(formula: 'V  =  s³', accent: AppColors.kubus),
              const SizedBox(height: 20),
              _FlatTextField(
                controller: _sisiCtrl,
                label: 'Panjang Sisi / s (cm)',
                icon: Icons.straighten_rounded,
                accent: AppColors.kubus,
              ),
              const SizedBox(height: 16),
              _FlatButton(
                onPressed: _hitung,
                label: 'HITUNG',
                color: AppColors.kubus,
              ),
              const SizedBox(height: 24),
              _ResultBox(
                hasil: _hasil,
                accent: AppColors.kubus,
                label: 'Kubus',
              ),
            ],
          ),
        ),
      ),
    );
  }
}

class TabungPage extends StatefulWidget {
  const TabungPage({super.key});

  @override
  State<TabungPage> createState() => _TabungPageState();
}

class _TabungPageState extends State<TabungPage> {
  final _jariCtrl = TextEditingController();
  final _tinggiCtrl = TextEditingController();
  String _hasil = '';

  void _hitung() {
    final r = double.tryParse(_jariCtrl.text);
    final t = double.tryParse(_tinggiCtrl.text);
    if (r != null && t != null && r > 0 && t > 0) {
      setState(() => _hasil = '${(pi * pow(r, 2) * t).toStringAsFixed(2)} cm³');
    } else {
      setState(() => _hasil = 'Input tidak valid');
    }
  }

  @override
  void dispose() {
    _jariCtrl.dispose();
    _tinggiCtrl.dispose();
    super.dispose();
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: AppColors.bg,
      appBar: AppBar(title: const Text('Volume Tabung')),
      body: SafeArea(
        child: SingleChildScrollView(
          physics: const BouncingScrollPhysics(),
          padding: const EdgeInsets.all(24),
          child: Column(
            crossAxisAlignment: CrossAxisAlignment.start,
            children: [
              const _PageHeader(
                title: 'Tabung',
                icon: Icons.storage_rounded,
                accent: AppColors.tabung,
              ),
              const SizedBox(height: 28),
              _FormulaRow(
                formula: 'V  =  π  ×  r²  ×  t',
                accent: AppColors.tabung,
              ),
              const SizedBox(height: 20),
              _FlatTextField(
                controller: _jariCtrl,
                label: 'Jari-jari / r (cm)',
                icon: Icons.radio_button_unchecked_rounded,
                accent: AppColors.tabung,
              ),
              const SizedBox(height: 12),
              _FlatTextField(
                controller: _tinggiCtrl,
                label: 'Tinggi / t (cm)',
                icon: Icons.height_rounded,
                accent: AppColors.tabung,
              ),
              const SizedBox(height: 16),
              _FlatButton(
                onPressed: _hitung,
                label: 'HITUNG',
                color: AppColors.tabung,
              ),
              const SizedBox(height: 24),
              _ResultBox(
                hasil: _hasil,
                accent: AppColors.tabung,
                label: 'Tabung',
              ),
            ],
          ),
        ),
      ),
    );
  }
}

class KerucutPage extends StatefulWidget {
  const KerucutPage({super.key});

  @override
  State<KerucutPage> createState() => _KerucutPageState();
}

class _KerucutPageState extends State<KerucutPage> {
  final _jariCtrl = TextEditingController();
  final _tinggiCtrl = TextEditingController();
  String _hasil = '';

  void _hitung() {
    final r = double.tryParse(_jariCtrl.text);
    final t = double.tryParse(_tinggiCtrl.text);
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
    _jariCtrl.dispose();
    _tinggiCtrl.dispose();
    super.dispose();
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: AppColors.bg,
      appBar: AppBar(title: const Text('Volume Kerucut')),
      body: SafeArea(
        child: SingleChildScrollView(
          physics: const BouncingScrollPhysics(),
          padding: const EdgeInsets.all(24),
          child: Column(
            crossAxisAlignment: CrossAxisAlignment.start,
            children: [
              const _PageHeader(
                title: 'Kerucut',
                icon: Icons.change_history_rounded,
                accent: AppColors.kerucut,
              ),
              const SizedBox(height: 28),
              _FormulaRow(
                formula: 'V  =  ⅓  ×  π  ×  r²  ×  t',
                accent: AppColors.kerucut,
              ),
              const SizedBox(height: 20),
              _FlatTextField(
                controller: _jariCtrl,
                label: 'Jari-jari / r (cm)',
                icon: Icons.radio_button_unchecked_rounded,
                accent: AppColors.kerucut,
              ),
              const SizedBox(height: 12),
              _FlatTextField(
                controller: _tinggiCtrl,
                label: 'Tinggi / t (cm)',
                icon: Icons.height_rounded,
                accent: AppColors.kerucut,
              ),
              const SizedBox(height: 16),
              _FlatButton(
                onPressed: _hitung,
                label: 'HITUNG',
                color: AppColors.kerucut,
              ),
              const SizedBox(height: 24),
              _ResultBox(
                hasil: _hasil,
                accent: AppColors.kerucut,
                label: 'Kerucut',
              ),
            ],
          ),
        ),
      ),
    );
  }
}

class _FormulaRow extends StatelessWidget {
  final String formula;
  final Color accent;

  const _FormulaRow({required this.formula, required this.accent});

  @override
  Widget build(BuildContext context) {
    return Container(
      width: double.infinity,
      padding: const EdgeInsets.symmetric(horizontal: 16, vertical: 14),
      decoration: BoxDecoration(
        color: AppColors.surfaceHigh,
        borderRadius: BorderRadius.circular(12),
        border: Border.all(color: AppColors.border, width: 1),
      ),
      child: Row(
        children: [
          Icon(Icons.functions_rounded, color: accent, size: 18),
          const SizedBox(width: 12),
          Text(
            formula,
            style: TextStyle(
              color: accent,
              fontSize: 15,
              fontWeight: FontWeight.w700,
              letterSpacing: 0.8,
            ),
          ),
        ],
      ),
    );
  }
}
