import 'package:flutter/material.dart';
import 'package:flutter_animate/flutter_animate.dart';
import 'package:google_fonts/google_fonts.dart';
import 'package:url_launcher/url_launcher.dart';

// ─── App Colors ───────────────────────────────────────────────────────────────
class AppColors {
  static const bgPrimary    = Color(0xFF0D1117);
  static const bgSurface    = Color(0xFF161B22);
  static const bgElevated   = Color(0xFF1C2128);
  static const border       = Color(0xFF21262D);
  static const borderSubtle = Color(0xFF30363D);

  static const accentBlue   = Color(0xFF02569B);
  static const accentLight  = Color(0xFF58A6FF);
  static const accentDark   = Color(0xFF0D1F35);
  static const accentBorder = Color(0xFF1F3A5F);

  static const textPrimary   = Color(0xFFE6EDF3);
  static const textSecondary = Color(0xFF8B949E);
  static const textMuted     = Color(0xFF6272A4);

  static const tagGreenBg     = Color(0xFF0D2315);
  static const tagGreenBorder = Color(0xFF1A3A20);
  static const tagGreenText   = Color(0xFF3FB950);

  static const codeKeyword  = Color(0xFFFF79C6);
  static const codeClass    = Color(0xFF8BE9FD);
  static const codeFunction = Color(0xFF50FA7B);
  static const codeString   = Color(0xFFF1FA8C);
  static const codeComment  = Color(0xFF6272A4);
}

// ─── App Text Styles ──────────────────────────────────────────────────────────
class AppText {
  static TextStyle get heroTitle => GoogleFonts.inter(
    fontSize: 28, fontWeight: FontWeight.w500,
    color: AppColors.textPrimary, height: 1.3,
  );
  static TextStyle get heroSub => GoogleFonts.inter(
    fontSize: 13, fontWeight: FontWeight.w400,
    color: AppColors.textSecondary, height: 1.6,
  );
  static TextStyle get sectionLabel => GoogleFonts.inter(
    fontSize: 11, fontWeight: FontWeight.w500,
    color: AppColors.textSecondary, letterSpacing: 1.2,
  );
  static TextStyle get cardTitle => GoogleFonts.inter(
    fontSize: 13, fontWeight: FontWeight.w500,
    color: AppColors.textPrimary,
  );
  static TextStyle get cardDesc => GoogleFonts.inter(
    fontSize: 11, fontWeight: FontWeight.w400,
    color: AppColors.textSecondary, height: 1.5,
  );
  static TextStyle get mono => GoogleFonts.jetBrainsMono(
    fontSize: 11, fontWeight: FontWeight.w400,
    color: AppColors.textSecondary, height: 1.7,
  );
  static TextStyle get statNumber => GoogleFonts.inter(
    fontSize: 20, fontWeight: FontWeight.w500,
    color: AppColors.accentLight,
  );
  static TextStyle get statLabel => GoogleFonts.inter(
    fontSize: 11, fontWeight: FontWeight.w400,
    color: AppColors.textSecondary,
  );
}

// ─── Data Models ─────────────────────────────────────────────────────────────
class TechItem {
  final String emoji;
  final String name;
  const TechItem(this.emoji, this.name);
}

class ProjectItem {
  final String title;
  final String description;
  final List<TagItem> tags;
  final bool isMobile;
  final String? url;
  const ProjectItem({
    required this.title,
    required this.description,
    required this.tags,
    required this.isMobile,
    this.url,
  });
}

class TagItem {
  final String label;
  final bool isGreen;
  const TagItem(this.label, {this.isGreen = false});
}

// ─── Constants ───────────────────────────────────────────────────────────────
const _techStack = [
  TechItem('🐦', 'Flutter'),
  TechItem('🎯', 'Dart'),
  TechItem('🎨', 'Figma'),
  TechItem('🐧', 'Linux'),
  TechItem('💻', 'VS Code'),
  TechItem('📡', 'ESP32'),
];

