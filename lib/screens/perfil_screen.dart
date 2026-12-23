import 'package:flutter/material.dart';
import '../services/perfil_service.dart';
import '../theme/app_colors.dart';
import '../widgets/gradient_button.dart';
import '../widgets/secao_card.dart';
import 'escolha_perfil_screen.dart';
import 'termos_screen.dart';

/// Mostra qual perfil está em uso e permite trocar (Paciente <-> Profissional).
class PerfilScreen extends StatelessWidget {
  const PerfilScreen({super.key});

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(title: const Text('Meu Perfil')),
      body: FundoCinza(
        child: FutureBuilder<TipoUsuario?>(
          future: PerfilService.carregar(),
          builder: (context, snapshot) {
            if (snapshot.connectionState != ConnectionState.done) {
              return const Center(child: CircularProgressIndicator(color: AppColors.azulPrincipal));
            }
            final tipo = snapshot.data;
            final ehPaciente = tipo == TipoUsuario.paciente;
            return SingleChildScrollView(
              child: Column(
                children: [
                  const CabecalhoAzul(child: LogotipoApp(altura: 130)),
                  const SizedBox(height: 22),
                  SecaoCard(
                    titulo: 'Meu perfil de uso',
                    icone: ehPaciente ? Icons.person_rounded : Icons.medical_services_rounded,
                    cor: ehPaciente ? AppColors.iconeAzul : AppColors.iconeRoxo,
                    children: [
                      Text(
                        tipo?.rotulo ?? 'Não definido',
                        style: const TextStyle(color: AppColors.textoTitulo, fontSize: 20, fontWeight: FontWeight.bold),
                      ),
                      const SizedBox(height: 6),
                      const Text(
                        'Essa escolha fica salva apenas neste aparelho. O aplicativo não usa login nem senha.',
                        style: TextStyle(color: AppColors.textoCorpo, fontSize: 14, height: 1.4),
                      ),
                      const SizedBox(height: 18),
                      GradientButton(
                        text: 'Trocar perfil',
                        onPressed: () => Navigator.of(context).push(
                          MaterialPageRoute(builder: (_) => const EscolhaPerfilScreen(podeVoltar: true)),
                        ),
                      ),
                    ],
                  ),
                  Padding(
                    padding: const EdgeInsets.symmetric(horizontal: 16),
                    child: TextButton.icon(
                      onPressed: () => Navigator.of(context).push(
                        MaterialPageRoute(builder: (_) => const TermosScreen()),
                      ),
                      icon: const Icon(Icons.privacy_tip_rounded, color: AppColors.azulPrincipal),
                      label: const Text(
                        'Termos de Uso e Política de Privacidade',
                        style: TextStyle(color: AppColors.azulPrincipal, fontWeight: FontWeight.bold),
                      ),
                    ),
                  ),
                  const SizedBox(height: 24),
                ],
              ),
            );
          },
        ),
      ),
    );
  }
}
