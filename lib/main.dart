import 'package:device_preview/device_preview.dart';
import 'package:flutter/foundation.dart';
import 'package:flutter/material.dart';
import 'mongodb.dart';
import 'splash_screen.dart';

void main() async {
  WidgetsFlutterBinding.ensureInitialized();
  await MongoDatabase.connect();

  runApp(
    DevicePreview(
      enabled: !kReleaseMode, // ✅ enable only in debug/profile
      builder: (context) => const ApexcelMoveApp(),
    ),
  );
}

class ApexcelMoveApp extends StatelessWidget {
  const ApexcelMoveApp({super.key});

  @override
  Widget build(BuildContext context) {
    return MaterialApp(
      debugShowCheckedModeBanner: false,
      title: 'Apexcel Move',

      // ✅ Required for device_preview
      useInheritedMediaQuery: true,
      locale: DevicePreview.locale(context),
      builder: DevicePreview.appBuilder,

      theme: ThemeData(useMaterial3: true),
      home: const SplashScreen(),
    );
  }
}

