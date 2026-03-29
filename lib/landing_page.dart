import 'package:flutter/material.dart';
import 'package:google_fonts/google_fonts.dart';
import 'package:flutter_animate/flutter_animate.dart';
import 'package:url_launcher/url_launcher.dart';

// ─── Colors ───────────────────────────────────────────────────────────────────
class AC {
  static const bg = Color(0xFF1A1A1A);
  static const bgCard = Color(0xFF242424);
  static const bgDark = Color(0xFF111111);
  static const orange = Color(0xFFFF6B2B);
  static const orangeLight = Color(0xFFFF8C4B);
  static const white = Color(0xFFFFFFFF);
  static const grey = Color(0xFF8A8A8A);
  static const greyLight = Color(0xFFB0B0B0);
  static const border = Color(0xFF2E2E2E);
  static const cardBorder = Color(0xFF333333);
}

// ─── Text Styles ──────────────────────────────────────────────────────────────
class AT {
  static TextStyle navLink = GoogleFonts.inter(fontSize: 13, color: AC.white);
  static TextStyle heroHi = GoogleFonts.inter(fontSize: 14, color: AC.white);
  static TextStyle heroName = GoogleFonts.inter(
      fontSize: 22, fontWeight: FontWeight.w700, color: AC.orange);
  static TextStyle heroTitle = GoogleFonts.inter(
      fontSize: 40, fontWeight: FontWeight.w800, color: AC.white, height: 1.1);
  static TextStyle heroPara =
      GoogleFonts.inter(fontSize: 12, color: AC.grey, height: 1.6);
  static TextStyle sectionT = GoogleFonts.inter(
      fontSize: 28, fontWeight: FontWeight.w700, color: AC.white);
  static TextStyle sectionS =
      GoogleFonts.inter(fontSize: 12, color: AC.grey, height: 1.6);
  static TextStyle cardTitle = GoogleFonts.inter(
      fontSize: 14, fontWeight: FontWeight.w600, color: AC.white);
  static TextStyle cardDesc =
      GoogleFonts.inter(fontSize: 11, color: AC.grey, height: 1.5);
  static TextStyle tag = GoogleFonts.inter(fontSize: 11, color: AC.white);
  static TextStyle tagActive = GoogleFonts.inter(
      fontSize: 11, color: AC.white, fontWeight: FontWeight.w600);
  static TextStyle techLabel = GoogleFonts.inter(
      fontSize: 12, color: AC.white, fontWeight: FontWeight.w900);
  static TextStyle label = GoogleFonts.inter(fontSize: 10, color: AC.orange);
  static TextStyle projTitle = GoogleFonts.inter(
      fontSize: 12, fontWeight: FontWeight.w600, color: AC.white);
}

// ─── Data ─────────────────────────────────────────────────────────────────────
const _navLinks = [
  'Home',
  'About Me',
  'Services',
  'Projects',
  'Testimonials',
  'Contact'
];

const _techStack = [
  ['Flutter', 'Dart'],
  ['Supabase', 'Firebase'],
  ['Figma', 'Material Design'],
  ['Python', 'C/C++', 'IOT'],
];

const _services = [
  (
    '📱',
    'Flutter Development',
    'Membuat aplikasi mobile yang stabil dengan integrasi database.'
  ),
  (
    '✨',
    'Interface Design',
    'Merancang tampilan aplikasi yang bersih dan mudah digunakan oleh pengguna.'
  ),
  (
    '📊',
    'System Digitalization',
    'Membantu pembuatan sistem manajemen data, seperti aplikasi kasir atau inventaris.'
  ),
  (
    '🤖',
    'Hardware Programming',
    'Pemrograman hardware sederhana untuk proyek IoT dan otomasi.'
  ),
];

const _filterTabs = [
  'All',
  'UI/UX',
  'Web Design',
  'App Design',
  'Graphic Design'
];

const _projects = [
  ('Web Design', 'AirCalling Landing Page Design'),
  ('Web Design', 'Business Landing Page Design'),
  ('Web Design', 'Ecom Web Page Design'),
];

