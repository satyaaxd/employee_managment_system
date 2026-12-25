import 'package:flutter/material.dart';
import '../theme/app_theme.dart';

// ─────────────────────────────────────────────
//  Marble-Textured Scaffold Background Painter
// ─────────────────────────────────────────────
class MarbleBackgroundPainter extends CustomPainter {
  const MarbleBackgroundPainter();

  @override
  void paint(Canvas canvas, Size size) {
    // Base ice-blue fill
    final basePaint = Paint()..color = AppColors.iceBlueBg;
    canvas.drawRect(Offset.zero & size, basePaint);

    // Subtle marble veins — layered Bezier curves
    _drawVein(
      canvas, size,
      start: Offset(size.width * 0.05, size.height * 0.1),
      cp1:   Offset(size.width * 0.35, size.height * 0.25),
      cp2:   Offset(size.width * 0.55, size.height * 0.55),
      end:   Offset(size.width * 0.80, size.height * 0.85),
      color: Colors.white.withOpacity(0.45),
      width: 48,
    );
    _drawVein(
      canvas, size,
      start: Offset(size.width * 0.20, size.height * 0.0),
      cp1:   Offset(size.width * 0.50, size.height * 0.30),
      cp2:   Offset(size.width * 0.65, size.height * 0.65),
      end:   Offset(size.width * 0.95, size.height * 1.0),
      color: Colors.white.withOpacity(0.30),
      width: 28,
    );
    _drawVein(
      canvas, size,
      start: Offset(size.width * 0.60, size.height * 0.0),
      cp1:   Offset(size.width * 0.70, size.height * 0.35),
      cp2:   Offset(size.width * 0.40, size.height * 0.60),
      end:   Offset(size.width * 0.10, size.height * 0.95),
      color: const Color(0xFFB8D4F0).withOpacity(0.35),
      width: 20,
    );
    // Fine hairline veins
    _drawVein(
      canvas, size,
      start: Offset(size.width * 0.0, size.height * 0.45),
      cp1:   Offset(size.width * 0.25, size.height * 0.50),
      cp2:   Offset(size.width * 0.75, size.height * 0.52),
      end:   Offset(size.width * 1.0, size.height * 0.60),
      color: Colors.white.withOpacity(0.18),
      width: 6,
    );
    _drawVein(
      canvas, size,
      start: Offset(size.width * 0.35, size.height * 0.0),
      cp1:   Offset(size.width * 0.30, size.height * 0.40),
      cp2:   Offset(size.width * 0.55, size.height * 0.70),
      end:   Offset(size.width * 0.45, size.height * 1.0),
      color: Colors.white.withOpacity(0.20),
      width: 4,
    );
  }

  void _drawVein(
    Canvas canvas,
    Size size, {
    required Offset start,
    required Offset cp1,
    required Offset cp2,
    required Offset end,
    required Color color,
    required double width,
  }) {
    final paint = Paint()
      ..color = color
      ..strokeWidth = width
      ..style = PaintingStyle.stroke
      ..strokeCap = StrokeCap.round
      ..maskFilter = MaskFilter.blur(BlurStyle.normal, width * 0.6);

    final path = Path()
      ..moveTo(start.dx, start.dy)
      ..cubicTo(cp1.dx, cp1.dy, cp2.dx, cp2.dy, end.dx, end.dy);

    canvas.drawPath(path, paint);
  }

  @override
  bool shouldRepaint(covariant CustomPainter oldDelegate) => false;
}

// ─────────────────────────────────────────────
//  Marble-textured background widget
// ─────────────────────────────────────────────
class MarbleBackground extends StatelessWidget {
  final Widget child;
  final bool useImageAsset; // set true once you add assets/images/marble.jpg

  const MarbleBackground({
    super.key,
    required this.child,
    this.useImageAsset = false,
  });

  @override
  Widget build(BuildContext context) {
    if (useImageAsset) {
      // When a real marble JPG is placed at assets/images/marble.jpg
      return Stack(
        fit: StackFit.expand,
        children: [
          Image.asset(
            'assets/images/marble.jpg',
            fit: BoxFit.cover,
            color: AppColors.iceBlueBg.withOpacity(0.70),
            colorBlendMode: BlendMode.hardLight,
          ),
          child,
        ],
      );
    }
    // Procedural painted veins (always works, no asset needed)
    return CustomPaint(
      painter: const MarbleBackgroundPainter(),
      child: child,
    );
  }
}