const _projects = [
  ProjectItem(
    title: 'MamoysKasir',
    description: 'Aplikasi kasir mobile dengan manajemen inventaris dan laporan transaksi real-time.',
    tags: [
      TagItem('#Flutter'),
      TagItem('#Supabase'),
      TagItem('#UIUX', isGreen: true),
    ],
    isMobile: true,
  ),
  ProjectItem(
    title: 'Digital Invitation',
    description: 'Undangan digital interaktif dengan desain estetik dan integrasi RSVP online.',
    tags: [
      TagItem('#WebDev'),
      TagItem('#JavaScript'),
      TagItem('#Netlify', isGreen: true),
    ],
    isMobile: false,
    url: 'https://your-invitation.netlify.app',
  ),
];

const _stats = [
  ('5+', 'Projects built'),
  ('3+', 'Years coding'),
  ('2',  'Specializations'),
  ('∞',  'Cups of coffee'),
];

// ─── Entry Point ─────────────────────────────────────────────────────────────
void main() {
  runApp(const PortfolioApp());
}

class PortfolioApp extends StatelessWidget {
  const PortfolioApp({super.key});

  @override
  Widget build(BuildContext context) {
    return MaterialApp(
      title: 'Flutter Dev Portfolio',
      debugShowCheckedModeBanner: false,
      theme: ThemeData(
        scaffoldBackgroundColor: AppColors.bgPrimary,
        colorScheme: const ColorScheme.dark(
          primary: AppColors.accentBlue,
          surface: AppColors.bgSurface,
        ),
      ),
      home: const PortfolioPage(),
    );
  }
}

// ─── Portfolio Page ───────────────────────────────────────────────────────────
class PortfolioPage extends StatelessWidget {
  const PortfolioPage({super.key});

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: AppColors.bgPrimary,
      body: SingleChildScrollView(
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.stretch,
          children: const [
            _NavBar(),
            _HeroSection(),
            _StatsSection(),
            _TechStackSection(),
            _ProjectsSection(),
            _FooterSection(),
          ],
        ),
      ),
    );
  }
}

// ─── NavBar ───────────────────────────────────────────────────────────────────
class _NavBar extends StatelessWidget {
  const _NavBar();

  @override
  Widget build(BuildContext context) {
    return Container(
      height: 48,
      decoration: const BoxDecoration(
        color: AppColors.bgPrimary,
        border: Border(
          bottom: BorderSide(color: AppColors.border, width: 0.5),
        ),
      ),
      padding: const EdgeInsets.symmetric(horizontal: 28),
      child: Row(
        mainAxisAlignment: MainAxisAlignment.spaceBetween,
        children: [
          Text(
            '{ dev.portfolio }',
            style: GoogleFonts.jetBrainsMono(
              fontSize: 13, fontWeight: FontWeight.w500,
              color: AppColors.accentLight,
            ),
          ),
          Row(
            children: ['About', 'Projects', 'Stack', 'Contact']
                .map((label) => Padding(
                      padding: const EdgeInsets.only(left: 20),
                      child: Text(label, style: AppText.heroSub),
                    ))
                .toList(),
          ),
        ],
      ),
    ).animate().fadeIn(duration: 400.ms);
  }
}

// ─── Hero Section ─────────────────────────────────────────────────────────────
class _HeroSection extends StatelessWidget {
  const _HeroSection();

  @override
  Widget build(BuildContext context) {
    final isWide = MediaQuery.of(context).size.width > 720;

    return Padding(
      padding: const EdgeInsets.fromLTRB(28, 48, 28, 32),
      child: isWide
          ? Row(
              crossAxisAlignment: CrossAxisAlignment.center,
              children: [
                Expanded(child: _HeroLeft()),
                const SizedBox(width: 32),
                Expanded(child: _CodeSnippet()),
              ],
            )
          : Column(
              children: [
                _HeroLeft(),
                const SizedBox(height: 24),
                _CodeSnippet(),
              ],
            ),
    );
  }
}

class _HeroLeft extends StatelessWidget {
  const _HeroLeft();