const _testimonials = [
  (
    'Lorem ipsum dolor sit amet consectetur. In enim cursus odio accumsan id leo uma velit neque mattis id tellus arcu condimentum. Augue dictum dolor elementum convallis dignissim malesuada commodo ultrices.',
    'Name',
    'CEO'
  ),
];

// ─── Main ─────────────────────────────────────────────────────────────────────
void main() => runApp(const App());

class App extends StatelessWidget {
  const App({super.key});
  @override
  Widget build(BuildContext context) {
    return MaterialApp(
      title: 'Ahmad Tibrizi — Portfolio',
      debugShowCheckedModeBanner: false,
      theme: ThemeData(
        scaffoldBackgroundColor: AC.bg,
        colorScheme: const ColorScheme.dark(primary: AC.orange),
      ),
      home: const LandingPage(),
    );
  }
}

// ─── Landing Page ─────────────────────────────────────────────────────────────
class LandingPage extends StatefulWidget {
  const LandingPage({super.key});
  @override
  State<LandingPage> createState() => _LandingPageState();
}

class _LandingPageState extends State<LandingPage> {
  final _scroll = ScrollController();
  int _activeFilter = 0;
  int _activeDot = 1;
  final _emailCtrl = TextEditingController();

  @override
  void dispose() {
    _scroll.dispose();
    _emailCtrl.dispose();
    super.dispose();
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: AC.bg,
      body: SingleChildScrollView(
        controller: _scroll,
        child: Column(
          children: [
            _NavBar(),
            _HeroSection(),
            _AboutSection(),
            _ServicesSection(),
            _ProjectsSection(
              activeFilter: _activeFilter,
              onFilter: (i) => setState(() => _activeFilter = i),
            ),
            _TestimonialsSection(
              activeDot: _activeDot,
              onDot: (i) => setState(() => _activeDot = i),
            ),
            _ContactSection(ctrl: _emailCtrl),
            _Footer(),
          ],
        ),
      ),
    );
  }
}

// ─── NavBar ───────────────────────────────────────────────────────────────────
class _NavBar extends StatelessWidget {
  @override
  Widget build(BuildContext context) {
    return Container(
      color: AC.bg,
      padding: const EdgeInsets.symmetric(horizontal: 48, vertical: 16),
      child: Row(
        mainAxisAlignment: MainAxisAlignment.spaceBetween,
        children: [
          const SizedBox(),
          Row(
            children: _navLinks
                .map((l) => Padding(
                      padding: const EdgeInsets.only(left: 28),
                      child: Text(l, style: AT.navLink),
                    ))
                .toList(),
          ),
          _OrangeButton(label: 'Download CV', onTap: () {}),
        ],
      ),
    ).animate().fadeIn(duration: 400.ms);
  }
}

// ─── Hero ─────────────────────────────────────────────────────────────────────
class _HeroSection extends StatelessWidget {
  @override
  Widget build(BuildContext context) {
    return Container(
      color: AC.bgDark,
      padding: const EdgeInsets.symmetric(horizontal: 80, vertical: 64),
      child: Row(
        crossAxisAlignment: CrossAxisAlignment.center,
        children: [
          // Left
          Expanded(
            child: Column(
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                Text('Hi I am', style: AT.heroHi),
                const SizedBox(height: 4),
                Text('Ahmad Tibrizi', style: AT.heroName),
                const SizedBox(height: 8),
                Text('Software\nDeveloper', style: AT.heroTitle),
                const SizedBox(height: 16),
                Text(
                  'Mahasiswa Teknologi Informasi di Universitas Lambung Mangkurat angkatan 2025. Berfokus pada pengembangan aplikasi mobile menggunakan Flutter dan senang mengeksplorasi integrasi antara perangkat lunak dan hardware.',
                  style: AT.heroPara,
                ),
                const SizedBox(height: 24),
                _OrangeButton(label: 'Hire Me', onTap: () {}),
                const SizedBox(height: 32),
                Row(
                  children: [
                    _SocialIcon(icon: Icons.facebook, onTap: () {}),
                    const SizedBox(width: 16),
                    _SocialIcon(icon: Icons.abc, onTap: () {}, label: 'T'),
                    const SizedBox(width: 16),
                    _SocialIcon(icon: Icons.camera_alt_outlined, onTap: () {}),
                    const SizedBox(width: 16),
                    _SocialIcon(icon: Icons.work_outline, onTap: () {}),
                  ],
                ),
              ],
            ).animate().fadeIn(delay: 100.ms).slideX(begin: -0.05),
          ),
          const SizedBox(width: 64),
          // Right — photo placeholder
          Image.asset(
            'assets/images/photo_framed.png',
            width: 320,
            fit: BoxFit.contain,
          )
              .animate()
              .fadeIn(delay: 200.ms)
              .scale(begin: const Offset(0.9, 0.9)),
        ],
      ),
    );
  }
}

