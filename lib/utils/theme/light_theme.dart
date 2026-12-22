import 'package:material_ui/material_ui.dart';
import 'package:responsive_sizer/responsive_sizer.dart';
import 'package:shri_siddhivinayak_temple_app/constants/font_type.dart';
import 'package:shri_siddhivinayak_temple_app/constants/my_colors.dart';
import 'package:shri_siddhivinayak_temple_app/utils/theme/my_text_style.dart';

final ThemeData lightThemeData = ThemeData(
  useMaterial3: true,
  brightness: Brightness.light,
  primaryColor: MyColors.primary,
  scaffoldBackgroundColor: Colors.white,
  fontFamily: FontType.mukta.fontFamily,

  // Text Theme
  textTheme: MyTextStyle.textTheme,

  // Button Theme
  elevatedButtonTheme: ElevatedButtonThemeData(
    style: ElevatedButton.styleFrom(
      backgroundColor: MyColors.primary,
      foregroundColor: Colors.white,
      textStyle: MyTextStyle.buttonText,
      padding: EdgeInsets.symmetric(horizontal: 24.sp, vertical: 12.sp),
      shape: RoundedRectangleBorder(borderRadius: BorderRadius.circular(8.sp)),
    ),
  ),

  // Input Decoration Theme
  inputDecorationTheme: InputDecorationTheme(
    filled: true,
    fillColor: Colors.grey[100],
    border: OutlineInputBorder(
      borderRadius: BorderRadius.circular(8.sp),
      borderSide: BorderSide.none,
    ),
    enabledBorder: OutlineInputBorder(
      borderRadius: BorderRadius.circular(8.sp),
      borderSide: BorderSide.none,
    ),
    focusedBorder: OutlineInputBorder(
      borderRadius: BorderRadius.circular(8.sp),
      borderSide: const BorderSide(color: MyColors.primary),
    ),
    errorBorder: OutlineInputBorder(
      borderRadius: BorderRadius.circular(8.sp),
      borderSide: const BorderSide(color: Colors.red),
    ),
    contentPadding: EdgeInsets.symmetric(horizontal: 16.sp, vertical: 16.sp),
    hintStyle: MyTextStyle.inputHint,
    labelStyle: MyTextStyle.inputLabel,
    errorStyle: MyTextStyle.errorText,
  ),
);