// ─────────────────────────────────────────────
//  Custom App Scaffold
// ─────────────────────────────────────────────
class AppShell extends StatelessWidget {
  final Widget body;
  final String title;
  final List<Widget>? actions;
  final Widget? floatingActionButton;
  final bool showMarble;

  const AppShell({
    super.key,
    required this.body,
    required this.title,
    this.actions,
    this.floatingActionButton,
    this.showMarble = true,
  });

  @override
  Widget build(BuildContext context) {
    if (showMarble) {
      return Scaffold(
        backgroundColor: Colors.transparent,
        appBar: _buildAppBar(context),
        body: MarbleBackground(child: body),
        floatingActionButton: floatingActionButton,
      );
    }
    return Scaffold(
      backgroundColor: AppColors.iceBlueBg,
      appBar: _buildAppBar(context),
      body: body,
      floatingActionButton: floatingActionButton,
    );
  }

  PreferredSizeWidget _buildAppBar(BuildContext context) {
    return AppBar(
      title: Text(title),
      actions: [
        ...?actions,
        const SizedBox(width: 8),
      ],
    );
  }
}

// ─────────────────────────────────────────────
//  Status Badge
// ─────────────────────────────────────────────
class StatusBadge extends StatelessWidget {
  final String label;
  final Color color;
  final Color bgColor;

  const StatusBadge({
    super.key,
    required this.label,
    required this.color,
    required this.bgColor,
  });

  @override
  Widget build(BuildContext context) {
    return Container(
      padding: const EdgeInsets.symmetric(horizontal: 10, vertical: 4),
      decoration: BoxDecoration(
        color: bgColor,
        borderRadius: BorderRadius.circular(20),
        border: Border.all(color: color.withOpacity(0.35)),
      ),
      child: Row(
        mainAxisSize: MainAxisSize.min,
        children: [
          Container(
            width: 6, height: 6,
            decoration: BoxDecoration(color: color, shape: BoxShape.circle),
          ),
          const SizedBox(width: 5),
          Text(
            label,
            style: TextStyle(
              fontFamily: 'Lexend',
              fontSize: 11,
              fontWeight: FontWeight.w600,
              color: color,
              letterSpacing: 0.2,
            ),
          ),
        ],
      ),
    );
  }
}

// ─────────────────────────────────────────────
//  Frosted Glass Card
// ─────────────────────────────────────────────
class FrostedCard extends StatelessWidget {
  final Widget child;
  final EdgeInsetsGeometry? padding;
  final double borderRadius;
  final Color? color;

  const FrostedCard({
    super.key,
    required this.child,
    this.padding,
    this.borderRadius = 16,
    this.color,
  });

  @override
  Widget build(BuildContext context) {
    return Container(
      padding: padding ?? const EdgeInsets.all(20),
      decoration: BoxDecoration(
        color: color ?? Colors.white.withOpacity(0.88),
        borderRadius: BorderRadius.circular(borderRadius),
        border: Border.all(color: AppColors.divider, width: 1),
        boxShadow: [
          BoxShadow(
            color: AppColors.slateBlue.withOpacity(0.06),
            blurRadius: 20,
            offset: const Offset(0, 4),
          ),
        ],
      ),
      child: child,
    );
  }
}

// ─────────────────────────────────────────────
//  Metric Card (KPI tile)
// ─────────────────────────────────────────────
class MetricCard extends StatelessWidget {
  final String title;
  final String value;
  final String? subtitle;
  final IconData icon;
  final Color iconColor;
  final Color iconBg;
  final String? trend;
  final bool trendUp;

  const MetricCard({
    super.key,
    required this.title,
    required this.value,
    this.subtitle,
    required this.icon,
    required this.iconColor,
    required this.iconBg,
    this.trend,
    this.trendUp = true,
  });

