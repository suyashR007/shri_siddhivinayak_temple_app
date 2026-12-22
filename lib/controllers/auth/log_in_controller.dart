import 'package:material_ui/material_ui.dart';
import 'package:get/get.dart';
import 'dart:async';

class LogInController extends GetxController {
  final TextEditingController phoneNumberController = TextEditingController();
  final TextEditingController firstNameController = TextEditingController();
  final TextEditingController lastNameController = TextEditingController();
  final TextEditingController otpController = TextEditingController();
  bool _isLogin = true;
  bool _loginOtpSent = false;
  bool _signUpOtpSent = false;
  Timer? _loginTimer;
  Timer? _signupTimer;
  int _loginRemainingSeconds = 5;
  int _signupRemainingSeconds = 5;

  bool get isLogin => _isLogin;
  bool get loginOtpSent => _loginOtpSent;
  bool get signUpOtpSent => _signUpOtpSent;
  bool get isLoginTimerExpired => _loginRemainingSeconds == 0;
  bool get isSignupTimerExpired => _signupRemainingSeconds == 0;

  String get loginRemainingTime {
    int minutes = _loginRemainingSeconds ~/ 60;
    int seconds = _loginRemainingSeconds % 60;
    return '${minutes.toString().padLeft(2, '0')}:${seconds.toString().padLeft(2, '0')}';
  }

  String get signupRemainingTime {
    int minutes = _signupRemainingSeconds ~/ 60;
    int seconds = _signupRemainingSeconds % 60;
    return '${minutes.toString().padLeft(2, '0')}:${seconds.toString().padLeft(2, '0')}';
  }

  set loginOtpSent(bool value) {
    _loginOtpSent = value;
    if (value) {
      startLoginTimer();
    } else {
      stopLoginTimer();
    }
    update();
  }

  set signUpOtpSent(bool value) {
    _signUpOtpSent = value;
    if (value) {
      startSignupTimer();
    } else {
      stopSignupTimer();
    }
    update();
  }

  void startLoginTimer() {
    _loginRemainingSeconds = 5;
    _loginTimer?.cancel();
    _loginTimer = Timer.periodic(const Duration(seconds: 1), (timer) {
      if (_loginRemainingSeconds > 0) {
        _loginRemainingSeconds--;
        update();
      }
    });
  }

  void startSignupTimer() {
    _signupRemainingSeconds = 5;
    _signupTimer?.cancel();
    _signupTimer = Timer.periodic(const Duration(seconds: 1), (timer) {
      if (_signupRemainingSeconds > 0) {
        _signupRemainingSeconds--;
        update();
      }
    });
  }

  void stopLoginTimer() {
    _loginTimer?.cancel();
    _loginTimer = null;
    _loginRemainingSeconds = 5;
    update();
  }

  void stopSignupTimer() {
    _signupTimer?.cancel();
    _signupTimer = null;
    _signupRemainingSeconds = 5;
    update();
  }

  @override
  void onClose() {
    _loginTimer?.cancel();
    _signupTimer?.cancel();
    super.onClose();
  }

  set isLogin(bool value) {
    _isLogin = value;
    update();
  }
}
