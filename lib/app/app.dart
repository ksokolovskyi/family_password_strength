import 'package:family_password_strength/set_password/set_password.dart';
import 'package:family_password_strength/theme/theme.dart';
import 'package:flutter/cupertino.dart' show CupertinoThemeData;
import 'package:flutter/material.dart';

class App extends StatelessWidget {
  const App({super.key});

  @override
  Widget build(BuildContext context) {
    return MaterialApp(
      title: 'Family Password Strength',
      debugShowCheckedModeBanner: false,
      theme: ThemeData(
        colorScheme: const ColorScheme.light(primary: AppColors.accent),
        scaffoldBackgroundColor: AppColors.background,
        fontFamily: AppTextStyles.fontFamily,
        textSelectionTheme: TextSelectionThemeData(
          cursorColor: AppColors.accent,
          selectionColor: AppColors.accent.withValues(alpha: 0.3),
          selectionHandleColor: AppColors.accent,
        ),
        cupertinoOverrideTheme: const CupertinoThemeData(
          primaryColor: AppColors.accent,
        ),
      ),
      home: const SetPasswordScreen(),
    );
  }
}
