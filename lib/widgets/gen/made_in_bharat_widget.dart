import 'package:material_ui/material_ui.dart';
import 'package:responsive_sizer/responsive_sizer.dart';
import 'package:shri_siddhivinayak_temple_app/constants/font_type.dart';

class MadeInBharatWidget extends StatelessWidget {
  const MadeInBharatWidget({super.key});

  @override
  Widget build(BuildContext context) {
    return SafeArea(
      bottom: true,
      top: false,
      left: false,
      right: false,
      child: Row(
        mainAxisAlignment: MainAxisAlignment.center,
        crossAxisAlignment: CrossAxisAlignment.center,
        children: [
          Image.asset(
            'assets/indian_flag.png',
            fit: BoxFit.contain,
            height: 1.4.h,
          ),
          SizedBox(width: 1.w),
          Text(
            'Made in Bharat',
            style: TextStyle(
              fontSize: 14.sp,
              fontFamily: FontType.tiroDevanagariMarathi.fontFamily,
              fontWeight: FontWeight.w500,
            ),
          ),
        ],
      ),
    );
  }
}
