import 'package:material_ui/material_ui.dart';
import 'package:responsive_sizer/responsive_sizer.dart';
import 'package:shri_siddhivinayak_temple_app/constants/font_type.dart';

class MyToggle extends StatelessWidget {
  final bool isLogin;
  final String leftValueString;
  final String rightValueString;
  final ValueChanged<bool> onToggle;

  const MyToggle({
    required this.isLogin,
    required this.onToggle,
    required this.leftValueString,
    required this.rightValueString,
    super.key,
  });

  @override
  Widget build(BuildContext context) {
    return Container(
      width: 80.w,
      height: 6.h,
      decoration: BoxDecoration(
        color: Colors.grey[200],
        borderRadius: BorderRadius.circular(30),
      ),
      child: Stack(
        children: [
          AnimatedAlign(
            alignment: isLogin ? Alignment.centerLeft : Alignment.centerRight,
            duration: Duration(milliseconds: 250),
            curve: Curves.ease,
            child: Container(
              width: 40.w,
              height: 6.h,
              decoration: BoxDecoration(
                color: Colors.white,
                borderRadius: BorderRadius.circular(30),
                boxShadow: [
                  BoxShadow(
                    color: Colors.black12,
                    blurRadius: 4,
                    offset: Offset(0, 2),
                  ),
                ],
              ),
            ),
          ),
          Row(
            children: [
              Expanded(
                child: GestureDetector(
                  onTap: () => onToggle(true),
                  child: Center(
                    child: AnimatedScale(
                      scale: isLogin ? 1.1 : 1.0,
                      duration: Duration(milliseconds: 200),
                      curve: Curves.ease,
                      child: Text(
                        leftValueString,
                        style: TextStyle(
                          color: isLogin ? Colors.black : Colors.grey,
                          fontWeight: FontWeight.w600,
                          fontSize: 16.sp,
                          fontFamily: FontType.mukta.fontFamily,
                        ),
                      ),
                    ),
                  ),
                ),
              ),
              Expanded(
                child: GestureDetector(
                  onTap: () => onToggle(false),
                  child: Center(
                    child: AnimatedScale(
                      scale: !isLogin ? 1.1 : 1.0,
                      duration: Duration(milliseconds: 200),
                      curve: Curves.ease,
                      child: Text(
                        rightValueString,
                        style: TextStyle(
                          color: !isLogin ? Colors.black : Colors.grey,
                          fontWeight: FontWeight.w600,
                          fontSize: 16.sp,
                          fontFamily: FontType.mukta.fontFamily,
                        ),
                      ),
                    ),
                  ),
                ),
              ),
            ],
          ),
        ],
      ),
    );
  }
}
