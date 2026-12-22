import 'package:material_ui/material_ui.dart';
import 'package:pinput/pinput.dart';
import 'package:responsive_sizer/responsive_sizer.dart';

class OtpTextfield extends StatefulWidget {
  final Function(String)? onCompleted;
  final Function(String)? onChanged;
  final TextEditingController? controller;
  final bool enabled;
  final bool autofocus;

  const OtpTextfield({
    super.key,
    this.onCompleted,
    this.onChanged,
    this.controller,
    this.enabled = true,
    this.autofocus = false,
  });

  @override
  State<OtpTextfield> createState() => _OtpTextfieldState();
}

class _OtpTextfieldState extends State<OtpTextfield> {
  late final TextEditingController _controller;
  final _pinTheme = PinTheme(
    width: 6.h,
    height: 6.h,
    textStyle: const TextStyle(fontSize: 20, fontWeight: FontWeight.w600),
    // margin: EdgeInsets.symmetric(horizontal: 1.w),
    decoration: BoxDecoration(
      color: Colors.white,
      borderRadius: BorderRadius.circular(8),
      border: Border.all(color: Colors.grey.shade300),
      boxShadow: [
        BoxShadow(
          color: Colors.grey.shade200,
          blurRadius: 4,
          offset: const Offset(0, 2),
        ),
      ],
    ),
  );

  @override
  void initState() {
    super.initState();
    _controller = widget.controller ?? TextEditingController();
  }

  @override
  void dispose() {
    if (widget.controller == null) {
      _controller.dispose();
    }
    super.dispose();
  }

  @override
  Widget build(BuildContext context) {
    return Pinput(
      length: 6,

      controller: _controller,
      enabled: widget.enabled,
      autofocus: widget.autofocus,
      onCompleted: widget.onCompleted,
      onChanged: widget.onChanged,
      defaultPinTheme: _pinTheme,
      focusedPinTheme: _pinTheme.copyWith(
        decoration: _pinTheme.decoration!.copyWith(
          border: Border.all(color: Theme.of(context).primaryColor),
        ),
      ),
      submittedPinTheme: _pinTheme.copyWith(
        decoration: _pinTheme.decoration!.copyWith(
          border: Border.all(color: Theme.of(context).primaryColor),
        ),
      ),
      errorPinTheme: _pinTheme.copyWith(
        decoration: _pinTheme.decoration!.copyWith(
          border: Border.all(color: Colors.red),
        ),
      ),
      pinputAutovalidateMode: PinputAutovalidateMode.onSubmit,
      showCursor: true,
    );
  }
}