// ─── About ────────────────────────────────────────────────────────────────────
class _AboutSection extends StatelessWidget {
  @override
  Widget build(BuildContext context) {
    return Container(
      color: AC.bg,
      padding: const EdgeInsets.symmetric(horizontal: 80, vertical: 64),
      child: Row(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          // About Me
          Expanded(
            child: Column(
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                Text('About Me', style: AT.sectionT),
                const SizedBox(height: 16),
                Text(
                  'Saya adalah mahasiswa Teknologi Informasi \'25 yang memiliki passion besar dalam ekosistem open-source dan pengembangan aplikasi mobile. Menggunakan Linux sebagai lingkungan kerja utama, saya terbiasa membangun arsitektur aplikasi yang bersih menggunakan Flutter dan Supabase.\nSelain coding, saya juga aktif mengeksplorasi dunia IoT dengan ESP32. Bagi saya, menjembatani dunia perangkat lunak dan perangkat keras adalah tantangan yang seru untuk dipecahkan.',
                  style: AT.sectionS,
                ),
              ],
            ).animate().fadeIn(delay: 100.ms),
          ),
          const SizedBox(width: 64),
          // Tech Stack
          Expanded(
            child: Column(
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                Text('Tech Stack', style: AT.sectionT),
                const SizedBox(height: 16),
                ..._techStack.map((row) => Padding(
                      padding: const EdgeInsets.only(bottom: 10),
                      child: Row(
                        children: row
                            .map((t) => Padding(
                                  padding: const EdgeInsets.only(right: 10),
                                  child: _TechChip(label: t),
                                ))
                            .toList(),
                      ),
                    )),
              ],
            ).animate().fadeIn(delay: 200.ms),
          ),
        ],
      ),
    );
  }
}

class _TechChip extends StatelessWidget {
  final String label;
  const _TechChip({required this.label});
  @override
  Widget build(BuildContext context) {
    return Container(
      padding: const EdgeInsets.symmetric(horizontal: 16, vertical: 8),
      decoration: BoxDecoration(
        border: Border.all(color: AC.orange, width: 0.5),
        borderRadius: BorderRadius.circular(6),
        color: AC.bgCard,
      ),
      child: Text(label, style: AT.techLabel),
    );
  }
}

// ─── Services ─────────────────────────────────────────────────────────────────
class _ServicesSection extends StatelessWidget {
  @override
  Widget build(BuildContext context) {
    return Container(
      color: AC.bgDark,
      padding: const EdgeInsets.symmetric(horizontal: 80, vertical: 64),
      child: Column(
        children: [
          Text('Services', style: AT.sectionT),
          const SizedBox(height: 8),
          SizedBox(
            width: 480,
            child: Text(
              'Fokus pada pengembangan aplikasi cross-platform dan integrasi sistem digital menggunakan ekosistem Flutter.',
              style: AT.sectionS,
              textAlign: TextAlign.center,
            ),
          ),
          const SizedBox(height: 40),
          Row(
            children: _services
                .asMap()
                .entries
                .map((e) => Expanded(
                      child: Padding(
                        padding: EdgeInsets.only(left: e.key == 0 ? 0 : 16),
                        child: _ServiceCard(
                          emoji: e.value.$1,
                          title: e.value.$2,
                          desc: e.value.$3,
                        )
                            .animate()
                            .fadeIn(delay: (100 + e.key * 80).ms)
                            .slideY(begin: 0.08),
                      ),
                    ))
                .toList(),
          ),
        ],
      ),
    );
  }
}

