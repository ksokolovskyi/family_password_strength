import 'package:family_password_strength/theme/theme.dart';
import 'package:family_password_strength/widgets/on_tap_scaler.dart';
import 'package:flutter/material.dart';

class ContinueButton extends StatelessWidget {
  const ContinueButton({
    required this.isEnabled,
    required this.onTap,
    super.key,
  });

  final bool isEnabled;

  final VoidCallback onTap;

  @override
  Widget build(BuildContext context) {
    return Semantics(
      button: true,
      enabled: isEnabled,
      child: IgnorePointer(
        ignoring: !isEnabled,
        child: OnTapScaler(
          onTap: onTap,
          child: AnimatedContainer(
            duration: const Duration(milliseconds: 200),
            curve: Curves.easeInOutQuad,
            width: double.infinity,
            height: 48,
            decoration: ShapeDecoration(
              color: isEnabled ? AppColors.accent : AppColors.accentDisabled,
              shape: const StadiumBorder(),
            ),
            alignment: Alignment.center,
            child: Text(
              'Continue',
              style: AppTextStyles.button.copyWith(color: Colors.white),
            ),
          ),
        ),
      ),
    );
  }
}
