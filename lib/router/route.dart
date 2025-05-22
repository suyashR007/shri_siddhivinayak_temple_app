import 'package:get/get.dart';
import 'package:shri_siddhivinayak_temple_app/router/routers.dart';
import 'package:shri_siddhivinayak_temple_app/screens/app/aarti_book_screen.dart';
import 'package:shri_siddhivinayak_temple_app/screens/app/about_app_screen.dart';
import 'package:shri_siddhivinayak_temple_app/screens/app/privacy_policy_screen.dart';
import 'package:shri_siddhivinayak_temple_app/screens/app/splash_screen.dart';
import 'package:shri_siddhivinayak_temple_app/screens/app/terms_and_condition_screen.dart';
import 'package:shri_siddhivinayak_temple_app/screens/auth/log_in_screen.dart';
import 'package:shri_siddhivinayak_temple_app/screens/auth/otp_verification_screen.dart';
import 'package:shri_siddhivinayak_temple_app/screens/address/create_address_screen.dart';
import 'package:shri_siddhivinayak_temple_app/screens/address/edit_address_screen.dart';
import 'package:shri_siddhivinayak_temple_app/screens/auth/sign_up_screen.dart';
import 'package:shri_siddhivinayak_temple_app/screens/dashboard/change_aarti_overview_screen.dart';
import 'package:shri_siddhivinayak_temple_app/screens/dashboard/change_arrti_request_screen.dart';
import 'package:shri_siddhivinayak_temple_app/screens/dashboard/view_aarti_change_people_screen.dart';
import 'package:shri_siddhivinayak_temple_app/screens/notice/notice_overview_screen.dart';
import 'package:shri_siddhivinayak_temple_app/screens/profile/my_aarti_dates_screen.dart';
import 'package:shri_siddhivinayak_temple_app/screens/profile/setting_screen.dart';
import 'package:shri_siddhivinayak_temple_app/screens/profile/edit_profile_screen.dart';
import 'package:shri_siddhivinayak_temple_app/screens/notification/notification_overview_screen.dart';
import 'package:shri_siddhivinayak_temple_app/screens/frame.dart';

class AppRouteList {
  static final List<GetPage> pages = [
    GetPage(name: AppRoutes.home, page: () => const AppFrame()),
    GetPage(name: AppRoutes.splash, page: () => const SplashScreen()),
    GetPage(name: AppRoutes.logIn, page: () => const LogInScreen()),
    GetPage(name: AppRoutes.signUp, page: () => const SignUpScreen()),
    GetPage(name: AppRoutes.aartiBook, page: () => const AartiBookScreen()),
    GetPage(
      name: AppRoutes.otpVerification,
      page: () => const OtpVerificationScreen(),
    ),
    GetPage(
      name: AppRoutes.createAddress,
      page: () => const CreateAddressScreen(),
    ),
    GetPage(name: AppRoutes.editAddress, page: () => const EditAddressScreen()),
    GetPage(name: AppRoutes.profileOverview, page: () => const SettingScreen()),
    GetPage(name: AppRoutes.editProfile, page: () => const EditProfileScreen()),
    GetPage(
      name: AppRoutes.notificationOverview,
      page: () => const NotificationOverviewScreen(),
    ),
    GetPage(name: AppRoutes.setting, page: () => const SettingScreen()),
    GetPage(
      name: AppRoutes.noticeOverview,
      page: () => const NoticeOverviewScreen(),
    ),
    GetPage(
      name: AppRoutes.myAartiDates,
      page: () => const MyAartiDatesScreen(),
    ),
    GetPage(name: AppRoutes.aboutApp, page: () => const AboutAppScreen()),
    GetPage(
      name: AppRoutes.privacyPolicy,
      page: () => const PrivacyPolicyScreen(),
    ),
    GetPage(
      name: AppRoutes.termsAndCondition,
      page: () => const TermsAndConditionScreen(),
    ),
    GetPage(
      name: AppRoutes.changeAartiOverview,
      page: () => const ChangeAartiOverviewScreen(),
    ),
    GetPage(
      name: AppRoutes.changeAartiRequest,
      page: () => const ChangeArrtiRequestScreen(),
    ),
    GetPage(
      name: AppRoutes.viewAartiChangePeople,
      page: () => const ViewAartiChangePeopleScreen(),
    ),
  ];
}
