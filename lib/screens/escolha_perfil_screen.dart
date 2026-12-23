import 'package:flutter/material.dart';
import '../services/perfil_service.dart';
import '../theme/app_colors.dart';
import '../utils/navegacao.dart';
import '../widgets/colored_icon_badge.dart';
import 'home_screen.dart';
import 'termos_screen.dart';

/// Tela exibida na PRIMEIRA abertura do app (e quando o usuário pede para
/// trocar de perfil): o usuário só escolhe se é Paciente ou Profissional de
/// Saúde. Não existe login, cadastro nem senha.
class EscolhaPerfilScreen extends StatelessWidget {
  /// true quando veio da tela Perfil ("Trocar perfil") e pode voltar sem escolher.
  final bool podeVoltar;

  const EscolhaPerfilScreen({super.key, this.podeVoltar = false});

  Future<void> _escolher(BuildContext context, TipoUsuario tipo) async {
    await PerfilService.salvar(tipo);
    if (!context.mounted) return;
    Navigator.of(context).pushAndRemoveUntil(
      fadeRoute(HomeScreen(tipo: tipo)),
      (route) => false,
    );
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      body: Container(
        width: double.infinity,
        height: double.infinity,
        color: AppColors.cinzaClaro,
        child: SafeArea(
          child: SingleChildScrollView(
            padding: const EdgeInsets.symmetric(horizontal: 22, vertical: 12),
            child: Column(
              children: [
                if (podeVoltar)
                  Align(
                    alignment: Alignment.centerLeft,
                    child: IconButton(
                      icon: const Icon(Icons.arrow_back_rounded, color: AppColors.textoTitulo),
                      onPressed: () => Navigator.of(context).pop(),
                    ),
                  )
                else
                  const SizedBox(height: 24),
                const Text(
                  'Reap-Pós Covid 19',
                  textAlign: TextAlign.center,
                  style: TextStyle(color: AppColors.textoTitulo, fontSize: 32, fontWeight: FontWeight.bold),
                ),
                const SizedBox(height: 18),
                const LogoCircle(size: 140),
                const SizedBox(height: 14),
                const Text(
                  'Reabilitando Saúde Pós Covid-19',
                  textAlign: TextAlign.center,
                  style: TextStyle(color: AppColors.azulPrincipal, fontSize: 18, fontWeight: FontWeight.bold),
                ),
                const SizedBox(height: 30),
                const Text(
                  'Como você deseja usar o aplicativo?',
                  textAlign: TextAlign.center,
                  style: TextStyle(color: AppColors.textoTitulo, fontSize: 20, fontWeight: FontWeight.bold),
                ),
                const SizedBox(height: 16),
                _OpcaoPerfil(
                  icone: Icons.person_rounded,
                  cor: AppColors.iconeAzul,
                  titulo: 'Paciente',
                  descricao: 'Quero conhecer o programa, entender os sintomas e agendar consultas.',
                  onTap: () => _escolher(context, TipoUsuario.paciente),
                ),
                const SizedBox(height: 14),
                _OpcaoPerfil(
                  icone: Icons.medical_services_rounded,
                  cor: AppColors.iconeRoxo,
                  titulo: 'Profissional de Saúde',
                  descricao: 'Atuo na área da saúde e quero acessar o conteúdo e o programa.',
                  onTap: () => _escolher(context, TipoUsuario.profissional),
                ),
                const SizedBox(height: 22),
                const Text(
                  'Ao continuar, você concorda com os Termos de Uso e a Política de Privacidade.',
                  textAlign: TextAlign.center,
                  style: TextStyle(color: AppColors.textoCorpo, fontSize: 13),
                ),
                TextButton(
                  onPressed: () => Navigator.of(context).push(
                    MaterialPageRoute(builder: (_) => const TermosScreen()),
                  ),
                  child: const Text(
                    'Ler Termos de Uso e Política de Privacidade',
                    style: TextStyle(
                      color: AppColors.azulPrincipal,
                      fontWeight: FontWeight.bold,
                      decoration: TextDecoration.underline,
                      decorationColor: AppColors.azulPrincipal,
                    ),
                  ),
                ),
                const SizedBox(height: 12),
              ],
            ),
          ),
        ),
      ),
    );
  }
}

class _OpcaoPerfil extends StatelessWidget {
  final IconData icone;
  final Color cor;
  final String titulo;
  final String descricao;
  final VoidCallback onTap;

  const _OpcaoPerfil({
    required this.icone,
    required this.cor,
    required this.titulo,
    required this.descricao,
    required this.onTap,
  });

  @override
  Widget build(BuildContext context) {
    return Material(
      color: AppColors.textoClaro,
      elevation: 8,
      borderRadius: BorderRadius.circular(22),
      child: InkWell(
        borderRadius: BorderRadius.circular(22),
        onTap: onTap,
        child: Padding(
          padding: const EdgeInsets.all(18),
          child: Row(
            children: [
              ColoredIconBadge(icon: icone, backgroundColor: cor, size: 62),
              const SizedBox(width: 16),
              Expanded(
                child: Column(
                  crossAxisAlignment: CrossAxisAlignment.start,
                  children: [
                    Text(titulo,
                        style: const TextStyle(color: AppColors.textoTitulo, fontSize: 18, fontWeight: FontWeight.bold)),
                    const SizedBox(height: 4),
                    Text(descricao, style: const TextStyle(color: AppColors.textoCorpo, fontSize: 13, height: 1.3)),
                  ],
                ),
              ),
              Icon(Icons.chevron_right_rounded, color: cor, size: 30),
            ],
          ),
        ),
      ),
    );
  }
}
