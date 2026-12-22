import 'package:material_ui/material_ui.dart';
import 'package:get/get.dart';
import 'package:shri_siddhivinayak_temple_app/controllers/auth/sign_up_controller.dart';
import 'package:shri_siddhivinayak_temple_app/router/routers.dart';
import 'package:shri_siddhivinayak_temple_app/widgets/buttons/primary_button.dart';
import 'package:shri_siddhivinayak_temple_app/widgets/text_fields/primary_textfield.dart';

class SignUpScreen extends StatefulWidget {
  const SignUpScreen({super.key});

  @override
  State<SignUpScreen> createState() => _SignUpScreenState();
}

class _SignUpScreenState extends State<SignUpScreen> {
  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(title: const Text('Sign Up')),
      body: GetBuilder<SignUpController>(
        init: SignUpController(),
        builder: (controller) {
          return SingleChildScrollView(
            child: Column(
              children: [
                PrimaryTextfield(
                  controller: controller.firstNameController,
                  hintText: 'First Name',
                  labelText: 'First Name',
                ),
                PrimaryTextfield(
                  controller: controller.lastNameController,
                  hintText: 'Last Name',
                  labelText: 'Last Name',
                ),
                PrimaryTextfield(
                  controller: controller.phoneNumberController,
                  hintText: 'Phone Number',
                  labelText: 'Phone Number',
                ),
                const SizedBox(height: 20),
                PrimaryButton(
                  title: 'Sign Up',
                  onPressed: () => Get.toNamed(AppRoutes.createAddress),
                ),
              ],
            ),
          );
        },
      ),
    );
  }
}
