import 'package:flutter/material.dart';
import 'package:get/get.dart';
import 'package:project/controller/app_controller.dart';
import 'package:project/settings_page.dart';
import 'package:project/translation/app_translation.dart';


void main() {
  Get.put(AppController());

  runApp(const MyApp());
}

class MyApp extends StatelessWidget {
  const MyApp({super.key});

  @override
  Widget build(BuildContext context) {
    final controller = Get.find<AppController>();

    return Obx(
      () => GetMaterialApp(
        debugShowCheckedModeBanner: false,

        translations: AppTranslation(),

        locale: controller.language.value == 'Nepali'
            ? const Locale('ne', 'NP')
            : const Locale('en', 'US'),

        fallbackLocale: const Locale('en', 'US'),

        theme: ThemeData(
          useMaterial3: false,
          scaffoldBackgroundColor: Colors.white,
        ),

        darkTheme: ThemeData(
          useMaterial3: false,
          brightness: Brightness.dark,
          scaffoldBackgroundColor: const Color(0xFF121212),
        ),

        themeMode: controller.isDark.value ? ThemeMode.dark : ThemeMode.light,

        home: const SettingsPage(),
      ),
    );
  }
}
