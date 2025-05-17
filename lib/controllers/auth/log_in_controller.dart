import 'package:flutter/material.dart';
import 'package:get/get.dart';

class LogInController extends GetxController {
  final TextEditingController phoneNumberController = TextEditingController();
  final TextEditingController firstNameController = TextEditingController();
  final TextEditingController lastNameController = TextEditingController();
  bool _isLogin = true;

  bool get isLogin => _isLogin;

  set isLogin(bool value) {
    _isLogin = value;
    update();
  }
}
