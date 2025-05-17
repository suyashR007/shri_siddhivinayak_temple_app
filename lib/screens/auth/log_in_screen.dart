import 'package:flutter/material.dart';
import 'package:flutter_animate/flutter_animate.dart';
import 'package:get/get.dart';
import 'package:responsive_sizer/responsive_sizer.dart';
import 'package:shri_siddhivinayak_temple_app/constants/font_type.dart';
import 'package:shri_siddhivinayak_temple_app/constants/my_colors.dart';
import 'package:shri_siddhivinayak_temple_app/controllers/auth/log_in_controller.dart';
import 'package:shri_siddhivinayak_temple_app/router/routers.dart';
import 'package:shri_siddhivinayak_temple_app/widgets/buttons/primary_button.dart';
import 'package:shri_siddhivinayak_temple_app/widgets/buttons/secondary_button.dart';
import 'package:shri_siddhivinayak_temple_app/widgets/gen/made_in_bharat_widget.dart';
import 'package:shri_siddhivinayak_temple_app/widgets/gen/my_toggle.dart';
import 'package:shri_siddhivinayak_temple_app/widgets/text_fields/primary_textfield.dart';
import 'package:animated_text_kit/animated_text_kit.dart';

class LogInScreen extends StatefulWidget {
  const LogInScreen({super.key});

  @override
  State<LogInScreen> createState() => _LogInScreenState();
}

class _LogInScreenState extends State<LogInScreen> {
  @override
  Widget build(BuildContext context) {
    return Container(
      decoration: BoxDecoration(color: MyColors.primary),
      child: Scaffold(
        bottomNavigationBar: Container(
          decoration: BoxDecoration(color: Colors.white),
          child: MadeInBharatWidget(),
        ),

        backgroundColor: Colors.transparent,
        body: GetBuilder<LogInController>(
          init: LogInController(),
          builder:
              (controller) => Stack(
                children: [
                  Image.asset(
                    'assets/auth_background.png',
                    width: 100.w,
                    height: 50.h,
                    fit: BoxFit.cover,
                  ),
                  SafeArea(
                    child: Padding(
                      padding: EdgeInsets.symmetric(horizontal: 4.w),
                      child: Column(
                        crossAxisAlignment: CrossAxisAlignment.start,
                        children: [
                          SizedBox(height: 6.h),

                          Text(
                            controller.isLogin
                                ? 'Welcome!'
                                : 'Create an Account',
                            style: TextStyle(
                              color: Colors.white,
                              fontSize: 22.sp,
                              fontFamily:
                                  FontType.tiroDevanagariMarathi.fontFamily,
                            ),
                          ).animate().fadeIn(duration: 500.ms),

                          Text(
                            controller.isLogin
                                ? 'Login to Shri Siddhivinayak Devasthan'
                                : 'Please enter your details',
                            style: TextStyle(
                              color: Colors.white,
                              fontSize: 16.sp,
                              fontWeight: FontWeight.w200,
                            ),
                          ).animate().fadeIn(duration: 500.ms),
                        ],
                      ),
                    ),
                  ),
                  SingleChildScrollView(
                    child: Column(
                      children: [
                        SizedBox(height: 30.h),
                        Container(
                          width: 100.w,
                          height: 100.h,
                          decoration: BoxDecoration(
                            color: Colors.white,
                            borderRadius: BorderRadius.circular(25),
                          ),
                          padding: EdgeInsets.all(4.w),
                          child: Column(
                            children: [
                              MyToggle(
                                leftValueString: 'Login',
                                rightValueString: 'Register',
                                isLogin: controller.isLogin,
                                onToggle: (value) => controller.isLogin = value,
                              ),
                              SizedBox(height: 4.h),
                              if (controller.isLogin) ...[
                                PrimaryTextfield(
                                  controller: controller.phoneNumberController,
                                  hintText: 'Phone Number',
                                  labelText: 'Phone Number',
                                  prefixIcon: Icons.phone,
                                ).animate().fadeIn(duration: 200.ms),

                                const SizedBox(height: 20),
                                PrimaryButton(
                                  title: 'Log In',
                                  onPressed: () {},
                                ).animate().fadeIn(duration: 200.ms),
                                SizedBox(height: 2.h),
                                SecondaryButton(
                                  title: 'Skip for now',
                                  onPressed: () {},
                                ).animate().fadeIn(duration: 200.ms),
                              ] else ...[
                                PrimaryTextfield(
                                  controller: controller.firstNameController,
                                  hintText: 'First Name',
                                  labelText: 'First Name',
                                  prefixIcon: Icons.person,
                                ).animate().fadeIn(duration: 200.ms),
                                SizedBox(height: 2.h),
                                PrimaryTextfield(
                                  controller: controller.phoneNumberController,
                                  hintText: 'Last Name',
                                  labelText: 'Last Name',
                                  errorText: null,
                                  prefixIcon: Icons.person,
                                ).animate().fadeIn(duration: 200.ms),
                                SizedBox(height: 2.h),
                                PrimaryTextfield(
                                  controller: controller.phoneNumberController,
                                  hintText: 'Phone Number',
                                  labelText: 'Phone Number',
                                  prefixIcon: Icons.phone,
                                ).animate().fadeIn(duration: 200.ms),
                                SizedBox(height: 2.h),
                                PrimaryButton(
                                  title: 'Send OTP',
                                  onPressed: () {},
                                ).animate().fadeIn(duration: 200.ms),
                              ],
                            ],
                          ),
                        ),
                      ],
                    ),
                  ),
                  SafeArea(
                    child: Align(
                      alignment: Alignment.topLeft,
                      child: Padding(
                        padding: EdgeInsets.only(left: 4.w),
                        child: GestureDetector(
                          onTap: () => Get.back(),
                          child: Container(
                            padding: EdgeInsets.all(8),
                            decoration: BoxDecoration(
                              shape: BoxShape.circle,
                              border: Border.all(
                                color: Colors.white,
                                width: 0.5,
                              ),
                            ),
                            child: Icon(
                              Icons.arrow_back_ios_new_rounded,
                              color: Colors.white,
                              size: 20,
                            ),
                          ),
                        ),
                      ),
                    ),
                  ),
                ],
              ),
        ),
      ),
    );
  }
}
