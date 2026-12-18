import 'package:material_ui/material_ui.dart';

abstract final class StralloColors {
  static const bg = Color(0xFF171717);
  static const surface = Color(0xFF202020);
  static const surfaceLight = Color(0xFF292929);
  static const ink = Color(0xFFF7F4EF);
  static const muted = Color(0xFFA7A29B);
  static const mutedDark = Color(0xFF77736F);
  static const line = Color(0x1AFFFFFF);
  static const orange = Color(0xFFFF8600);
  static const orangeLight = Color(0xFFFFB15B);
  static const purple = Color(0xFF9B7CFF);
  static const blue = Color(0xFF6CA7FF);
  static const green = Color(0xFF7BCF9D);
  static const error = Color(0xFFFF6B6B);

  static const lightSurface = Color(0xFFFFFFFF);
  static const lightContainer = Color(0xFFEFEBE4);
  static const lightMuted = Color(0xFF5F5A54);
  static const lightLine = Color(0x1A000000);
  static const lightPrimary = Color(0xFFA84F00);
  static const lightPurple = Color(0xFF5F43D0);
  static const lightBlue = Color(0xFF2563C4);
  static const lightGreen = Color(0xFF247A4D);
  static const lightError = Color(0xFFC93A3A);
}

abstract final class StralloSpacing {
  static const small = 4.0;
  static const compact = 8.0;
  static const medium = 12.0;
  static const regular = 16.0;
  static const large = 24.0;
  static const extraLarge = 32.0;
}

abstract final class StralloShape {
  static const fieldRadius = 8.0;
  static const cardRadius = 12.0;
  static const sheetRadius = 16.0;
  static const borderWidth = 1.0;
  static const elevation = 0.0;
}

abstract final class StralloMotion {
  static const navigation = Duration(milliseconds: 200);
}
