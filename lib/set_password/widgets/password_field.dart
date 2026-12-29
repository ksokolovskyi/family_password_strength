import 'package:family_password_strength/set_password/widgets/visibility_toggle.dart';
import 'package:family_password_strength/theme/theme.dart';
import 'package:flutter/material.dart';

class PasswordField extends StatefulWidget {
  const PasswordField({
    required this.onChanged,
    super.key,
  });

  final ValueChanged<String> onChanged;

  @override
  State<PasswordField> createState() => _PasswordFieldState();
}

class _PasswordFieldState extends State<PasswordField> {
  var _isVisible = false;

  void _toggleVisibility() {
    setState(() => _isVisible = !_isVisible);
  }

  @override
  Widget build(BuildContext context) {
    return Row(
      spacing: 12,
      children: [
        Expanded(
          child: TextField(
            autofocus: true,
            obscureText: !_isVisible,
            autocorrect: false,
            enableSuggestions: false,
            textInputAction: TextInputAction.unspecified,
            onSubmitted: (_) {
              FocusScope.of(context, createDependency: false).unfocus();
            },
            onChanged: widget.onChanged,
            cursorHeight: 22,
            cursorRadius: const Radius.circular(1),
            style: AppTextStyles.input.copyWith(color: AppColors.textDefault),
            decoration: InputDecoration.collapsed(
              hintText: 'Password',
              hintStyle: AppTextStyles.input.copyWith(
                color: AppColors.textPlaceholder,
              ),
            ),
          ),
        ),
        VisibilityToggle(
          isVisible: _isVisible,
          onTap: _toggleVisibility,
        ),
      ],
    );
  }
}