  @override
  Widget build(BuildContext context) {
    return Column(
      crossAxisAlignment: CrossAxisAlignment.start,
      children: [
        // Badge
        Container(
          padding: const EdgeInsets.symmetric(horizontal: 10, vertical: 4),
          decoration: BoxDecoration(
            color: AppColors.bgSurface,
            border: Border.all(color: AppColors.borderSubtle, width: 0.5),
            borderRadius: BorderRadius.circular(20),
          ),
          child: Text(
            'Available for collaboration',
            style: GoogleFonts.inter(
              fontSize: 11, color: AppColors.accentLight,
            ),
          ),
        ).animate().fadeIn(delay: 100.ms).slideX(begin: -0.1),

        const SizedBox(height: 16),

        // Title
        Text(
          'Building seamless\nexperiences with Flutter.',
          style: AppText.heroTitle,
        ).animate().fadeIn(delay: 200.ms).slideY(begin: 0.1),

        const SizedBox(height: 12),

        // Subtitle
        Text(
          "IT Student at FT ULM '25  ·  Specialized in Mobile Dev & IoT",
          style: AppText.heroSub,
        ).animate().fadeIn(delay: 300.ms),

        const SizedBox(height: 24),

        // Buttons
        Row(
          children: [
            _PrimaryButton(
              label: 'View Projects',
              onTap: () {},
            ),
            const SizedBox(width: 10),
            _GhostButton(
              label: 'Download CV',
              onTap: () {},
            ),
          ],
        ).animate().fadeIn(delay: 400.ms),
      ],
    );
  }
}

class _CodeSnippet extends StatelessWidget {
  const _CodeSnippet();

  @override
  Widget build(BuildContext context) {
    return Container(
      padding: const EdgeInsets.all(16),
      decoration: BoxDecoration(
        color: AppColors.bgSurface,
        border: Border.all(color: AppColors.borderSubtle, width: 0.5),
        borderRadius: BorderRadius.circular(8),
      ),
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          // Traffic lights
          Row(
            children: [
              _Dot(color: const Color(0xFFFF5F57)),
              const SizedBox(width: 6),
              _Dot(color: const Color(0xFFFEBC2E)),
              const SizedBox(width: 6),
              _Dot(color: const Color(0xFF28C840)),
            ],
          ),
          const SizedBox(height: 12),
          _codeLine([_cm('// main.dart')]),
          _codeLine([_kw('void'), _plain(' '), _fn('main'), _plain('() {')]),
          _codeLine([_plain('  '), _fn('runApp'), _plain('('), _cls('MyPortfolio'), _plain('());')]),
          _codeLine([_plain('}')]),
          _codeLine([_plain('')]),
          _codeLine([_kw('class'), _plain(' '), _cls('Developer'), _plain(' {')]),
          _codeLine([_plain('  '), _kw('final'), _plain(' name = '), _str('"Nama Kamu"'), _plain(';')]),
          _codeLine([_plain('  '), _kw('final'), _plain(' skills = [')]),
          _codeLine([_plain('    '), _str('"Flutter"'), _plain(', '), _str('"Dart"'), _plain(', '), _str('"IoT"')]),
          _codeLine([_plain('  ];')]),
          _codeLine([_plain('}')]),
        ],
      ),
    ).animate().fadeIn(delay: 300.ms).slideX(begin: 0.1);
  }

  Widget _codeLine(List<InlineSpan> spans) => Padding(
        padding: const EdgeInsets.symmetric(vertical: 0),
        child: RichText(
          text: TextSpan(
            style: AppText.mono,
            children: spans,
          ),
        ),
      );

  InlineSpan _plain(String t) => TextSpan(text: t);
  InlineSpan _kw(String t) => TextSpan(text: t, style: TextStyle(color: AppColors.codeKeyword));
  InlineSpan _cls(String t) => TextSpan(text: t, style: TextStyle(color: AppColors.codeClass));
  InlineSpan _fn(String t)  => TextSpan(text: t, style: TextStyle(color: AppColors.codeFunction));
  InlineSpan _str(String t) => TextSpan(text: t, style: TextStyle(color: AppColors.codeString));
  InlineSpan _cm(String t)  => TextSpan(text: t, style: TextStyle(color: AppColors.codeComment));
}

class _Dot extends StatelessWidget {
  final Color color;
  const _Dot({required this.color});

  @override
  Widget build(BuildContext context) =>
      Container(width: 10, height: 10, decoration: BoxDecoration(color: color, shape: BoxShape.circle));
}

// ─── Stats Section ────────────────────────────────────────────────────────────
class _StatsSection extends StatelessWidget {
  const _StatsSection();

