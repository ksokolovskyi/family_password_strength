import 'package:family_password_strength/theme/theme.dart';
import 'package:family_password_strength/widgets/app_icon.dart';
import 'package:flutter/widgets.dart';

class VisibilityIcon extends StatefulWidget {
  const VisibilityIcon({
    required this.isCrossed,
    this.backgroundColor = AppColors.background,
    super.key,
  });

  final bool isCrossed;

  /// The color behind the icon, which the gap around the slash is filled with.
  final Color backgroundColor;

  @override
  State<VisibilityIcon> createState() => _VisibilityIconState();
}

class _VisibilityIconState extends State<VisibilityIcon>
    with SingleTickerProviderStateMixin {
  late final _controller = AnimationController(
    vsync: this,
    duration: const Duration(milliseconds: 140),
    reverseDuration: const Duration(milliseconds: 200),
    value: widget.isCrossed ? 1 : 0,
  );

  late final _length = CurvedAnimation(
    parent: _controller,
    curve: Curves.easeOutQuad,
    reverseCurve: Curves.easeOutCubic.flipped,
  );

  /// The slash is opaque while it is drawn, and only fades as it retracts.
  late final _opacity = CurvedAnimation(
    parent: _controller,
    curve: const Threshold(0),
    reverseCurve: const Interval(0.15, 1),
  );

  @override
  void didUpdateWidget(VisibilityIcon oldWidget) {
    super.didUpdateWidget(oldWidget);

    if (widget.isCrossed == oldWidget.isCrossed) {
      return;
    }

    if (widget.isCrossed) {
      _controller.forward();
    } else {
      _controller.reverse();
    }
  }

  @override
  void dispose() {
    _length.dispose();
    _opacity.dispose();
    _controller.dispose();
    super.dispose();
  }

  @override
  Widget build(BuildContext context) {
    return RepaintBoundary(
      child: CustomPaint(
        foregroundPainter: _SlashPainter(
          length: _length,
          opacity: _opacity,
          color: AppColors.iconMuted,
          backgroundColor: widget.backgroundColor,
        ),
        child: const AppIcon(
          asset: 'assets/images/eye.svg',
          color: AppColors.iconMuted,
        ),
      ),
    );
  }
}

class _SlashPainter extends CustomPainter {
  _SlashPainter({
    required this.length,
    required this.opacity,
    required this.color,
    required this.backgroundColor,
  }) : super(repaint: length);

  final Animation<double> length;

  final Animation<double> opacity;

  final Color color;

  final Color backgroundColor;

  @override
  void paint(Canvas canvas, Size size) {
    if (length.value == 0 || opacity.value == 0) {
      return;
    }

    const start = Offset(7.2, 7.2);
    final end = Offset.lerp(start, const Offset(16.65, 16.65), length.value)!;

    final gapPaint = Paint()
      ..strokeCap = StrokeCap.round
      ..strokeWidth = 8.8
      ..color = backgroundColor.withValues(alpha: opacity.value);
    final slashPaint = Paint()
      ..strokeCap = StrokeCap.round
      ..strokeWidth = 2.9
      ..color = color.withValues(alpha: opacity.value);

    canvas
      ..drawLine(start, end, gapPaint)
      ..drawLine(start, end, slashPaint);
  }

  @override
  bool shouldRepaint(_SlashPainter oldDelegate) {
    return oldDelegate.length != length ||
        oldDelegate.opacity != opacity ||
        oldDelegate.color != color ||
        oldDelegate.backgroundColor != backgroundColor;
  }
}
