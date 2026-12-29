import 'package:material_ui/material_ui.dart';
import 'package:flutter/services.dart';

import 'screens/home_screen.dart';
import 'services/progress_service.dart';
import 'theme/app_theme.dart';

Future<void> main() async {
  WidgetsFlutterBinding.ensureInitialized();
  await SystemChrome.setPreferredOrientations([
    DeviceOrientation.portraitUp,
    DeviceOrientation.portraitDown,
  ]);

  final progressService = ProgressService();
  await progressService.init();

  runApp(ChinnariChaduvuApp(progressService: progressService));
}

class ChinnariChaduvuApp extends StatelessWidget {
  final ProgressService progressService;

  const ChinnariChaduvuApp({super.key, required this.progressService});

  @override
  Widget build(BuildContext context) {
    return MaterialApp(
      title: 'Chinnari Chaduvu',
      debugShowCheckedModeBanner: false,
      theme: AppTheme.lightTheme,
      home: HomeScreen(progressService: progressService),
    );
  }
}
