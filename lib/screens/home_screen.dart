import 'package:flutter/material.dart';
import 'package:lottie/lottie.dart';
import '../services/perfil_service.dart';
import '../theme/app_colors.dart';
import '../widgets/colored_icon_badge.dart';
import '../widgets/secao_card.dart';
import 'agendamento_screen.dart';
import 'fale_conosco_screen.dart';
import 'perfil_screen.dart';
import 'protocolos_screen.dart';
import 'resultado_pesquisa_screen.dart';
import 'sobre_screen.dart';

/// Tela principal (Paciente e Profissional usam a mesma, como no Android).
class HomeScreen extends StatelessWidget {
  final TipoUsuario tipo;

  const HomeScreen({super.key, required this.tipo});

  void _abrir(BuildContext context, Widget tela) {
    Navigator.of(context).push(MaterialPageRoute(builder: (_) => tela));
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      body: SingleChildScrollView(
        child: Column(
          children: [
            CabecalhoAzul(
              comSafeArea: true,
              child: Column(
                children: [
                  Align(
                    alignment: Alignment.centerRight,
                    child: Material(
                      color: AppColors.textoClaro,
                      shape: const CircleBorder(),
                      elevation: 4,
                      child: IconButton(
                        tooltip: 'Meu perfil',
                        icon: const Icon(Icons.person_rounded, color: AppColors.iconeAzul),
                        onPressed: () => _abrir(context, const PerfilScreen()),
                      ),
                    ),
                  ),
                  const LogotipoApp(altura: 150),
                  const SizedBox(height: 12),
                  Container(
                    padding: const EdgeInsets.symmetric(horizontal: 14, vertical: 6),
                    decoration: BoxDecoration(
                      color: Colors.white.withValues(alpha: 0.18),
                      borderRadius: BorderRadius.circular(20),
                    ),
                    child: Text(
                      'Perfil: ${tipo.rotulo}',
                      style: const TextStyle(color: AppColors.textoClaro, fontSize: 13, fontWeight: FontWeight.w600),
                    ),
                  ),
                ],
              ),
            ),
            const SizedBox(height: 20),
            const Padding(
              padding: EdgeInsets.symmetric(horizontal: 24),
              child: Text(
                'O que você precisa hoje?',
                textAlign: TextAlign.center,
                style: TextStyle(color: AppColors.textoTitulo, fontSize: 19, fontWeight: FontWeight.bold),
              ),
            ),
            const SizedBox(height: 14),
            Padding(
              padding: const EdgeInsets.symmetric(horizontal: 12),
              child: Wrap(
                alignment: WrapAlignment.center,
                spacing: 10,
                runSpacing: 10,
                children: [
                  _HomeCard(
                    titulo: 'Apresentação do\nAplicativo',
                    onTap: () => _abrir(context, const ResultadoPesquisaScreen()),
                    child: Image.asset(
                      'assets/images/uepa.png',
                      height: 90,
                      fit: BoxFit.contain,
                      errorBuilder: (_, __, ___) => const ColoredIconBadge(
                          icon: Icons.apps_rounded, backgroundColor: AppColors.iconeCiano, size: 64),
                    ),
                  ),
                  _HomeCard(
                    titulo: 'Órgãos Atingidos e\nSintomas no Pós-Covid',
                    onTap: () => _abrir(context, const ProtocolosScreen()),
                    child: _lottie('assets/lottie/animation_lmgcz094.json',
                        Icons.coronavirus_rounded, AppColors.iconeVerde),
                  ),
                  _HomeCard(
                    titulo: 'Agendamento de\nconsultas',
                    onTap: () => _abrir(context, const AgendamentoScreen()),
                    child: _lottie('assets/lottie/animation_lmgd1f0s.json',
                        Icons.event_available_rounded, AppColors.iconeAzul),
                  ),
                  _HomeCard(
                    titulo: 'Fale\nConosco',
                    onTap: () => _abrir(context, FaleConoscoScreen(tipo: tipo)),
                    child: _lottie('assets/lottie/animation_lmgd31k2.json',
                        Icons.chat_bubble_rounded, AppColors.iconeRoxo),
                  ),
                  _HomeCard(
                    titulo: 'Sobre',
                    onTap: () => _abrir(context, const SobreScreen()),
                    child: _lottie('assets/lottie/animation_lmgd3qbt.json',
                        Icons.info_rounded, AppColors.iconeLaranja),
                  ),
                ],
              ),
            ),
            const SizedBox(height: 24),
          ],
        ),
      ),
    );
  }

  /// Animação Lottie; se o .json ainda não estiver no projeto, mostra um ícone colorido.
  static Widget _lottie(String asset, IconData fallback, Color cor) {
    return SizedBox(
      height: 90,
      child: Lottie.asset(
        asset,
        fit: BoxFit.contain,
        errorBuilder: (_, __, ___) => ColoredIconBadge(icon: fallback, backgroundColor: cor, size: 64),
      ),
    );
  }
}

class _HomeCard extends StatelessWidget {
  final String titulo;
  final Widget child;
  final VoidCallback onTap;

  const _HomeCard({required this.titulo, required this.child, required this.onTap});

  @override
  Widget build(BuildContext context) {
    return Material(
      color: AppColors.textoClaro,
      borderRadius: BorderRadius.circular(20),
      elevation: 8,
      child: InkWell(
        borderRadius: BorderRadius.circular(20),
        onTap: onTap,
        child: Container(
          width: 160,
          height: 180,
          padding: const EdgeInsets.all(10),
          decoration: BoxDecoration(
            borderRadius: BorderRadius.circular(20),
          ),
          child: Column(
            children: [
              Expanded(child: Center(child: child)),
              const Divider(color: AppColors.cinzaLinha, height: 20),
              Text(
                titulo,
                textAlign: TextAlign.center,
                style: const TextStyle(color: AppColors.textoTitulo, fontSize: 14, fontWeight: FontWeight.bold),
              ),
            ],
          ),
        ),
      ),
    );
  }
}
