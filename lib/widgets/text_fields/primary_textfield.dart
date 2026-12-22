import 'package:material_ui/material_ui.dart';
import 'package:shri_siddhivinayak_temple_app/constants/font_type.dart';
import 'package:shri_siddhivinayak_temple_app/constants/my_colors.dart';

class PrimaryTextfield extends StatefulWidget {
  final TextEditingController controller;
  final IconData? prefixIcon;
  final String? hintText;
  final String? labelText;
  final String? errorText;
  final bool isPassword;
  final bool isEmail;
  final bool readOnly;
  final String? Function(String?)? validator;
  const PrimaryTextfield({
    super.key,
    required this.controller,
    this.hintText,
    this.labelText,
    this.errorText,
    this.isPassword = false,
    this.isEmail = false,
    this.prefixIcon,
    this.validator,
    this.readOnly = false,
  });

  @override
  State<PrimaryTextfield> createState() => _PrimaryTextfieldState();
}

class _PrimaryTextfieldState extends State<PrimaryTextfield> {
  @override
  Widget build(BuildContext context) {
    return TextFormField(
      controller: widget.controller,
      validator: widget.validator,
      readOnly: widget.readOnly,
      keyboardType:
          widget.isEmail ? TextInputType.emailAddress : TextInputType.phone,
      obscureText: widget.isPassword,
      decoration: InputDecoration(
        labelText: widget.labelText,
        fillColor: Colors.white,
        labelStyle: TextStyle(
          color: Colors.black,
          fontWeight: FontWeight.w600,
          fontFamily: FontType.mukta.fontFamily,
        ),
        hintText: widget.hintText,
        hintStyle: TextStyle(
          color: Colors.grey[400],
          fontWeight: FontWeight.w400,
          fontFamily: FontType.mukta.fontFamily,
        ),

        prefixIcon:
            widget.prefixIcon != null
                ? Icon(widget.prefixIcon, color: MyColors.primary)
                : null,
        enabledBorder: OutlineInputBorder(
          borderRadius: BorderRadius.circular(12),
          borderSide: BorderSide(color: Colors.grey.shade300, width: 1),
        ),
        border: OutlineInputBorder(
          borderRadius: BorderRadius.circular(12),
          borderSide: BorderSide(color: Colors.grey.shade300, width: 1),
        ),
        errorBorder: OutlineInputBorder(
          borderRadius: BorderRadius.circular(12),
          borderSide: BorderSide(color: Colors.red, width: 1),
        ),
        disabledBorder: OutlineInputBorder(
          borderRadius: BorderRadius.circular(12),
          borderSide: BorderSide(color: Colors.grey.shade300, width: 1),
        ),
        focusedBorder: OutlineInputBorder(
          borderRadius: BorderRadius.circular(12),
          borderSide: BorderSide(
            color: MyColors.primary, // highlight color when focused
            width: 1.5,
          ),
        ),
        errorText: widget.errorText,

        floatingLabelBehavior: FloatingLabelBehavior.always,
        contentPadding: EdgeInsets.symmetric(vertical: 18, horizontal: 12),
      ),
    );
  }
}
