import 'package:family_password_strength/animation/animation.dart';
import 'package:family_password_strength/set_password/models/models.dart';
import 'package:family_password_strength/theme/theme.dart';
import 'package:flutter/widgets.dart';

class StrengthLabel extends StatelessWidget {
  const StrengthLabel({
    required this.strength,
    this.backgroundColor = AppColors.background,
    super.key,
  });

  final PasswordStrength strength;

  /// Should match the page, so that labels fade into it on the left.
  final Color backgroundColor;

  @override
  Widget build(BuildContext context) {
    return SizedBox(
      // Fits the longest label. Sliding labels are cut off outside of it.
      width: MediaQuery.textScalerOf(context).scale(157.5),
      child: ClipRect(
        child: Stack(
          clipBehavior: Clip.none,
          children: [
            Padding(
              padding: const EdgeInsets.only(left: 10, top: 16, bottom: 16),
              child: _LabelSwitcher(strength: strength),
            ),
            Positioned(
              left: 0,
              top: 0,
              bottom: 0,
              width: 10,
              child: _LeftFade(color: backgroundColor),
            ),
          ],
        ),
      ),
    );
  }
}

class _LabelSwitcher extends StatefulWidget {
  const _LabelSwitcher({required this.strength});

  final PasswordStrength strength;

  @override
  State<_LabelSwitcher> createState() => _LabelSwitcherState();
}

class _LabelSwitcherState extends State<_LabelSwitcher>
    with SingleTickerProviderStateMixin {
  // Used when labels move up or down, from one strength to another.
  static const _verticalDy = 10.5;
  static const _verticalDuration = Duration(milliseconds: 200);
  static const Curve _verticalCurve = Curves.easeInOutQuad;

  /// When an empty field gets a moderate or strong password at once, the label
  /// also moves down, not just in from the left.
  late final _skip = AnimationController(
    vsync: this,
    duration: _verticalDuration,
    value: 1,
  );

  late final Animation<Offset> _skipOffset = _skip.drive(
    Tween(
      begin: const Offset(0, -_verticalDy),
      end: Offset.zero,
    ).chain(CurveTween(curve: _verticalCurve)),
  );

  /// Saved here, so that a rebuild during the animation doesn't change its
  /// direction.
  var _isGettingStronger = false;

  @override
  void didUpdateWidget(_LabelSwitcher oldWidget) {
    super.didUpdateWidget(oldWidget);

    final strength = widget.strength;
    final oldStrength = oldWidget.strength;

    if (strength == oldStrength) {
      return;
    }

    _isGettingStronger = strength.isStrongerThan(oldStrength);

    if (oldStrength == PasswordStrength.none &&
        strength.isStrongerThan(PasswordStrength.weak)) {
      _skip.forward(from: 0);
    }
  }

  @override
  void dispose() {
    _skip.dispose();
    super.dispose();
  }

  @override
  Widget build(BuildContext context) {
    final strength = widget.strength;
    final isNone = strength == PasswordStrength.none;

    final label = _Label(key: ValueKey(strength), strength: strength);

    final horizontalDirection = isNone ? 1.0 : -1.0;
    final verticalOffset = Offset(
      0,
      _isGettingStronger ? -_verticalDy : _verticalDy,
    );

    return SlideFadeSwitcher(
      enter: SlideFadeMotion(
        offset: Offset(95.5 * horizontalDirection, 0),
        duration: const Duration(milliseconds: 320),
        curve: const Cubic(0.175, 0.885, 0.32, 1.1),
        opacityCurve: const Interval(0, 285 / 320, curve: Curves.ease),
      ),
      exit: SlideFadeMotion(
        offset: Offset(-52.5 * horizontalDirection, 0),
        duration: const Duration(milliseconds: 215),
        curve: Curves.ease,
      ),
      child: isNone
          ? label
          : TranslateTransition(
              key: const ValueKey('strengths'),
              offset: _skipOffset,
              child: SlideFadeSwitcher(
                enter: SlideFadeMotion(
                  offset: verticalOffset,
                  duration: _verticalDuration,
                  curve: _verticalCurve,
                ),
                exit: SlideFadeMotion(
                  offset: -verticalOffset,
                  duration: _verticalDuration,
                  curve: _verticalCurve,
                ),
                child: label,
              ),
            ),
    );
  }
}

class _Label extends StatelessWidget {
  const _Label({
    required this.strength,
    super.key,
  });

  final PasswordStrength strength;

  @override
  Widget build(BuildContext context) {
    final (text, color) = switch (strength) {
      PasswordStrength.none => ('Password Strength', AppColors.textMuted),
      PasswordStrength.weak => ('Weak Password', AppColors.strengthWeak),
      PasswordStrength.moderate => (
        'Moderate Password',
        AppColors.strengthModerate,
      ),
      PasswordStrength.strong => ('Strong Password', AppColors.strengthStrong),
    };

    return Text(
      text,
      softWrap: false,
      style: AppTextStyles.strength.copyWith(color: color),
    );
  }
}

class _LeftFade extends StatelessWidget {
  const _LeftFade({required this.color});

  final Color color;

  @override
  Widget build(BuildContext context) {
    return DecoratedBox(
      decoration: BoxDecoration(
        gradient: LinearGradient(
          colors: [color, color.withValues(alpha: 0)],
        ),
      ),
    );
  }
}
