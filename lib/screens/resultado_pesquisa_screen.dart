import 'package:flutter/material.dart';
import '../content/textos.dart';
import '../theme/app_colors.dart';
import '../widgets/secao_card.dart';

/// "Apresentação do Aplicativo" (card da Home).
class ResultadoPesquisaScreen extends StatelessWidget {
  const ResultadoPesquisaScreen({super.key});

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(title: const Text('Apresentação do Aplicativo')),
      body: FundoCinza(
        child: SingleChildScrollView(
          padding: const EdgeInsets.only(bottom: 24),
          child: Column(
            children: [
              Padding(
                padding: const EdgeInsets.fromLTRB(16, 16, 16, 16),
                child: Image.asset(
                  'assets/images/logo_topo.png',
                  height: 90,
                  fit: BoxFit.contain,
                  errorBuilder: (_, __, ___) => const SizedBox(height: 8),
                ),
              ),
              SecaoCard(
                titulo: Textos.resultado01,
                icone: Icons.track_changes_rounded,
                cor: const Color(0xFFE85D3B),
                children: [TextoCorpo(Textos.resultado02), TextoCorpo(Textos.resultado03, espacoAbaixo: 0)],
              ),
              SecaoCard(
                titulo: Textos.resultado04,
                icone: Icons.alt_route_rounded,
                cor: AppColors.iconeCiano,
                children: [TextoCorpo(Textos.resultado05, espacoAbaixo: 0)],
              ),
            ],
          ),
        ),
      ),
    );
  }
}
