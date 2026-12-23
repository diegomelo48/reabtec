import 'package:shared_preferences/shared_preferences.dart';

enum TipoUsuario { paciente, profissional }

extension TipoUsuarioX on TipoUsuario {
  String get rotulo =>
      this == TipoUsuario.paciente ? 'Paciente' : 'Profissional de Saúde';
}

/// Guarda no aparelho a escolha feita na primeira abertura do app.
/// Não há conta, login nem senha: a escolha fica só no próprio celular.
class PerfilService {
  PerfilService._();

  static const _chave = 'tipo_usuario';

  static Future<TipoUsuario?> carregar() async {
    final prefs = await SharedPreferences.getInstance();
    switch (prefs.getString(_chave)) {
      case 'paciente':
        return TipoUsuario.paciente;
      case 'profissional':
        return TipoUsuario.profissional;
      default:
        return null;
    }
  }

  static Future<void> salvar(TipoUsuario tipo) async {
    final prefs = await SharedPreferences.getInstance();
    await prefs.setString(_chave, tipo.name);
  }
}
