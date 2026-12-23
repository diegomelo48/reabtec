import 'package:flutter/material.dart';
import '../content/textos.dart';
import '../theme/app_colors.dart';
import '../widgets/secao_card.dart';

class SobreScreen extends StatelessWidget {
  const SobreScreen({super.key});

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(title: const Text('Sobre')),
      body: FundoCinza(
        child: SingleChildScrollView(
          padding: const EdgeInsets.only(bottom: 24),
          child: Column(
            children: [
              CabecalhoAzul(
                child: Column(
                  children: [
                    const LogotipoApp(altura: 140),
                    const SizedBox(height: 12),
                    Text(Textos.sobre01,
                        style: const TextStyle(color: AppColors.azulBemClaro, fontSize: 14, fontStyle: FontStyle.italic)),
                    const SizedBox(height: 2),
                    Text(Textos.sobre02,
                        textAlign: TextAlign.center,
                        style: const TextStyle(
                            color: AppColors.textoClaro, fontSize: 15, fontWeight: FontWeight.bold, fontStyle: FontStyle.italic)),
                    const SizedBox(height: 4),
                    Text(Textos.sobre03,
                        textAlign: TextAlign.center,
                        style: const TextStyle(color: AppColors.azulBemClaro, fontSize: 13, fontStyle: FontStyle.italic)),
                  ],
                ),
              ),
              const SizedBox(height: 22),
              SecaoCard(
                titulo: Textos.sobre04,
                icone: Icons.track_changes_rounded,
                cor: const Color(0xFFE85D3B),
                children: [TextoCorpo(Textos.sobre05), TextoCorpo(Textos.sobre06, espacoAbaixo: 0)],
              ),
              SecaoCard(
                titulo: Textos.sobre07,
                icone: Icons.alt_route_rounded,
                cor: AppColors.iconeCiano,
                children: [TextoCorpo(Textos.sobre08, espacoAbaixo: 0)],
              ),
              SecaoCard(
                titulo: Textos.sobre09,
                icone: Icons.place_rounded,
                cor: AppColors.iconeVerde,
                children: [TextoCorpo(Textos.sobre10, espacoAbaixo: 0)],
              ),
            ],
          ),
        ),
      ),
    );
  }
}
