import 'dart:developer';

import 'package:flutter/material.dart';
import 'package:get/get.dart';
import 'package:responsive_sizer/responsive_sizer.dart';
import 'package:shri_siddhivinayak_temple_app/router/routers.dart';
import 'package:shri_siddhivinayak_temple_app/services/my_supabase_service.dart';
import 'package:shri_siddhivinayak_temple_app/utils/theme/light_theme.dart';
import 'package:supabase_flutter/supabase_flutter.dart';

import 'router/route.dart';

Future<void> main() async {
  WidgetsFlutterBinding.ensureInitialized();

  // Initialize Supabase
  await Supabase.initialize(
    url: 'https://ulyzabxnafwccgfjplvy.supabase.co',
    anonKey:
        'eyJhbGciOiJIUzI1NiIsInR5cCI6IkpXVCJ9.eyJpc3MiOiJzdXBhYmFzZSIsInJlZiI6InVseXphYnhuYWZ3Y2NnZmpwbHZ5Iiwicm9sZSI6ImFub24iLCJpYXQiOjE3NDc0Njc4ODAsImV4cCI6MjA2MzA0Mzg4MH0.uJyVO0lePxN4V7OfueiR4FOM7QgaMAcu36WPSZeDknI',
  ).then((supabaseInstance) {
    log(supabaseInstance.toString(), name: 'Database Logs');
  });

  runApp(const MainApp());
}

class MainApp extends StatelessWidget {
  const MainApp({super.key});

  @override
  Widget build(BuildContext context) {
    return ResponsiveSizer(
      builder: (context, orientation, screenType) {
        return GetMaterialApp(
          title: 'Shri Siddhivinayak Temple',
          debugShowCheckedModeBanner: false,
          theme: lightThemeData,
          initialRoute: AppRoutes.splash,
          getPages: AppRouteList.pages,
          defaultTransition: Transition.fade,
          transitionDuration: const Duration(milliseconds: 300),
          locale: const Locale('en', 'IN'),
          fallbackLocale: const Locale('en', 'IN'),
        );
      },
    );
  }
}
