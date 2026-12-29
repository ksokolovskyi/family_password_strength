enum PasswordStrength {
  none,
  weak,
  moderate,
  strong;

  /// Whether the password is good enough to continue with.
  bool get isSufficient => index >= moderate.index;

  bool isStrongerThan(PasswordStrength other) => index > other.index;
}

abstract final class PasswordStrengthChecker {
  static final _lowercase = RegExp('[a-z]');
  static final _uppercase = RegExp('[A-Z]');
  static final _number = RegExp('[0-9]');
  static final _special = RegExp('[^A-Za-z0-9]');

  static PasswordStrength check(String password) {
    if (password.isEmpty) {
      return PasswordStrength.none;
    }

    // Unlike the string's length, counts most emojis as a single character.
    final length = password.runes.length;

    final score = [
      length >= 8,
      length >= 12,
      _lowercase.hasMatch(password),
      _uppercase.hasMatch(password),
      _number.hasMatch(password),
      _special.hasMatch(password),
    ].where((isMet) => isMet).length;

    return switch (score) {
      < 3 => PasswordStrength.weak,
      < 5 => PasswordStrength.moderate,
      _ => PasswordStrength.strong,
    };
  }
}