  @override
  Widget build(BuildContext context) {
    return FrostedCard(
      padding: const EdgeInsets.all(20),
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          Row(
            mainAxisAlignment: MainAxisAlignment.spaceBetween,
            children: [
              Container(
                width: 44, height: 44,
                decoration: BoxDecoration(
                  color: iconBg,
                  borderRadius: BorderRadius.circular(12),
                ),
                child: Icon(icon, color: iconColor, size: 22),
              ),
              if (trend != null)
                Container(
                  padding: const EdgeInsets.symmetric(horizontal: 8, vertical: 4),
                  decoration: BoxDecoration(
                    color: (trendUp ? AppColors.success : AppColors.error)
                        .withOpacity(0.1),
                    borderRadius: BorderRadius.circular(20),
                  ),
                  child: Row(
                    mainAxisSize: MainAxisSize.min,
                    children: [
                      Icon(
                        trendUp ? Icons.arrow_upward_rounded : Icons.arrow_downward_rounded,
                        size: 12,
                        color: trendUp ? AppColors.success : AppColors.error,
                      ),
                      const SizedBox(width: 2),
                      Text(
                        trend!,
                        style: TextStyle(
                          fontFamily: 'Lexend',
                          fontSize: 11,
                          fontWeight: FontWeight.w600,
                          color: trendUp ? AppColors.success : AppColors.error,
                        ),
                      ),
                    ],
                  ),
                ),
            ],
          ),
          const SizedBox(height: 16),
          Text(
            value,
            style: const TextStyle(
              fontFamily: 'Lexend',
              fontSize: 28,
              fontWeight: FontWeight.w700,
              color: AppColors.slateBlue,
              letterSpacing: -0.5,
            ),
          ),
          const SizedBox(height: 4),
          Text(
            title,
            style: const TextStyle(
              fontFamily: 'Lexend',
              fontSize: 13,
              fontWeight: FontWeight.w500,
              color: AppColors.slateBlueMid,
            ),
          ),
          if (subtitle != null) ...[
            const SizedBox(height: 4),
            Text(
              subtitle!,
              style: TextStyle(
                fontFamily: 'Lexend',
                fontSize: 11,
                color: AppColors.slateBlueMid.withOpacity(0.7),
              ),
            ),
          ],
        ],
      ),
    );
  }
}

// ─────────────────────────────────────────────
//  Avatar with initials fallback
// ─────────────────────────────────────────────
class EmployeeAvatar extends StatelessWidget {
  final String initials;
  final String? avatarUrl;
  final double radius;
  final Color? bgColor;

  const EmployeeAvatar({
    super.key,
    required this.initials,
    this.avatarUrl,
    this.radius = 20,
    this.bgColor,
  });

  Color _colorFromInitials() {
    const palette = AppColors.chartPalette;
    final idx = (initials.codeUnitAt(0) + (initials.length > 1 ? initials.codeUnitAt(1) : 0)) %
        palette.length;
    return palette[idx];
  }

  @override
  Widget build(BuildContext context) {
    final bg = bgColor ?? _colorFromInitials();
    if (avatarUrl != null) {
      return CircleAvatar(radius: radius, backgroundImage: NetworkImage(avatarUrl!));
    }
    return CircleAvatar(
      radius: radius,
      backgroundColor: bg,
      child: Text(
        initials,
        style: TextStyle(
          fontFamily: 'Lexend',
          fontSize: radius * 0.6,
          fontWeight: FontWeight.w700,
          color: Colors.white,
        ),
      ),
    );
  }
}

// ─────────────────────────────────────────────
//  Section Header
// ─────────────────────────────────────────────
class SectionHeader extends StatelessWidget {
  final String title;
  final String? subtitle;
  final Widget? trailing;

  const SectionHeader({
    super.key,
    required this.title,
    this.subtitle,
    this.trailing,
  });

  @override
  Widget build(BuildContext context) {
    return Row(
      crossAxisAlignment: CrossAxisAlignment.end,
      children: [
        Expanded(
          child: Column(
            crossAxisAlignment: CrossAxisAlignment.start,
            children: [
              Text(title, style: Theme.of(context).textTheme.headlineMedium),
              if (subtitle != null) ...[
                const SizedBox(height: 2),
                Text(subtitle!, style: Theme.of(context).textTheme.bodySmall),
              ],
            ],
          ),
        ),
        if (trailing != null) trailing!,
      ],
    );
  }
}
