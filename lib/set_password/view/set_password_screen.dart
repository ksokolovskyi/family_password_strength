import 'dart:math' as math;

import 'package:family_password_strength/set_password/models/models.dart';
import 'package:family_password_strength/set_password/widgets/continue_button.dart';
import 'package:family_password_strength/set_password/widgets/password_field.dart';
import 'package:family_password_strength/set_password/widgets/set_password_app_bar.dart';
import 'package:family_password_strength/set_password/widgets/strength_indicator/password_strength_indicator.dart';
import 'package:family_password_strength/theme/theme.dart';
import 'package:flutter/foundation.dart';
import 'package:flutter/material.dart';

class SetPasswordScreen extends StatefulWidget {
  const SetPasswordScreen({super.key});

  @override
  State<SetPasswordScreen> createState() => _SetPasswordScreenState();
}

class _SetPasswordScreenState extends State<SetPasswordScreen> {
  final _strength = ValueNotifier<PasswordStrength>(PasswordStrength.none);

  @override
  void dispose() {
    _strength.dispose();
    super.dispose();
  }

  void _onPasswordChanged(String password) {
    _strength.value = PasswordStrengthChecker.check(password);
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: AppColors.background,
      body: SafeArea(
        bottom: false,
        child: Column(
          children: [
            const SetPasswordAppBar(),
            Expanded(
              child: _Form(
                strength: _strength,
                onPasswordChanged: _onPasswordChanged,
              ),
            ),
            _BottomBar(strength: _strength),
          ],
        ),
      ),
    );
  }
}

class _Form extends StatelessWidget {
  const _Form({
    required this.strength,
    required this.onPasswordChanged,
  });

  final ValueListenable<PasswordStrength> strength;

  final ValueChanged<String> onPasswordChanged;

  @override
  Widget build(BuildContext context) {
    return SingleChildScrollView(
      padding: const EdgeInsets.fromLTRB(48, 45, 46, 16),
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          Text(
            'Set Password',
            style: AppTextStyles.title.copyWith(color: AppColors.textDefault),
          ),
          const SizedBox(height: 12),
          Text(
            'Choose a password.',
            style: AppTextStyles.subtitle.copyWith(color: AppColors.textMuted),
          ),
          const SizedBox(height: 26.5),
          PasswordField(onChanged: onPasswordChanged),
          const SizedBox(height: 8.5),
          ValueListenableBuilder(
            valueListenable: strength,
            builder: (context, strength, _) {
              return PasswordStrengthIndicator(strength: strength);
            },
          ),
          const SizedBox(height: 1.5),
          Text(
            'Strong passwords are often 10 characters or more and include a '
            'special character and a number.',
            style: AppTextStyles.hint.copyWith(color: AppColors.textMuted),
          ),
        ],
      ),
    );
  }
}

class _BottomBar extends StatelessWidget {
  const _BottomBar({required this.strength});

  final ValueListenable<PasswordStrength> strength;

  @override
  Widget build(BuildContext context) {
    final safeBottom = MediaQuery.paddingOf(context).bottom;

    return Padding(
      padding: EdgeInsets.fromLTRB(40, 0, 40, math.max(24, safeBottom + 8)),
      child: ValueListenableBuilder(
        valueListenable: strength,
        builder: (context, strength, _) {
          return ContinueButton(
            isEnabled: strength.isSufficient,
            onTap: () {},
          );
        },
      ),
    );
  }
}
