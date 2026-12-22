import 'dart:developer';

import 'package:material_ui/material_ui.dart';
import 'package:get/get.dart';
import 'package:responsive_sizer/responsive_sizer.dart';
import 'package:shri_siddhivinayak_temple_app/router/routers.dart';
import 'package:shri_siddhivinayak_temple_app/utils/theme/light_theme.dart';
import 'package:supabase_flutter/supabase_flutter.dart';

import 'router/route.dart';

Future<void> main() async {
  WidgetsFlutterBinding.ensureInitialized();

  // Initialize Supabase
  await Supabase.initialize(
    url: 'https://ulyzabxnafwccgfjplvy.supabase.co',
    // ignore: deprecated_member_use
    anonKey:
        'eyJhbGciOiJIUzI1NiIsInR5cCI6IkpXVCJ9.eyJpc3MiOiJzdXBhYmFzZSIsInJlZiI6InVseXphYnhuYWZ3Y2NnZmpwbHZ5Iiwicm9sZSI6ImFub24iLCJpYXQiOjE3NDc0Njc4ODAsImV4cCI6MjA2MzA0Mzg4MH0.uJyVO0lePxN4V7OfueiR4FOM7QgaMAcu36WPSZeDknI',
  ).then((supabaseInstance) {
    log(supabaseInstance.toString(), name: 'Database Logs');
  });

  Get.addPages(AppRouteList.pages);
  Get.config(
    defaultTransition: Transition.fade,
    defaultDurationTransition: const Duration(milliseconds: 300),
  );

  runApp(const MainApp());
}

class MainApp extends StatelessWidget {
  const MainApp({super.key});

  @override
  Widget build(BuildContext context) {
    return ResponsiveSizer(
      builder: (context, orientation, screenType) {
        return MaterialApp(
          title: 'Shri Siddhivinayak Temple',
          debugShowCheckedModeBanner: false,
          theme: lightThemeData,
          navigatorKey: Get.key,
          navigatorObservers: [GetObserver(null, Get.routing)],
          initialRoute: AppRoutes.splash,
          onGenerateRoute: (settings) =>
              PageRedirect(settings: settings).page(),
          onGenerateInitialRoutes: (name) => [
            PageRedirect(settings: RouteSettings(name: name)).page(),
          ],
          builder: (context, child) {
            // Bridge theme & localizations for legacy packages (e.g. pinput, babstrap_settings_screen).
            // ignore: deprecated_member_use
            return MaterialUiCompatibilityBridge(child: child!);
          },
        );
      },
    );
  }
}
