import 'package:flutter/material.dart';
import '../content/textos.dart';
import '../theme/app_colors.dart';
import '../widgets/secao_card.dart';

/// "Órgãos Atingidos e Sintomas no Pós-Covid" (card da Home).
class ProtocolosScreen extends StatelessWidget {
  const ProtocolosScreen({super.key});

  static const _legenda = TextStyle(color: AppColors.textoTitulo, fontSize: 14, fontWeight: FontWeight.bold);

  Widget _legendaCentral(String t) => Padding(
        padding: const EdgeInsets.symmetric(vertical: 6),
        child: Text(t.trim(), textAlign: TextAlign.center, style: _legenda),
      );

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(title: const Text('Protocolos')),
      body: FundoCinza(
        child: SingleChildScrollView(
          padding: const EdgeInsets.only(top: 16, bottom: 24),
          child: Column(
            children: [
              // Cabeçalho
              Container(
                width: double.infinity,
                margin: const EdgeInsets.fromLTRB(16, 0, 16, 16),
                padding: const EdgeInsets.all(16),
                decoration: BoxDecoration(
                  color: AppColors.textoClaro,
                  borderRadius: BorderRadius.circular(20),
                  boxShadow: [
                    BoxShadow(color: Colors.black.withValues(alpha: 0.12), blurRadius: 12, offset: const Offset(0, 5)),
                  ],
                ),
                child: Text(
                  Textos.protocolo01,
                  textAlign: TextAlign.center,
                  style: const TextStyle(color: AppColors.textoTitulo, fontSize: 20, fontWeight: FontWeight.bold),
                ),
              ),
              SecaoCard(
                children: [
                  TextoCorpo(Textos.protocolo02),
                  TextoCorpo(Textos.protocolo03),
                  _legendaCentral(Textos.protocolo04),
                  Center(child: const ImagemOuAviso(asset: 'assets/images/img_orgao_atingido.png')),
                  _legendaCentral(Textos.protocolo05),
                  const SizedBox(height: 8),
                  TextoCorpo(Textos.protocolo06),
                  TextoCorpo(Textos.protocolo07),
                  TextoCorpo(Textos.protocolo08),
                  TextoCorpo(Textos.protocolo09),
                  _legendaCentral(Textos.protocolo10),
                  Center(child: const ImagemOuAviso(asset: 'assets/images/img_covid_longa.png')),
                  _legendaCentral(Textos.protocolo11),
                  const SizedBox(height: 10),
                  Text(
                    Textos.protocolo12,
                    style: const TextStyle(color: AppColors.textoTitulo, fontSize: 19, fontWeight: FontWeight.bold),
                  ),
                  const SizedBox(height: 8),
                  TextoCorpo(Textos.protocolo13),
                  TextoCorpo(Textos.protocolo14, espacoAbaixo: 0),
                ],
              ),
            ],
          ),
        ),
      ),
    );
  }
}
