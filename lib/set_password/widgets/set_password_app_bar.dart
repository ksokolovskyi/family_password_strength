import 'package:family_password_strength/theme/theme.dart';
import 'package:family_password_strength/widgets/app_icon.dart';
import 'package:family_password_strength/widgets/on_tap_scaler.dart';
import 'package:flutter/widgets.dart';

class SetPasswordAppBar extends StatelessWidget {
  const SetPasswordAppBar({super.key});

  @override
  Widget build(BuildContext context) {
    return const SizedBox(
      height: 52,
      child: Padding(
        padding: EdgeInsets.symmetric(horizontal: 26),
        child: Row(
          mainAxisAlignment: MainAxisAlignment.spaceBetween,
          children: [
            _IconButton(asset: 'assets/images/chevron-left.svg', label: 'Back'),
            Padding(
              padding: EdgeInsets.only(top: 2),
              child: _Steps(),
            ),
            _IconButton(asset: 'assets/images/help.svg', label: 'Help'),
          ],
        ),
      ),
    );
  }
}

class _IconButton extends StatelessWidget {
  const _IconButton({
    required this.asset,
    required this.label,
  });

  final String asset;

  final String label;

  @override
  Widget build(BuildContext context) {
    return Semantics(
      button: true,
      label: label,
      child: OnTapScaler(
        onTap: () {},
        child: AppIcon(asset: asset, color: AppColors.iconDefault),
      ),
    );
  }
}

class _Steps extends StatelessWidget {
  const _Steps();

  @override
  Widget build(BuildContext context) {
    return Row(
      mainAxisSize: MainAxisSize.min,
      spacing: 4,
      children: [
        for (var step = 0; step < 5; step++) _Step(isCurrent: step == 2),
      ],
    );
  }
}

class _Step extends StatelessWidget {
  const _Step({required this.isCurrent});

  final bool isCurrent;

  @override
  Widget build(BuildContext context) {
    return SizedBox(
      width: isCurrent ? 32 : 16,
      height: 3,
      child: DecoratedBox(
        decoration: ShapeDecoration(
          color: isCurrent ? AppColors.accent : AppColors.stepInactive,
          shape: const StadiumBorder(),
        ),
      ),
    );
  }
}
