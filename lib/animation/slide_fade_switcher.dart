import 'package:family_password_strength/animation/translate_transition.dart';
import 'package:flutter/widgets.dart';

/// How a child of [SlideFadeSwitcher] enters or leaves.
class SlideFadeMotion {
  const SlideFadeMotion({
    required this.offset,
    required this.duration,
    required this.curve,
    Curve? opacityCurve,
  }) : opacityCurve = opacityCurve ?? curve;

  /// Where an entering child starts, or a leaving one ends, in logical pixels.
  final Offset offset;

  final Duration duration;

  final Curve curve;

  final Curve opacityCurve;
}

/// An [AnimatedSwitcher] whose children enter and leave with their own motions.
class SlideFadeSwitcher extends StatelessWidget {
  const SlideFadeSwitcher({
    required this.enter,
    required this.exit,
    required this.child,
    super.key,
  });

  final SlideFadeMotion enter;

  final SlideFadeMotion exit;

  /// Must have a key, which tells the children apart.
  final Widget child;

  @override
  Widget build(BuildContext context) {
    final currentKey = child.key;

    return AnimatedSwitcher(
      duration: enter.duration,
      reverseDuration: exit.duration,
      layoutBuilder: (currentChild, previousChildren) {
        return Stack(
          clipBehavior: Clip.none,
          alignment: Alignment.centerLeft,
          children: [...previousChildren, ?currentChild],
        );
      },
      transitionBuilder: (child, animation) {
        final isEntering = child.key == currentKey;

        return _SlideFadeTransition(
          animation: animation,
          motion: isEntering ? enter : exit,
          isEntering: isEntering,
          child: child,
        );
      },
      child: child,
    );
  }
}

class _SlideFadeTransition extends StatelessWidget {
  const _SlideFadeTransition({
    required this.animation,
    required this.motion,
    required this.isEntering,
    required this.child,
  });

  final Animation<double> animation;

  final SlideFadeMotion motion;

  final bool isEntering;

  final Widget child;

  /// The animation of a leaving child runs backwards, so its curves have to be
  /// flipped.
  Animatable<double> _tweenFor(Curve curve) {
    return CurveTween(curve: isEntering ? curve : curve.flipped);
  }

  @override
  Widget build(BuildContext context) {
    return TranslateTransition(
      offset: animation.drive(
        Tween(
          begin: motion.offset,
          end: Offset.zero,
        ).chain(_tweenFor(motion.curve)),
      ),
      child: FadeTransition(
        opacity: animation.drive(_tweenFor(motion.opacityCurve)),
        child: child,
      ),
    );
  }
}