class _ServiceCard extends StatelessWidget {
  final String emoji, title, desc;
  const _ServiceCard(
      {required this.emoji, required this.title, required this.desc});
  @override
  Widget build(BuildContext context) {
    return Container(
      padding: const EdgeInsets.all(20),
      decoration: BoxDecoration(
        color: AC.bgCard,
        border: Border.all(color: AC.cardBorder, width: 0.5),
        borderRadius: BorderRadius.circular(8),
      ),
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          Container(
            width: 44,
            height: 44,
            decoration: BoxDecoration(
              color: AC.orange.withOpacity(0.15),
              borderRadius: BorderRadius.circular(8),
            ),
            child: Center(
                child: Text(emoji, style: const TextStyle(fontSize: 20))),
          ),
          const SizedBox(height: 14),
          Text(title, style: AT.cardTitle),
          const SizedBox(height: 8),
          Text(desc, style: AT.cardDesc),
        ],
      ),
    );
  }
}

// ─── Projects ─────────────────────────────────────────────────────────────────
class _ProjectsSection extends StatelessWidget {
  final int activeFilter;
  final ValueChanged<int> onFilter;
  const _ProjectsSection({required this.activeFilter, required this.onFilter});

  @override
  Widget build(BuildContext context) {
    return Container(
      color: AC.bg,
      padding: const EdgeInsets.symmetric(horizontal: 80, vertical: 64),
      child: Column(
        children: [
          Text('My Projects', style: AT.sectionT),
          const SizedBox(height: 8),
          SizedBox(
            width: 480,
            child: Text(
              'Lorem ipsum dolor sit amet consectetur. Mollis erat duis aliquam mauris est risus lectus. Phasellus consequat uma tellus.',
              style: AT.sectionS,
              textAlign: TextAlign.center,
            ),
          ),
          const SizedBox(height: 28),
          // Filter tabs
          Row(
            mainAxisAlignment: MainAxisAlignment.center,
            children: _filterTabs.asMap().entries.map((e) {
              final active = e.key == activeFilter;
              return GestureDetector(
                onTap: () => onFilter(e.key),
                child: AnimatedContainer(
                  duration: const Duration(milliseconds: 200),
                  margin: const EdgeInsets.only(right: 8),
                  padding:
                      const EdgeInsets.symmetric(horizontal: 16, vertical: 8),
                  decoration: BoxDecoration(
                    color: active ? AC.orange : Colors.transparent,
                    border: Border.all(
                        color: active ? AC.orange : AC.cardBorder, width: 0.5),
                    borderRadius: BorderRadius.circular(20),
                  ),
                  child: Text(e.value, style: active ? AT.tagActive : AT.tag),
                ),
              );
            }).toList(),
          ),
          const SizedBox(height: 32),
          // Project grid
          Row(
            children: _projects
                .asMap()
                .entries
                .map((e) => Expanded(
                      child: Padding(
                        padding: EdgeInsets.only(left: e.key == 0 ? 0 : 16),
                        child: _ProjectCard(
                                category: e.value.$1, title: e.value.$2)
                            .animate()
                            .fadeIn(delay: (100 + e.key * 80).ms),
                      ),
                    ))
                .toList(),
          ),
        ],
      ),
    );
  }
}

