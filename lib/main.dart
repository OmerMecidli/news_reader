import 'package:flutter/material.dart';
import 'package:flutter_dotenv/flutter_dotenv.dart';
import 'package:get_storage/get_storage.dart';
import 'core/di/injection_container.dart' as di;
import 'core/routes/app_router.dart';
import 'core/services/notification_service.dart';

void main() async {
  WidgetsFlutterBinding.ensureInitialized();
  
  try {
    // Initialize env, storage and dependency injection
    await dotenv.load(fileName: ".env");
    await GetStorage.init();
    await di.init();

    // Initialize notifications
    final notificationService = NotificationService();
    await notificationService.init();
    await notificationService.scheduleDailyNotification();
  } catch (e, stacktrace) {
    debugPrint('Initialization error: $e');
    debugPrint('Stacktrace: $stacktrace');
  }

  runApp(const MyApp());
}

class MyApp extends StatelessWidget {
  const MyApp({super.key});

  @override
  Widget build(BuildContext context) {
    return MaterialApp.router(
      title: 'News Reader',
      debugShowCheckedModeBanner: false,
      theme: ThemeData(
        colorScheme: ColorScheme.fromSeed(
          seedColor: const Color(0xFF1A1A24), // Premium Dark Indigo
          primary: const Color(0xFF1A1A24),
          surface: const Color(0xFFF7F8FA), // Clean soft background
        ),
        scaffoldBackgroundColor: const Color(0xFFF7F8FA),
        appBarTheme: const AppBarTheme(
          backgroundColor: Colors.transparent,
          elevation: 0,
          scrolledUnderElevation: 0,
          centerTitle: false,
          iconTheme: IconThemeData(color: Color(0xFF1A1A24)),
        ),
        useMaterial3: true,
      ),
      routerConfig: AppRouter.router,
    );
  }
}
