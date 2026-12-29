import 'package:family_password_strength/set_password/models/models.dart';
import 'package:family_password_strength/set_password/widgets/strength_indicator/strength_bars.dart';
import 'package:family_password_strength/set_password/widgets/strength_indicator/strength_label.dart';
import 'package:family_password_strength/theme/theme.dart';
import 'package:flutter/widgets.dart';

class PasswordStrengthIndicator extends StatelessWidget {
  const PasswordStrengthIndicator({
    required this.strength,
    this.backgroundColor = AppColors.background,
    super.key,
  });

  final PasswordStrength strength;

  /// The color behind the indicator, which the label fades into on the left.
  final Color backgroundColor;

  @override
  Widget build(BuildContext context) {
    return RepaintBoundary(
      child: Row(
        children: [
          StrengthBars(strength: strength),
          Flexible(
            child: StrengthLabel(
              strength: strength,
              backgroundColor: backgroundColor,
            ),
          ),
        ],
      ),
    );
  }
}
