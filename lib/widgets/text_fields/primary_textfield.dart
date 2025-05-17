import 'package:flutter/material.dart';

class PrimaryTextfield extends StatefulWidget {
  final TextEditingController controller;
  final String? hintText;
  final String? labelText;
  final String? errorText;
  final bool isPassword;
  final bool isEmail;
  const PrimaryTextfield({
    super.key,
    required this.controller,
    this.hintText,
    this.labelText,
    this.errorText,
    this.isPassword = false,
    this.isEmail = false,
  });

  @override
  State<PrimaryTextfield> createState() => _PrimaryTextfieldState();
}

class _PrimaryTextfieldState extends State<PrimaryTextfield> {
  @override
  Widget build(BuildContext context) {
    return TextFormField(
      controller: widget.controller,
      decoration: InputDecoration(
        hintText: widget.hintText,
        labelText: widget.labelText,
      ),
    );
  }
}
