import 'package:material_ui/material_ui.dart';
import 'package:responsive_sizer/responsive_sizer.dart';
import 'package:shri_siddhivinayak_temple_app/constants/font_type.dart';
import 'package:shri_siddhivinayak_temple_app/constants/my_colors.dart';

class MyTextStyle {
  // Display Styles
  static TextStyle displayLarge = TextStyle(
    fontFamily: FontType.mukta.fontFamily,
    fontSize: 32.sp,
    fontWeight: FontWeight.bold,
    color: Colors.black,
    height: 1.2,
  );

  static TextStyle displayMedium = TextStyle(
    fontFamily: FontType.mukta.fontFamily,
    fontSize: 28.sp,
    fontWeight: FontWeight.bold,
    color: Colors.black,
    height: 1.2,
  );

  static TextStyle displaySmall = TextStyle(
    fontFamily: FontType.mukta.fontFamily,
    fontSize: 24.sp,
    fontWeight: FontWeight.bold,
    color: Colors.black,
    height: 1.2,
  );

  // Headline Styles
  static TextStyle headlineLarge = TextStyle(
    fontFamily: FontType.mukta.fontFamily,
    fontSize: 22.sp,
    fontWeight: FontWeight.w600,
    color: Colors.black,
    height: 1.3,
  );

  static TextStyle headlineMedium = TextStyle(
    fontFamily: FontType.mukta.fontFamily,
    fontSize: 20.sp,
    fontWeight: FontWeight.w600,
    color: Colors.black,
    height: 1.3,
  );

  static TextStyle headlineSmall = TextStyle(
    fontFamily: FontType.mukta.fontFamily,
    fontSize: 18.sp,
    fontWeight: FontWeight.w600,
    color: Colors.black,
    height: 1.3,
  );

  // Title Styles
  static TextStyle titleLarge = TextStyle(
    fontFamily: FontType.mukta.fontFamily,
    fontSize: 16.sp,
    fontWeight: FontWeight.w600,
    color: Colors.black,
    height: 1.4,
  );

  static TextStyle titleMedium = TextStyle(
    fontFamily: FontType.mukta.fontFamily,
    fontSize: 14.sp,
    fontWeight: FontWeight.w500,
    color: Colors.black,
    height: 1.4,
  );

  static TextStyle titleSmall = TextStyle(
    fontFamily: FontType.mukta.fontFamily,
    fontSize: 12.sp,
    fontWeight: FontWeight.w500,
    color: Colors.black,
    height: 1.4,
  );

  // Body Styles
  static TextStyle bodyLarge = TextStyle(
    fontFamily: FontType.mukta.fontFamily,
    fontSize: 16.sp,
    fontWeight: FontWeight.normal,
    color: Colors.black87,
    height: 1.5,
  );

  static TextStyle bodyMedium = TextStyle(
    fontFamily: FontType.mukta.fontFamily,
    fontSize: 14.sp,
    fontWeight: FontWeight.normal,
    color: Colors.black87,
    height: 1.5,
  );

  static TextStyle bodySmall = TextStyle(
    fontFamily: FontType.mukta.fontFamily,
    fontSize: 12.sp,
    fontWeight: FontWeight.normal,
    color: Colors.black87,
    height: 1.5,
  );

  // Label Styles
  static TextStyle labelLarge = TextStyle(
    fontFamily: FontType.mukta.fontFamily,
    fontSize: 14.sp,
    fontWeight: FontWeight.w500,
    color: Colors.black87,
    height: 1.4,
  );

  static TextStyle labelMedium = TextStyle(
    fontFamily: FontType.mukta.fontFamily,
    fontSize: 12.sp,
    fontWeight: FontWeight.w500,
    color: Colors.black87,
    height: 1.4,
  );

  static TextStyle labelSmall = TextStyle(
    fontFamily: FontType.mukta.fontFamily,
    fontSize: 10.sp,
    fontWeight: FontWeight.w500,
    color: Colors.black87,
    height: 1.4,
  );

  // Custom Styles
  static TextStyle buttonText = TextStyle(
    fontFamily: FontType.mukta.fontFamily,
    fontSize: 16.sp,
    fontWeight: FontWeight.w600,
    color: Colors.white,
    height: 1.4,
  );

  static TextStyle inputText = TextStyle(
    fontFamily: FontType.mukta.fontFamily,
    fontSize: 14.sp,
    fontWeight: FontWeight.normal,
    color: Colors.black87,
    height: 1.4,
  );

  static TextStyle inputLabel = TextStyle(
    fontFamily: FontType.mukta.fontFamily,
    fontSize: 14.sp,
    fontWeight: FontWeight.w500,
    color: Colors.black87,
    height: 1.4,
  );

  static TextStyle inputHint = TextStyle(
    fontFamily: FontType.mukta.fontFamily,
    fontSize: 14.sp,
    fontWeight: FontWeight.normal,
    color: Colors.grey[600],
    height: 1.4,
  );

  static TextStyle errorText = TextStyle(
    fontFamily: FontType.mukta.fontFamily,
    fontSize: 12.sp,
    fontWeight: FontWeight.normal,
    color: Colors.red,
    height: 1.4,
  );

  // Link Style
  static TextStyle link = TextStyle(
    fontFamily: FontType.mukta.fontFamily,
    fontSize: 14.sp,
    fontWeight: FontWeight.w500,
    color: MyColors.primary,
    height: 1.4,
    decoration: TextDecoration.underline,
  );

  // Helper method to get text theme
  static TextTheme get textTheme => TextTheme(
    displayLarge: displayLarge,
    displayMedium: displayMedium,
    displaySmall: displaySmall,
    headlineLarge: headlineLarge,
    headlineMedium: headlineMedium,
    headlineSmall: headlineSmall,
    titleLarge: titleLarge,
    titleMedium: titleMedium,
    titleSmall: titleSmall,
    bodyLarge: bodyLarge,
    bodyMedium: bodyMedium,
    bodySmall: bodySmall,
    labelLarge: labelLarge,
    labelMedium: labelMedium,
    labelSmall: labelSmall,
  );
}
