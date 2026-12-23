import 'package:flutter/material.dart';
import '../services/perfil_service.dart';
import '../theme/app_colors.dart';
import '../utils/navegacao.dart';
import '../widgets/colored_icon_badge.dart';
import 'escolha_perfil_screen.dart';
import 'home_screen.dart';

/// Mostra o logo por um instante e decide:
///  - primeira abertura (nada salvo)  -> tela de escolha Paciente / Profissional
///  - já escolheu antes               -> direto para a Home
class SplashScreen extends StatefulWidget {
  const SplashScreen({super.key});

  @override
  State<SplashScreen> createState() => _SplashScreenState();
}

class _SplashScreenState extends State<SplashScreen> {
  @override
  void initState() {
    super.initState();
    _decidir();
  }

  Future<void> _decidir() async {
    final resultados = await Future.wait([
      PerfilService.carregar(),
      Future.delayed(const Duration(milliseconds: 1500)),
    ]);
    if (!mounted) return;
    final tipo = resultados.first as TipoUsuario?;
    Navigator.of(context).pushReplacement(
      fadeRoute(tipo == null ? const EscolhaPerfilScreen() : HomeScreen(tipo: tipo)),
    );
  }

  @override
  Widget build(BuildContext context) {
    return const Scaffold(
      body: ColoredBox(
        color: AppColors.cinzaClaro,
        child: Center(child: LogoCircle(size: 170, innerPadding: 24)),
      ),
    );
  }
}
