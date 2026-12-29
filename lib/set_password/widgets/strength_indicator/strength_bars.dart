import 'package:family_password_strength/set_password/models/models.dart';
import 'package:family_password_strength/theme/theme.dart';
import 'package:flutter/widgets.dart';

/// Three bars, which fill from left to right as the password gets stronger.
class StrengthBars extends StatefulWidget {
  const StrengthBars({
    required this.strength,
    super.key,
  });

  final PasswordStrength strength;

  @override
  State<StrengthBars> createState() => _StrengthBarsState();
}

class _StrengthBarsState extends State<StrengthBars>
    with SingleTickerProviderStateMixin {
  late final _controller = AnimationController(
    vsync: this,
    duration: const Duration(milliseconds: 250),
  );

  late final _fillTween = Tween<double>(
    begin: widget.strength.fill,
    end: widget.strength.fill,
  );

  late final _colorTween = ColorTween(
    begin: widget.strength.color,
    end: widget.strength.color,
  );

  late final Animation<double> _fill = _controller.drive(
    _fillTween.chain(CurveTween(curve: Curves.easeInOutQuad)),
  );

  late final Animation<Color?> _color = _controller.drive(_colorTween);

  @override
  void didUpdateWidget(StrengthBars oldWidget) {
    super.didUpdateWidget(oldWidget);

    if (widget.strength != oldWidget.strength) {
      _animateToStrength();
    }
  }

  @override
  void dispose() {
    _controller.dispose();
    super.dispose();
  }

  void _animateToStrength() {
    final fill = _fill.value;
    final color = _color.value;

    _fillTween
      ..begin = fill
      ..end = widget.strength.fill;

    // Empty bars start from the weak color, so they turn from red to green when
    // the password becomes strong at once.
    _colorTween
      ..begin = fill == 0 ? PasswordStrength.weak.color : color
      ..end = widget.strength.color;

    _controller.forward(from: 0);
  }

  @override
  Widget build(BuildContext context) {
    return CustomPaint(
      size: const Size(16, 12),
      painter: _BarsPainter(
        fill: _fill,
        color: _color,
      ),
    );
  }
}

class _BarsPainter extends CustomPainter {
  _BarsPainter({
    required this.fill,
    required this.color,
  }) : super(repaint: fill);

  final Animation<double> fill;

  final Animation<Color?> color;

  static final _bars = Path()
    ..addRRect(const RRect.fromLTRBXY(0, 7, 4, 12, 2, 2))
    ..addRRect(const RRect.fromLTRBXY(6, 4, 10, 12, 2, 2))
    ..addRRect(const RRect.fromLTRBXY(12, 0, 16, 12, 2, 2));

  @override
  void paint(Canvas canvas, Size size) {
    canvas.drawPath(_bars, Paint()..color = AppColors.strengthNone);

    if (fill.value == 0) {
      return;
    }

    canvas
      ..save()
      ..clipRect(Rect.fromLTWH(0, 0, size.width * fill.value, size.height))
      ..drawPath(_bars, Paint()..color = color.value!)
      ..restore();
  }

  @override
  bool shouldRepaint(_BarsPainter oldDelegate) {
    return oldDelegate.fill != fill || oldDelegate.color != color;
  }
}

extension on PasswordStrength {
  double get fill => index / PasswordStrength.strong.index;

  Color get color => switch (this) {
    PasswordStrength.none => AppColors.strengthNone,
    PasswordStrength.weak => AppColors.strengthWeak,
    PasswordStrength.moderate => AppColors.strengthModerate,
    PasswordStrength.strong => AppColors.strengthStrong,
  };
}