  @override
  Widget build(BuildContext context) {
    return Padding(
      padding: const EdgeInsets.fromLTRB(28, 0, 28, 28),
      child: Row(
        children: _stats
            .asMap()
            .entries
            .map((e) => Expanded(
                  child: Padding(
                    padding: EdgeInsets.only(left: e.key == 0 ? 0 : 10),
                    child: _StatCard(number: e.value.$1, label: e.value.$2)
                        .animate()
                        .fadeIn(delay: (200 + e.key * 80).ms)
                        .slideY(begin: 0.1),
                  ),
                ))
            .toList(),
      ),
    );
  }
}

class _StatCard extends StatelessWidget {
  final String number;
  final String label;
  const _StatCard({required this.number, required this.label});

  @override
  Widget build(BuildContext context) {
    return Container(
      padding: const EdgeInsets.symmetric(horizontal: 14, vertical: 10),
      decoration: BoxDecoration(
        color: AppColors.bgSurface,
        border: Border.all(color: AppColors.borderSubtle, width: 0.5),
        borderRadius: BorderRadius.circular(6),
      ),
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          Text(number, style: AppText.statNumber),
          const SizedBox(height: 2),
          Text(label, style: AppText.statLabel),
        ],
      ),
    );
  }
}

// ─── Tech Stack Section ───────────────────────────────────────────────────────
class _TechStackSection extends StatelessWidget {
  const _TechStackSection();

  @override
  Widget build(BuildContext context) {
    return Padding(
      padding: const EdgeInsets.fromLTRB(28, 4, 28, 32),
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          _SectionLabel(label: 'Tech stack'),
          const SizedBox(height: 16),
          GridView.count(
            crossAxisCount: 6,
            shrinkWrap: true,
            physics: const NeverScrollableScrollPhysics(),
            crossAxisSpacing: 10,
            mainAxisSpacing: 10,
            childAspectRatio: 1,
            children: _techStack
                .asMap()
                .entries
                .map((e) => _TechCard(item: e.value)
                    .animate()
                    .fadeIn(delay: (100 + e.key * 60).ms)
                    .scale(begin: const Offset(0.9, 0.9)))
                .toList(),
          ),
        ],
      ),
    );
  }
}

class _TechCard extends StatefulWidget {
  final TechItem item;
  const _TechCard({required this.item});

  @override
  State<_TechCard> createState() => _TechCardState();
}

class _TechCardState extends State<_TechCard> {
  bool _hovered = false;

  @override
  Widget build(BuildContext context) {
    return MouseRegion(
      onEnter: (_) => setState(() => _hovered = true),
      onExit: (_) => setState(() => _hovered = false),
      child: AnimatedContainer(
        duration: const Duration(milliseconds: 150),
        padding: const EdgeInsets.symmetric(vertical: 12, horizontal: 8),
        decoration: BoxDecoration(
          color: AppColors.bgSurface,
          border: Border.all(
            color: _hovered ? AppColors.accentLight : AppColors.borderSubtle,
            width: 0.5,
          ),
          borderRadius: BorderRadius.circular(8),
        ),
        child: Column(
          mainAxisAlignment: MainAxisAlignment.center,
          children: [
            Text(widget.item.emoji, style: const TextStyle(fontSize: 20)),
            const SizedBox(height: 6),
            Text(widget.item.name, style: AppText.statLabel, textAlign: TextAlign.center),
          ],
        ),
      ),
    );
  }
}

// ─── Projects Section ─────────────────────────────────────────────────────────
class _ProjectsSection extends StatelessWidget {
  const _ProjectsSection();

