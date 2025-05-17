import 'package:flutter/material.dart';
import 'package:get/get.dart';
import 'package:shri_siddhivinayak_temple_app/controllers/auth/log_in_controller.dart';
import 'package:shri_siddhivinayak_temple_app/router/routers.dart';
import 'package:shri_siddhivinayak_temple_app/widgets/buttons/primary_button.dart';
import 'package:shri_siddhivinayak_temple_app/widgets/text_fields/primary_textfield.dart';

class LogInScreen extends StatefulWidget {
  const LogInScreen({super.key});

  @override
  State<LogInScreen> createState() => _LogInScreenState();
}

class _LogInScreenState extends State<LogInScreen> {
  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(title: const Text('Log In')),
      body: GetBuilder<LogInController>(
        init: LogInController(),
        builder:
            (controller) => SingleChildScrollView(
              padding: const EdgeInsets.all(16),
              child: Column(
                children: [
                  const SizedBox(height: 50),
                  PrimaryTextfield(
                    controller: controller.phoneNumberController,
                    hintText: 'Phone Number',
                    labelText: 'Phone Number',
                    errorText: 'Phone Number is required',
                  ),
                  const SizedBox(height: 20),
                  PrimaryButton(title: 'Log In', onPressed: () {}),
                  const SizedBox(height: 20),
                  Text('Don\'t have an account?'),
                  const SizedBox(height: 10),
                  TextButton(
                    onPressed: () => Get.toNamed(AppRoutes.signUp),
                    child: const Text('Sign Up'),
                  ),
                ],
              ),
            ),
      ),
    );
  }
}
