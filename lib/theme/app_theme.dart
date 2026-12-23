import 'package:flutter/material.dart';
import 'app_colors.dart';

/// Tema central do app. Mantém a mesma identidade visual da versão Android:
/// AppBar azul com texto branco, campos com borda azul (outline), botões
/// com degradê (aplicado manualmente via [GradientButton], não dá para fazer
/// 100% pelo ThemeData) e cantos arredondados generosos.
class AppTheme {
  AppTheme._();

  static ThemeData get light {
    final base = ThemeData(
      useMaterial3: true,
      colorScheme: ColorScheme.fromSeed(
        seedColor: AppColors.azulPrincipal,
        primary: AppColors.azulPrincipal,
        secondary: AppColors.iconeLaranja,
        surface: AppColors.textoClaro,
        brightness: Brightness.light,
      ),
      scaffoldBackgroundColor: AppColors.cinzaClaro,
      fontFamily: 'Roboto',
    );

    return base.copyWith(
      appBarTheme: const AppBarTheme(
        backgroundColor: AppColors.azulPrincipal,
        foregroundColor: AppColors.textoClaro,
        elevation: 2,
        centerTitle: false,
        titleTextStyle: TextStyle(
          color: AppColors.textoClaro,
          fontSize: 20,
          fontWeight: FontWeight.bold,
        ),
        iconTheme: IconThemeData(color: AppColors.textoClaro),
      ),
      cardTheme: CardThemeData(
        color: AppColors.textoClaro,
        elevation: 8,
        shape: RoundedRectangleBorder(
          borderRadius: BorderRadius.circular(20),
        ),
      ),
      inputDecorationTheme: InputDecorationTheme(
        filled: true,
        fillColor: AppColors.textoClaro,
        border: OutlineInputBorder(
          borderRadius: BorderRadius.circular(14),
          borderSide: const BorderSide(color: AppColors.azulPrincipal),
        ),
        enabledBorder: OutlineInputBorder(
          borderRadius: BorderRadius.circular(14),
          borderSide: const BorderSide(color: AppColors.azulPrincipal),
        ),
        focusedBorder: OutlineInputBorder(
          borderRadius: BorderRadius.circular(14),
          borderSide: const BorderSide(color: AppColors.azulEscuro, width: 2),
        ),
        errorBorder: OutlineInputBorder(
          borderRadius: BorderRadius.circular(14),
          borderSide: const BorderSide(color: Colors.redAccent),
        ),
        labelStyle: const TextStyle(color: AppColors.azulMedio),
        hintStyle: const TextStyle(color: AppColors.azulMedio),
      ),
      textTheme: base.textTheme.apply(
        bodyColor: AppColors.textoCorpo,
        displayColor: AppColors.textoTitulo,
      ),
      checkboxTheme: CheckboxThemeData(
        fillColor: WidgetStateProperty.resolveWith(
          (states) => states.contains(WidgetState.selected)
              ? AppColors.azulPrincipal
              : Colors.transparent,
        ),
      ),
      radioTheme: RadioThemeData(
        fillColor: WidgetStateProperty.resolveWith(
          (states) => states.contains(WidgetState.selected)
              ? AppColors.iconeRoxo
              : AppColors.iconeAzul,
        ),
      ),
    );
  }
}
