import 'package:flutter/widgets.dart';

/// Like [SlideTransition], but the [offset] is in logical pixels instead of a
/// fraction of the child's size.
class TranslateTransition extends AnimatedWidget {
  const TranslateTransition({
    required Animation<Offset> offset,
    required this.child,
    super.key,
  }) : super(listenable: offset);

  final Widget child;

  Animation<Offset> get offset => listenable as Animation<Offset>;

  @override
  Widget build(BuildContext context) {
    return Transform.translate(offset: offset.value, child: child);
  }
}
