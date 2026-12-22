import 'package:material_ui/material_ui.dart';
import 'package:responsive_sizer/responsive_sizer.dart';
import 'package:shri_siddhivinayak_temple_app/constants/my_colors.dart';

class SecondaryButton extends StatefulWidget {
  final String title;
  final VoidCallback onPressed;
  const SecondaryButton({
    super.key,
    required this.title,
    required this.onPressed,
  });

  @override
  State<SecondaryButton> createState() => _SecondaryButtonState();
}

class _SecondaryButtonState extends State<SecondaryButton> {
  @override
  Widget build(BuildContext context) {
    return SizedBox(
      width: 100.w,
      height: 6.h,
      child: OutlinedButton(
        style: OutlinedButton.styleFrom(
          backgroundColor: Colors.white,
          foregroundColor: MyColors.primary,
          side: BorderSide(color: MyColors.primary),
          shape: RoundedRectangleBorder(
            borderRadius: BorderRadius.circular(50),
          ),
        ),
        onPressed: widget.onPressed,
        child: Text(widget.title),
      ),
    );
  }
}
