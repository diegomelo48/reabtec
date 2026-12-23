import 'package:flutter/material.dart';
import 'package:firebase_core/firebase_core.dart';
import 'firebase_options.dart';
import 'services/fale_conosco_service.dart';
import 'theme/app_theme.dart';
import 'screens/splash_screen.dart';

Future<void> main() async {
  WidgetsFlutterBinding.ensureInitialized();
  try {
    await Firebase.initializeApp(options: DefaultFirebaseOptions.currentPlatform);
    FaleConoscoService.firebaseDisponivel = true;
  } catch (_) {
    // Sem Firebase o app continua funcionando; sÃ³ o envio do Fale Conosco fica indisponÃ­vel.
    FaleConoscoService.firebaseDisponivel = false;
  }
  runApp(const ReapPosCovidApp());
}

class ReapPosCovidApp extends StatelessWidget {
  const ReapPosCovidApp({super.key});

  @override
  Widget build(BuildContext context) {
    return MaterialApp(
      title: 'Reap-PÃ³s Covid 19',
      debugShowCheckedModeBanner: false,
      theme: AppTheme.light,
      home: const SplashScreen(),
    );
  }
}