class _ProjectCard extends StatelessWidget {
  final String category, title;
  const _ProjectCard({required this.category, required this.title});
  @override
  Widget build(BuildContext context) {
    return Column(
      crossAxisAlignment: CrossAxisAlignment.start,
      children: [
        Container(
          height: 180,
          decoration: BoxDecoration(
            color: AC.bgCard,
            borderRadius: BorderRadius.circular(8),
            border: Border.all(color: AC.cardBorder, width: 0.5),
          ),
          child: const Center(
            child: Icon(Icons.image_outlined, color: AC.grey, size: 40),
          ),
        ),
        const SizedBox(height: 10),
        Text(category, style: AT.label),
        const SizedBox(height: 4),
        Text(title, style: AT.projTitle),
      ],
    );
  }
}

// ─── Testimonials ─────────────────────────────────────────────────────────────
class _TestimonialsSection extends StatelessWidget {
  final int activeDot;
  final ValueChanged<int> onDot;
  const _TestimonialsSection({required this.activeDot, required this.onDot});

  @override
  Widget build(BuildContext context) {
    return Container(
      color: AC.bgDark,
      padding: const EdgeInsets.symmetric(horizontal: 80, vertical: 64),
      child: Column(
        children: [
          Text('Testimonials', style: AT.sectionT),
          const SizedBox(height: 8),
          SizedBox(
            width: 480,
            child: Text(
              'Lorem ipsum dolor sit amet consectetur. Tristique amet sed massa nibh lectus netus in. Aliquet donec morbi convallis pretium.',
              style: AT.sectionS,
              textAlign: TextAlign.center,
            ),
          ),
          const SizedBox(height: 40),
          // Testimonial card
          Container(
            constraints: const BoxConstraints(maxWidth: 640),
            padding: const EdgeInsets.all(32),
            decoration: BoxDecoration(
              color: AC.bgCard,
              border: Border.all(color: AC.cardBorder, width: 0.5),
              borderRadius: BorderRadius.circular(12),
            ),
            child: Row(
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                // Avatar
                Container(
                  width: 64,
                  height: 64,
                  decoration: const BoxDecoration(
                    shape: BoxShape.circle,
                    color: AC.border,
                  ),
                  child: const Icon(Icons.person, color: AC.grey),
                ),
                const SizedBox(width: 20),
                Expanded(
                  child: Column(
                    crossAxisAlignment: CrossAxisAlignment.start,
                    children: [
                      Text(
                        '\u201c${_testimonials[0].$1}\u201d',
                        style: AT.sectionS,
                      ),
                      const SizedBox(height: 16),
                      Text(_testimonials[0].$2, style: AT.cardTitle),
                      Text(_testimonials[0].$3, style: AT.label),
                    ],
                  ),
                ),
              ],
            ),
          ),
          const SizedBox(height: 24),
          // Dots
          Row(
            mainAxisAlignment: MainAxisAlignment.center,
            children: List.generate(4, (i) {
              final active = i == activeDot;
              return GestureDetector(
                onTap: () => onDot(i),
                child: AnimatedContainer(
                  duration: const Duration(milliseconds: 200),
                  margin: const EdgeInsets.only(right: 6),
                  width: active ? 24 : 8,
                  height: 8,
                  decoration: BoxDecoration(
                    color: active ? AC.orange : AC.cardBorder,
                    borderRadius: BorderRadius.circular(4),
                  ),
                ),
              );
            }),
          ),
        ],
      ),
    );
  }
}

// ─── Contact ──────────────────────────────────────────────────────────────────
class _ContactSection extends StatelessWidget {
  final TextEditingController ctrl;
  const _ContactSection({required this.ctrl});

