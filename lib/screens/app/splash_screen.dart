import 'package:material_ui/material_ui.dart';
import 'package:get/get.dart';
import 'package:responsive_sizer/responsive_sizer.dart';
import 'package:shri_siddhivinayak_temple_app/router/routers.dart';

class SplashScreen extends StatefulWidget {
  const SplashScreen({super.key});

  @override
  State<SplashScreen> createState() => _SplashScreenState();
}

class _SplashScreenState extends State<SplashScreen> {
  void removeSplashScreen() async {
    await Future.delayed(const Duration(seconds: 3));
    Get.offAllNamed(AppRoutes.home);
  }

  @override
  void initState() {
    super.initState();
    removeSplashScreen();
  }

  @override
  Widget build(BuildContext context) {
    return Container(
      decoration: BoxDecoration(
        image: DecorationImage(
          image: AssetImage('assets/splash_background.png'),
          fit: BoxFit.cover,
        ),
      ),
      child: Scaffold(
        backgroundColor: Colors.transparent,
        body: Padding(
          padding: const EdgeInsets.all(48.0),
          child: Center(
            child: Transform.translate(
              offset: Offset(0, -8.h),
              child: Image.asset('assets/splash_forground.png'),
            ),
          ),
        ),
      ),
    );
  }
}
