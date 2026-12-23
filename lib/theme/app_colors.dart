import 'package:flutter/material.dart';

/// Paleta de cores do app, em tons de azul (claro e escuro), espelhando
/// exatamente o arquivo `colors_reap_azul.xml` usado na versão Android.
/// Mantendo os mesmos nomes/valores para os dois apps ficarem visualmente idênticos.
class AppColors {
  AppColors._();

  // ===== Paleta principal em tons de azul =====
  static const Color azulMarinho = Color(0xFF0B3D6B); // azul bem escuro (títulos/topo)
  static const Color azulEscuro = Color(0xFF0D47A1); // azul escuro (botões, destaques)
  static const Color azulPrincipal = Color(0xFF1565C0); // azul base do app
  static const Color azulMedio = Color(0xFF1E88E5); // azul médio (ícones, bordas)
  static const Color azulClaro = Color(0xFF42A5F5); // azul claro
  static const Color azulBemClaro = Color(0xFF90CAF9); // azul bem claro (linhas/detalhes)
  static const Color azulPastel = Color(0xFFE3F2FD); // fundo suave dos cards
  static const Color azulGelo = Color(0xFFF2F8FF); // fundo geral das telas
  static const Color cinzaClaro = Color(0xFFF2F3F5); // fundo cinza bem claro das telas
  static const Color cinzaLinha = Color(0xFFE4E7EB); // divisórias neutras

  // ===== Cores de apoio para textos =====
  static const Color textoTitulo = azulMarinho;
  static const Color textoCorpo = Color(0xFF3A5674);
  static const Color textoClaro = Color(0xFFFFFFFF);

  // ===== Cores vivas para os ícones coloridos =====
  static const Color iconeAzul = Color(0xFF1E88E5);
  static const Color iconeVerde = Color(0xFF2E9E63);
  static const Color iconeLaranja = Color(0xFFF0932B);
  static const Color iconeRoxo = Color(0xFF8E5CD9);
  static const Color iconeRosa = Color(0xFFE85D8A);
  static const Color iconeAmarelo = Color(0xFFF2B705);
  static const Color iconeCiano = Color(0xFF17A2B8);

  /// Degradê usado nos fundos principais (topo escuro -> base mais clara),
  /// equivalente ao drawable bg_gradiente_azul.xml do Android.
  static const LinearGradient gradienteAzul = LinearGradient(
    begin: Alignment.topCenter,
    end: Alignment.bottomCenter,
    colors: [azulMarinho, azulPrincipal, azulMedio],
  );

  /// Degradê horizontal usado nos botões principais (botao_gradiente_azul.xml).
  static const LinearGradient gradienteBotao = LinearGradient(
    begin: Alignment.centerLeft,
    end: Alignment.centerRight,
    colors: [azulEscuro, azulMedio],
  );
}
