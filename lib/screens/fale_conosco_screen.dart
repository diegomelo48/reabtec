import 'package:flutter/material.dart';
import '../services/fale_conosco_service.dart';
import '../services/perfil_service.dart';
import '../theme/app_colors.dart';
import '../widgets/colored_icon_badge.dart';
import '../widgets/gradient_button.dart';
import '../widgets/secao_card.dart';

class FaleConoscoScreen extends StatefulWidget {
  final TipoUsuario tipo;
  const FaleConoscoScreen({super.key, required this.tipo});

  @override
  State<FaleConoscoScreen> createState() => _FaleConoscoScreenState();
}

class _FaleConoscoScreenState extends State<FaleConoscoScreen> {
  static const _opcoes = ['Selecione uma opção', 'Edição', 'Erro', 'Feedback', 'Outros'];

  String _assunto = _opcoes.first;
  final _emailController = TextEditingController();
  final _comentarioController = TextEditingController();
  bool _enviando = false;
  String? _erroAssunto, _erroEmail, _erroComentario;

  final _emailRegex = RegExp(r'^[\w\.-]+@([\w\-]+\.)+[A-Za-z]{2,}$');

  @override
  void dispose() {
    _emailController.dispose();
    _comentarioController.dispose();
    super.dispose();
  }

  Future<void> _enviar() async {
    final email = _emailController.text.trim();
    final comentario = _comentarioController.text.trim();

    setState(() {
      _erroAssunto = _assunto == _opcoes.first ? 'Selecione o assunto' : null;
      _erroEmail = _emailRegex.hasMatch(email) ? null : 'Por favor, insira um e-mail válido';
      _erroComentario = comentario.isEmpty ? 'Por favor, insira o comentário' : null;
    });
    if (_erroAssunto != null || _erroEmail != null || _erroComentario != null) return;

    setState(() => _enviando = true);
    try {
      await FaleConoscoService.enviar(
        assunto: _assunto,
        email: email,
        comentario: comentario,
        perfil: widget.tipo.rotulo,
      );
      _mensagem('Obrigado pelo comentário!', sucesso: true);
      _emailController.clear();
      _comentarioController.clear();
      setState(() => _assunto = _opcoes.first);
    } on StateError {
      _mensagem('Envio indisponível: o Firebase ainda não foi configurado neste app.');
    } catch (_) {
      _mensagem('Não foi possível enviar. Verifique sua internet e tente novamente.');
    } finally {
      if (mounted) setState(() => _enviando = false);
    }
  }

  void _mensagem(String msg, {bool sucesso = false}) {
    if (!mounted) return;
    ScaffoldMessenger.of(context).showSnackBar(
      SnackBar(content: Text(msg), backgroundColor: sucesso ? AppColors.iconeVerde : Colors.redAccent),
    );
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(title: const Text('Fale Conosco')),
      body: FundoCinza(
        child: SingleChildScrollView(
          padding: const EdgeInsets.only(top: 16),
          child: SecaoCard(
            children: [
              const Text('Assunto',
                  style: TextStyle(color: AppColors.textoTitulo, fontSize: 14, fontWeight: FontWeight.bold)),
              const SizedBox(height: 6),
              DropdownButtonFormField<String>(
                value: _assunto,
                items: _opcoes.map((o) => DropdownMenuItem(value: o, child: Text(o))).toList(),
                onChanged: (v) => setState(() => _assunto = v ?? _opcoes.first),
                decoration: InputDecoration(errorText: _erroAssunto),
              ),
              const SizedBox(height: 16),
              TextField(
                controller: _emailController,
                keyboardType: TextInputType.emailAddress,
                decoration: InputDecoration(
                  labelText: 'Digite seu e-mail',
                  errorText: _erroEmail,
                  prefixIcon: const Padding(
                    padding: EdgeInsets.all(10),
                    child: ColoredIconBadge(icon: Icons.email_rounded, size: 30, backgroundColor: AppColors.iconeAzul),
                  ),
                ),
              ),
              const SizedBox(height: 14),
              TextField(
                controller: _comentarioController,
                maxLines: 5,
                maxLength: 300,
                decoration: InputDecoration(
                  labelText: 'Digite seu comentário aqui',
                  alignLabelWithHint: true,
                  errorText: _erroComentario,
                ),
              ),
              const SizedBox(height: 8),
              GradientButton(text: 'Enviar', isLoading: _enviando, onPressed: _enviar),
            ],
          ),
        ),
      ),
    );
  }
}
