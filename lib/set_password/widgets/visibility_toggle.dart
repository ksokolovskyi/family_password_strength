import 'package:family_password_strength/set_password/widgets/visibility_icon.dart';
import 'package:family_password_strength/widgets/on_tap_scaler.dart';
import 'package:flutter/widgets.dart';

class VisibilityToggle extends StatelessWidget {
  const VisibilityToggle({
    required this.isVisible,
    required this.onTap,
    super.key,
  });

  final bool isVisible;

  final VoidCallback onTap;

  @override
  Widget build(BuildContext context) {
    return TextFieldTapRegion(
      child: Semantics(
        button: true,
        label: isVisible ? 'Hide password' : 'Show password',
        child: OnTapScaler(
          onTap: onTap,
          child: VisibilityIcon(isCrossed: isVisible),
        ),
      ),
    );
  }
}
