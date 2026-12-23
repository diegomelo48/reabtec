import 'package:cloud_firestore/cloud_firestore.dart';

/// Envia as mensagens do "Fale Conosco" para a coleção `fale_conosco`
/// do Firestore. Se o Firebase ainda não foi configurado
/// (`flutterfire configure`), [firebaseDisponivel] fica false e a tela
/// avisa o usuário em vez de quebrar o app.
class FaleConoscoService {
  FaleConoscoService._();

  static bool firebaseDisponivel = false;

  static Future<void> enviar({
    required String assunto,
    required String email,
    required String comentario,
    required String perfil,
  }) {
    if (!firebaseDisponivel) {
      throw StateError('Firebase não configurado');
    }
    return FirebaseFirestore.instance.collection('fale_conosco').add({
      'assunto': assunto,
      'email': email,
      'comentario': comentario,
      'perfil': perfil,
      'data': FieldValue.serverTimestamp(),
    });
  }
}
