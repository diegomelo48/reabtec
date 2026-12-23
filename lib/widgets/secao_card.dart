import 'package:flutter/material.dart';
import '../theme/app_colors.dart';
import 'colored_icon_badge.dart';

/// Card branco de seção (equivalente aos CardViews com ícone das telas
/// Sobre / Resultado da Pesquisa / Protocolos do Android).
class SecaoCard extends StatelessWidget {
  final IconData? icone;
  final Color cor;
  final String? titulo;
  final List<Widget> children;

  const SecaoCard({
    super.key,
    this.icone,
    this.cor = AppColors.iconeAzul,
    this.titulo,
    required this.children,
  });

  @override
  Widget build(BuildContext context) {
    return Container(
      width: double.infinity,
      margin: const EdgeInsets.fromLTRB(16, 0, 16, 18),
      padding: const EdgeInsets.all(18),
      decoration: BoxDecoration(
        color: AppColors.textoClaro,
        borderRadius: BorderRadius.circular(20),
        boxShadow: [
          BoxShadow(color: Colors.black.withValues(alpha: 0.15), blurRadius: 12, offset: const Offset(0, 5)),
        ],
      ),
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          if (titulo != null)
            Padding(
              padding: const EdgeInsets.only(bottom: 12),
              child: Row(
                children: [
                  if (icone != null) ...[
                    ColoredIconBadge(icon: icone!, backgroundColor: cor, size: 34),
                    const SizedBox(width: 10),
                  ],
                  Expanded(
                    child: Text(
                      titulo!,
                      style: const TextStyle(color: AppColors.textoTitulo, fontSize: 18, fontWeight: FontWeight.bold),
                    ),
                  ),
                ],
              ),
            ),
          ...children,
        ],
      ),
    );
  }
}

/// Parágrafo de corpo (justificado), com espaço embaixo.
class TextoCorpo extends StatelessWidget {
  final String texto;
  final double espacoAbaixo;
  const TextoCorpo(this.texto, {super.key, this.espacoAbaixo = 12});

  @override
  Widget build(BuildContext context) {
    return Padding(
      padding: EdgeInsets.only(bottom: espacoAbaixo),
      child: Text(
        texto.trim(),
        textAlign: TextAlign.justify,
        style: const TextStyle(color: AppColors.textoCorpo, fontSize: 15, height: 1.45),
      ),
    );
  }
}

/// Faixa azul arredondada no topo (Home, Meu Perfil, Sobre). É a única área azul que
/// sobrou: o nome do app dentro do logotipo.png é BRANCO e só aparece sobre fundo escuro.
class CabecalhoAzul extends StatelessWidget {
  final Widget child;
  final bool comSafeArea;
  const CabecalhoAzul({super.key, required this.child, this.comSafeArea = false});

  @override
  Widget build(BuildContext context) {
    final conteudo = Padding(
      padding: const EdgeInsets.fromLTRB(16, 12, 16, 22),
      child: child,
    );
    return Container(
      width: double.infinity,
      decoration: const BoxDecoration(
        gradient: AppColors.gradienteAzul,
        borderRadius: BorderRadius.vertical(bottom: Radius.circular(32)),
      ),
      child: comSafeArea ? SafeArea(bottom: false, child: conteudo) : conteudo,
    );
  }
}

/// Imagem de asset com aviso discreto caso o arquivo ainda não tenha sido copiado.
class ImagemOuAviso extends StatelessWidget {
  final String asset;
  final double altura;
  const ImagemOuAviso({super.key, required this.asset, this.altura = 220});

  @override
  Widget build(BuildContext context) {
    return Image.asset(
      asset,
      height: altura,
      fit: BoxFit.contain,
      errorBuilder: (_, __, ___) => Container(
        height: 90,
        alignment: Alignment.center,
        decoration: BoxDecoration(
          color: AppColors.azulPastel,
          borderRadius: BorderRadius.circular(12),
        ),
        child: Text(
          'Imagem não encontrada:\n$asset',
          textAlign: TextAlign.center,
          style: const TextStyle(color: AppColors.azulMedio, fontSize: 12),
        ),
      ),
    );
  }
}

/// Fundo cinza bem claro (tela de Termos de Uso).
class FundoCinza extends StatelessWidget {
  final Widget child;
  const FundoCinza({super.key, required this.child});

  @override
  Widget build(BuildContext context) {
    return Container(
      width: double.infinity,
      height: double.infinity,
      color: AppColors.cinzaClaro,
      child: child,
    );
  }
}

/// Logotipo completo do app (estetoscópio + nome "Reap-Pós Covid 19").
/// O nome está em BRANCO dentro da imagem, então use sempre sobre o fundo azul
/// (Home, Sobre, Meu Perfil) — nunca dentro de um círculo/fundo branco.
class LogotipoApp extends StatelessWidget {
  final double altura;
  const LogotipoApp({super.key, this.altura = 150});

  @override
  Widget build(BuildContext context) {
    return Image.asset(
      'assets/images/logotipo.png',
      height: altura,
      fit: BoxFit.contain,
      errorBuilder: (_, __, ___) => SizedBox(
        height: altura,
        child: const Center(
          child: Text(
            'Reap-Pós Covid 19',
            style: TextStyle(color: AppColors.textoClaro, fontSize: 26, fontWeight: FontWeight.bold),
          ),
        ),
      ),
    );
  }
}
