# REAP Pós-Covid 19 — Projeto Flutter (Android + iOS)

## Como o app funciona agora
- **Sem login e sem cadastro.** Na **primeira vez** que o app abre, aparece só a tela
  **"Como você deseja usar o aplicativo?"** com duas opções: **Paciente** ou **Profissional de Saúde**.
- A escolha fica salva **no aparelho** (`shared_preferences`). Nas próximas aberturas, o app vai direto para a Home.
- Para mudar: Home → ícone de perfil → **Trocar perfil**.
- Telas: Splash, Escolha de Perfil, Home, Perfil, Apresentação do Aplicativo, Órgãos Atingidos e Sintomas
  (Protocolos), Agendamento (Google Forms), Fale Conosco, Sobre, Termos de Uso.
- Todos os textos (Protocolos, Sobre, Apresentação) são os mesmos do app Android.

## Passo a passo para rodar

Este ZIP contém o código (`lib/`), `pubspec.yaml` e `assets/`. As pastas nativas `android/` e `ios/`
são geradas pelo Flutter na sua máquina (não dá para criá-las sem o SDK instalado):

```bash
# 1) Crie o projeto-base e copie estes arquivos por cima
flutter create --org com.reabtec --project-name reap_pos_covid reap_pos_covid
#   -> copie para dentro de reap_pos_covid/: lib/, assets/, pubspec.yaml, analysis_options.yaml
#      (substituindo os que o flutter create gerou)

cd reap_pos_covid

# 2) Copie as imagens e animações que faltam (veja assets/images/LEIA-ME.txt e assets/lottie/LEIA-ME.txt).
#    O logotipo.png já está incluído; o app_icone.png incluído é PROVISÓRIO - troque pelo seu.

# 3) Dependências
flutter pub get

# 4) Rodar
flutter run
```

O app já roda **sem Firebase** — só o envio do *Fale Conosco* fica indisponível (mostra um aviso).

## Ativar o Fale Conosco (Firebase / Firestore)
```bash
dart pub global activate flutterfire_cli
flutterfire configure      # escolha o MESMO projeto Firebase do app Android; marque android e ios
```
Isso substitui o `lib/firebase_options.dart` provisório. As mensagens são gravadas na coleção
**`fale_conosco`** (campos: assunto, email, comentario, perfil, data).

⚠️ Como não há login, as regras do Firestore precisam permitir **criar** documentos nessa coleção sem
autenticação (e, de preferência, bloquear leitura pública):
```
rules_version = '2';
service cloud.firestore {
  match /databases/{database}/documents {
    match /fale_conosco/{doc} {
      allow create: if request.resource.data.keys().hasOnly(
        ['assunto','email','comentario','perfil','data']);
      allow read, update, delete: if false;
    }
  }
}
```
(Considere também ativar o **Firebase App Check** para reduzir spam.)

## Publicar na App Store (iOS)
Só é possível a partir de um **Mac com Xcode**:
1. `cd ios && pod install && cd ..`
2. Abra `ios/Runner.xcworkspace` no Xcode → defina o **Bundle Identifier** e o **Team** (conta Apple Developer, US$ 99/ano).
3. Ícone: use `flutter_launcher_icons` (opcional) com `assets/images/app_icone.png`.
4. `flutter build ipa` e envie pelo Xcode/Transporter ao App Store Connect.

A Apple exige **Política de Privacidade com URL pública** e o preenchimento do questionário de
privacidade no App Store Connect. Revise também o texto dos Termos (veja abaixo).

Android: `flutter build appbundle` gera o `.aab` para o Google Play.

## Atenção
- O texto de **Termos de Uso / Privacidade** é um **rascunho** (já adaptado para o app sem conta/senha).
  Faça revisão jurídica e preencha os dados do **DPO** (seção 14) antes de publicar.
- Não consegui compilar o Flutter aqui (sem SDK/pub.dev no ambiente). Conferi imports, classes e a
  sintaxe manualmente; o primeiro `flutter run` é o teste real — se aparecer qualquer erro, me envie.
- O projeto Android (Java/XML) **não** foi alterado nesta etapa; o login/cadastro dele continua existindo.
