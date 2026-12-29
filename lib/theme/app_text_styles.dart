import 'package:flutter/material.dart';

abstract final class AppTextStyles {
  static const fontFamily = 'Nunito';

  static const title = TextStyle(
    fontFamily: fontFamily,
    fontWeight: FontWeight.w700,
    fontSize: 26,
    height: 32 / 26,
    letterSpacing: 0,
  );

  static const subtitle = TextStyle(
    fontFamily: fontFamily,
    fontWeight: FontWeight.w600,
    fontSize: 17,
    height: 22 / 17,
    letterSpacing: 0,
  );

  static const input = TextStyle(
    fontFamily: fontFamily,
    fontWeight: FontWeight.w700,
    fontSize: 18,
    height: 24 / 18,
    letterSpacing: 0,
  );

  static const strength = TextStyle(
    fontFamily: fontFamily,
    fontWeight: FontWeight.w600,
    fontSize: 15,
    height: 18 / 15,
    letterSpacing: -0.1,
  );

  static const hint = TextStyle(
    fontFamily: fontFamily,
    fontWeight: FontWeight.w400,
    fontSize: 12.5,
    height: 16 / 12.5,
    letterSpacing: 0,
  );

  static const button = TextStyle(
    fontFamily: fontFamily,
    fontWeight: FontWeight.w700,
    fontSize: 19,
    height: 24 / 19,
    letterSpacing: 0,
  );
}