  @override
  Widget build(BuildContext context) {
    return Padding(
      padding: const EdgeInsets.fromLTRB(28, 0, 28, 32),
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          _SectionLabel(label: 'Featured projects'),
          const SizedBox(height: 16),
          Row(
            crossAxisAlignment: CrossAxisAlignment.start,
            children: _projects
                .asMap()
                .entries
                .map((e) => Expanded(
                      child: Padding(
                        padding: EdgeInsets.only(left: e.key == 0 ? 0 : 14),
                        child: _ProjectCard(project: e.value)
                            .animate()
                            .fadeIn(delay: (200 + e.key * 100).ms)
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

class _ProjectCard extends StatelessWidget {
  final ProjectItem project;
  const _ProjectCard({required this.project});

  Future<void> _open() async {
    if (project.url == null) return;
    final uri = Uri.parse(project.url!);
    if (await canLaunchUrl(uri)) await launchUrl(uri);
  }

  @override
  Widget build(BuildContext context) {
    return Container(
      decoration: BoxDecoration(
        color: AppColors.bgSurface,
        border: Border.all(color: AppColors.borderSubtle, width: 0.5),
        borderRadius: BorderRadius.circular(8),
      ),
      clipBehavior: Clip.antiAlias,
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          // Thumbnail
          Container(
            height: 100,
            color: AppColors.bgPrimary,
            alignment: Alignment.center,
            child: project.isMobile ? const _PhoneMock() : const _BrowserMock(),
          ),
          const Divider(color: AppColors.border, height: 0.5, thickness: 0.5),

          // Info
          Padding(
            padding: const EdgeInsets.all(14),
            child: Column(
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                Text(project.title, style: AppText.cardTitle),
                const SizedBox(height: 4),
                Text(project.description, style: AppText.cardDesc),
                const SizedBox(height: 10),
                Wrap(
                  spacing: 4,
                  runSpacing: 4,
                  children: project.tags.map((t) => _Tag(tag: t)).toList(),
                ),
                if (project.url != null) ...[
                  const SizedBox(height: 10),
                  GestureDetector(
                    onTap: _open,
                    child: Text(
                      'Live demo →',
                      style: GoogleFonts.inter(
                        fontSize: 11, color: AppColors.accentLight,
                      ),
                    ),
                  ),
                ],
              ],
            ),
          ),
        ],
      ),
    );
  }
}

// ─── Device Mockups ───────────────────────────────────────────────────────────
class _PhoneMock extends StatelessWidget {
  const _PhoneMock();

  @override
  Widget build(BuildContext context) {
    return Container(
      width: 36, height: 64,
      decoration: BoxDecoration(
        color: AppColors.bgElevated,
        border: Border.all(color: AppColors.borderSubtle, width: 1.5),
        borderRadius: BorderRadius.circular(6),
      ),
      padding: const EdgeInsets.all(5),
      child: Column(
        children: [
          _bar(AppColors.accentBlue, 1.0),
          const SizedBox(height: 3),
          _bar(AppColors.borderSubtle, 1.0),
          const SizedBox(height: 2),
          _bar(AppColors.borderSubtle, 0.7),
          const SizedBox(height: 2),
          _bar(AppColors.accentBlue, 0.85),
          const SizedBox(height: 2),
          _bar(AppColors.borderSubtle, 0.6),
          const SizedBox(height: 2),
          _bar(AppColors.accentLight, 0.4),
        ],
      ),
    );
  }

  Widget _bar(Color c, double w) => FractionallySizedBox(
        widthFactor: w,
        alignment: Alignment.centerLeft,
        child: Container(height: 3, decoration: BoxDecoration(color: c, borderRadius: BorderRadius.circular(1))),
      );
}

class _BrowserMock extends StatelessWidget {
  const _BrowserMock();

  @override
  Widget build(BuildContext context) {
    return Container(
      width: 80, height: 56,
      decoration: BoxDecoration(
        color: AppColors.bgElevated,
        border: Border.all(color: AppColors.borderSubtle, width: 1.5),
        borderRadius: BorderRadius.circular(5),
      ),
      clipBehavior: Clip.antiAlias,
      child: Column(
        children: [
          // browser bar
          Container(
            height: 12,
            color: AppColors.border,
            padding: const EdgeInsets.symmetric(horizontal: 4),
            child: Row(
              children: [
                _dot(), const SizedBox(width: 3),
                _dot(), const SizedBox(width: 3),
                _dot(),
              ],
            ),
          ),
          // content
          Expanded(
            child: Padding(
              padding: const EdgeInsets.all(4),
              child: Column(
                crossAxisAlignment: CrossAxisAlignment.start,
                children: [
                  _line(AppColors.accentLight, 0.6),
                  const SizedBox(height: 2),
                  _line(AppColors.borderSubtle, 1.0),
                  const SizedBox(height: 2),
                  _line(AppColors.borderSubtle, 0.8),
                  const SizedBox(height: 2),
                  _line(AppColors.accentLight, 0.4),
                ],
              ),
            ),
          ),
        ],
      ),
    );
  }

  Widget _dot() => Container(width: 4, height: 4, decoration: const BoxDecoration(color: AppColors.borderSubtle, shape: BoxShape.circle));

  Widget _line(Color c, double w) => FractionallySizedBox(
        widthFactor: w,
        alignment: Alignment.centerLeft,
        child: Container(height: 3, decoration: BoxDecoration(color: c, borderRadius: BorderRadius.circular(1))),
      );
}

// ─── Footer ───────────────────────────────────────────────────────────────────
class _FooterSection extends StatelessWidget {
  const _FooterSection();

  @override
  Widget build(BuildContext context) {
    return Container(
      padding: const EdgeInsets.symmetric(horizontal: 28, vertical: 16),
      decoration: const BoxDecoration(
        border: Border(top: BorderSide(color: AppColors.border, width: 0.5)),
      ),
      child: Row(
        mainAxisAlignment: MainAxisAlignment.spaceBetween,
        children: [
          Text('© 2025 · Built with Flutter spirit', style: AppText.statLabel),
          Row(
            children: ['GitHub', 'LinkedIn', 'Email']
                .map((l) => Padding(
                      padding: const EdgeInsets.only(left: 14),
                      child: Text(l, style: AppText.statLabel),
                    ))
                .toList(),
          ),
        ],
      ),
    );
  }
}

// ─── Shared Widgets ───────────────────────────────────────────────────────────
class _SectionLabel extends StatelessWidget {
  final String label;
  const _SectionLabel({required this.label});

  @override
  Widget build(BuildContext context) {
    return Row(
      children: [
        Text(label.toUpperCase(), style: AppText.sectionLabel),
        const SizedBox(width: 8),
        const Expanded(child: Divider(color: AppColors.border, thickness: 0.5)),
      ],
    );
  }
}

class _Tag extends StatelessWidget {
  final TagItem tag;
  const _Tag({required this.tag});

  @override
  Widget build(BuildContext context) {
    final bg     = tag.isGreen ? AppColors.tagGreenBg     : AppColors.accentDark;
    final border = tag.isGreen ? AppColors.tagGreenBorder  : AppColors.accentBorder;
    final text   = tag.isGreen ? AppColors.tagGreenText    : AppColors.accentLight;
    return Container(
      padding: const EdgeInsets.symmetric(horizontal: 7, vertical: 2),
      decoration: BoxDecoration(
        color: bg,
        border: Border.all(color: border, width: 0.5),
        borderRadius: BorderRadius.circular(4),
      ),
      child: Text(tag.label, style: GoogleFonts.inter(fontSize: 10, color: text)),
    );
  }
}

class _PrimaryButton extends StatelessWidget {
  final String label;
  final VoidCallback onTap;
  const _PrimaryButton({required this.label, required this.onTap});

  @override
  Widget build(BuildContext context) {
    return GestureDetector(
      onTap: onTap,
      child: Container(
        padding: const EdgeInsets.symmetric(horizontal: 16, vertical: 8),
        decoration: BoxDecoration(
          color: AppColors.accentBlue,
          borderRadius: BorderRadius.circular(6),
        ),
        child: Text(label, style: GoogleFonts.inter(fontSize: 12, fontWeight: FontWeight.w500, color: AppColors.textPrimary)),
      ),
    );
  }
}

class _GhostButton extends StatelessWidget {
  final String label;
  final VoidCallback onTap;
  const _GhostButton({required this.label, required this.onTap});

  @override
  Widget build(BuildContext context) {
    return GestureDetector(
      onTap: onTap,
      child: Container(
        padding: const EdgeInsets.symmetric(horizontal: 16, vertical: 8),
        decoration: BoxDecoration(
          border: Border.all(color: AppColors.borderSubtle, width: 0.5),
          borderRadius: BorderRadius.circular(6),
        ),
        child: Text(label, style: GoogleFonts.inter(fontSize: 12, color: AppColors.textSecondary)),
      ),
    );
  }
}