  @override
  Widget build(BuildContext context) {
    return Container(
      color: AC.bg,
      padding: const EdgeInsets.symmetric(horizontal: 80, vertical: 64),
      child: Column(
        children: [
          Text('Lets Design Together', style: AT.sectionT),
          const SizedBox(height: 8),
          SizedBox(
            width: 480,
            child: Text(
              'Lorem ipsum dolor sit amet consectetur. Tristique amet sed massa nibh lectus netus in. Aliquet donec morbi convallis pretium.',
              style: AT.sectionS,
              textAlign: TextAlign.center,
            ),
          ),
          const SizedBox(height: 32),
          Row(
            mainAxisAlignment: MainAxisAlignment.center,
            children: [
              // Email input
              Container(
                width: 300,
                height: 44,
                decoration: BoxDecoration(
                  color: AC.bgCard,
                  border: Border.all(color: AC.cardBorder, width: 0.5),
                  borderRadius: BorderRadius.circular(6),
                ),
                child: TextField(
                  controller: ctrl,
                  style: GoogleFonts.inter(fontSize: 12, color: AC.white),
                  decoration: InputDecoration(
                    hintText: 'Enter Your Email',
                    hintStyle: GoogleFonts.inter(fontSize: 12, color: AC.grey),
                    border: InputBorder.none,
                    contentPadding: const EdgeInsets.symmetric(
                        horizontal: 16, vertical: 12),
                  ),
                ),
              ),
              const SizedBox(width: 12),
              _OrangeButton(label: 'Contact Me', onTap: () {}),
            ],
          ),
        ],
      ),
    );
  }
}

// ─── Footer ───────────────────────────────────────────────────────────────────
class _Footer extends StatelessWidget {
  @override
  Widget build(BuildContext context) {
    return Container(
      color: AC.bgDark,
      padding: const EdgeInsets.symmetric(horizontal: 80, vertical: 32),
      child: Column(
        children: [
          Row(
            mainAxisAlignment: MainAxisAlignment.center,
            children: [
              'Home',
              'About Me',
              'Services',
              'Projects',
              'Testimonials',
              'Contact'
            ]
                .map((l) => Padding(
                      padding: const EdgeInsets.symmetric(horizontal: 16),
                      child: Text(l, style: AT.navLink),
                    ))
                .toList(),
          ),
          const SizedBox(height: 20),
          Row(
            mainAxisAlignment: MainAxisAlignment.center,
            children: [
              _SocialIcon(icon: Icons.facebook, onTap: () {}),
              const SizedBox(width: 16),
              _SocialIcon(icon: Icons.abc, onTap: () {}, label: 'T'),
              const SizedBox(width: 16),
              _SocialIcon(icon: Icons.camera_alt_outlined, onTap: () {}),
              const SizedBox(width: 16),
              _SocialIcon(icon: Icons.work_outline, onTap: () {}),
            ],
          ),
        ],
      ),
    );
  }
}

// ─── Shared Widgets ───────────────────────────────────────────────────────────
class _OrangeButton extends StatelessWidget {
  final String label;
  final VoidCallback onTap;
  const _OrangeButton({required this.label, required this.onTap});

  @override
  Widget build(BuildContext context) {
    return GestureDetector(
      onTap: onTap,
      child: Container(
        padding: const EdgeInsets.symmetric(horizontal: 20, vertical: 10),
        decoration: BoxDecoration(
          color: AC.orange,
          borderRadius: BorderRadius.circular(6),
        ),
        child: Text(
          label,
          style: GoogleFonts.inter(
              fontSize: 12, fontWeight: FontWeight.w600, color: AC.white),
        ),
      ),
    );
  }
}

class _SocialIcon extends StatelessWidget {
  final IconData icon;
  final VoidCallback onTap;
  final String? label;
  const _SocialIcon({required this.icon, required this.onTap, this.label});

  @override
  Widget build(BuildContext context) {
    return GestureDetector(
      onTap: onTap,
      child: Container(
        width: 32,
        height: 32,
        decoration: BoxDecoration(
          shape: BoxShape.circle,
          border: Border.all(color: AC.cardBorder, width: 0.5),
          color: AC.bgCard,
        ),
        child: label != null
            ? Center(
                child: Text(label!,
                    style: GoogleFonts.inter(
                        fontSize: 12,
                        color: AC.white,
                        fontWeight: FontWeight.w700)))
            : Icon(icon, size: 16, color: AC.white),
      ),
    );
  }
}
