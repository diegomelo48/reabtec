import 'package:flutter/material.dart';
import '../theme/app_colors.dart';
import '../widgets/secao_card.dart';

/// Termos de Uso e Política de Privacidade (versão sem conta/login).
class TermosScreen extends StatelessWidget {
  const TermosScreen({super.key});

  static const _secoes = <_Secao>[
    _Secao("1. Aceitação dos Termos",
        "O uso do aplicativo REAP Pós-Covid 19 implica a aceitação destes Termos de Uso e desta Política de Privacidade. Caso você não concorde com qualquer disposição aqui prevista, não deverá utilizar o aplicativo. Menores de 18 anos devem utilizar o aplicativo somente com autorização e supervisão de um responsável legal."),
    _Secao("2. Sobre o Aplicativo",
        "O REAP Pós-Covid 19 é uma ferramenta de apoio informativo e de encaminhamento, que disponibiliza conteúdo educativo sobre a Covid longa, o acesso ao agendamento de consultas do Programa de Atenção Integral à Saúde de Pacientes Pós-Covid-19 e um canal de contato com a equipe responsável. O aplicativo não realiza diagnósticos, não substitui consultas médicas presenciais e não deve ser utilizado como única fonte para decisões de saúde."),
    _Secao("3. Escolha do Perfil de Uso",
        "O aplicativo não exige criação de conta, login ou senha. Na primeira abertura, você escolhe se utiliza o aplicativo como Paciente ou como Profissional de Saúde. Essa escolha é armazenada apenas no seu próprio aparelho e pode ser alterada a qualquer momento na tela \"Meu Perfil\"."),
    _Secao("4. Uso Adequado do Aplicativo",
        "Ao utilizar o aplicativo, você concorda em: (a) fornecer informações verdadeiras ao preencher o formulário de agendamento e o canal \"Fale Conosco\"; (b) não utilizar o aplicativo para fins ilícitos, ofensivos ou que violem direitos de terceiros; (c) não tentar comprometer a segurança do sistema; e (d) utilizar o canal \"Fale Conosco\" de forma respeitosa e apropriada."),
    _Secao("5. Conteúdo e Propriedade Intelectual",
        "Os textos, imagens, logotipos, ilustrações e demais conteúdos disponibilizados no aplicativo são de propriedade da equipe responsável pelo Programa de Atenção Integral à Saúde de Pacientes Pós-Covid-19 e/ou da Universidade do Estado do Pará (UEPA), sendo protegidos pela legislação de direitos autorais e propriedade intelectual. É vedada a reprodução, distribuição ou uso comercial desse conteúdo sem autorização prévia por escrito."),
    _Secao("6. Isenção de Responsabilidade Médica",
        "As informações disponibilizadas no aplicativo têm caráter educativo e orientativo, não configurando consulta, diagnóstico, prescrição ou qualquer outra forma de atendimento médico à distância. Em caso de emergência ou piora dos sintomas, procure imediatamente atendimento médico presencial ou os serviços de urgência/emergência do SUS. A equipe do Programa não se responsabiliza por decisões tomadas exclusivamente com base no conteúdo do aplicativo, sem acompanhamento profissional adequado."),
    _Secao("7. Alterações destes Termos",
        "Estes Termos de Uso e Política de Privacidade podem ser atualizados periodicamente, para refletir melhorias no aplicativo ou mudanças na legislação aplicável. O uso continuado após eventuais alterações representa a concordância com os novos termos."),
    _Secao("8. Dados Pessoais Coletados",
        "O aplicativo não coleta nome, senha ou outros dados de cadastro. A escolha de perfil (Paciente ou Profissional de Saúde) fica salva somente no seu aparelho. Se você utilizar o canal \"Fale Conosco\", coletamos o e-mail e o texto que você digitar, o assunto escolhido e o perfil selecionado. O agendamento de consultas é feito por meio de um formulário do Google (Google Forms), que coleta os dados que você preencher e está sujeito à política de privacidade do Google. Não coletamos dados de localização nem contatos do dispositivo."),
    _Secao("9. Finalidade do Tratamento de Dados",
        "Os dados são utilizados exclusivamente para: (a) adaptar a identificação do perfil de uso no aplicativo; (b) permitir o agendamento de consultas e exames junto ao Programa de Atenção Integral à Saúde de Pacientes Pós-Covid-19; (c) possibilitar contato entre você e a equipe responsável, por meio do canal \"Fale Conosco\"; e (d) fins estatísticos e de pesquisa acadêmica, sempre de forma anonimizada, no âmbito do Programa de Pós-Graduação em Biologia Parasitária na Amazônia (UEPA/Instituto Evandro Chagas)."),
    _Secao("10. Compartilhamento de Dados",
        "Os dados que você enviar podem ser compartilhados, exclusivamente para as finalidades descritas nestes Termos, com: (a) a equipe multiprofissional do Programa de Atenção Integral à Saúde de Pacientes Pós-Covid-19 (UEAFTO/CER III - UEPA/CCBS), para fins de atendimento e agendamento; e (b) prestadores de serviços de infraestrutura tecnológica (como banco de dados em nuvem e Google Forms) estritamente necessários ao funcionamento do aplicativo. Não vendemos, alugamos ou compartilhamos seus dados com terceiros para fins de publicidade."),
    _Secao("11. Armazenamento e Segurança",
        "Adotamos medidas técnicas e administrativas razoáveis para proteger os dados enviados contra acessos não autorizados, perda, alteração ou divulgação indevida, incluindo controle de acesso às bases de dados. Apesar dos esforços empregados, nenhum sistema é totalmente livre de riscos."),
    _Secao("12. Seus Direitos como Titular de Dados (LGPD)",
        "Nos termos da Lei Geral de Proteção de Dados Pessoais (Lei nº 13.709/2018 - LGPD), você tem direito a: confirmar a existência de tratamento de seus dados; acessar seus dados; corrigir dados incompletos, inexatos ou desatualizados; solicitar a anonimização, bloqueio ou eliminação de dados desnecessários ou tratados em desconformidade com a lei; solicitar a portabilidade dos seus dados; revogar o consentimento a qualquer momento; e solicitar a exclusão dos dados pessoais tratados com base no seu consentimento, ressalvadas hipóteses de guarda obrigatória previstas em lei. Esses direitos podem ser exercidos pelos canais de contato indicados na seção 14."),
    _Secao("13. Retenção e Exclusão de Dados",
        "As mensagens enviadas pelo \"Fale Conosco\" e os dados do formulário de agendamento serão mantidos pelo período necessário para cumprir as finalidades descritas nestes Termos, ou conforme exigido por obrigações legais e regulatórias aplicáveis a registros de pesquisa e de atendimento em saúde. Você pode solicitar a exclusão desses dados a qualquer momento, observadas eventuais exigências legais de retenção. Os dados guardados no aparelho (escolha de perfil) são removidos ao desinstalar o aplicativo ou limpar os dados do app."),
    _Secao("14. Encarregado de Dados (DPO) e Contato",
        "Em caso de dúvidas sobre estes Termos de Uso, sobre a Política de Privacidade ou para exercer seus direitos como titular de dados pessoais, entre em contato com o Encarregado de Proteção de Dados (DPO) responsável pelo aplicativo, ou utilize o canal \"Fale Conosco\" disponível no próprio aplicativo.\n[Substituir por: nome do Encarregado de Dados (DPO), e-mail institucional e telefone/WhatsApp de contato oficial.]"),
    _Secao("15. Disposições Finais",
        "Estes Termos de Uso e Política de Privacidade são regidos pela legislação brasileira, em especial pela Lei Geral de Proteção de Dados Pessoais (Lei nº 13.709/2018) e pelo Marco Civil da Internet (Lei nº 12.965/2014). Fica eleito o foro da Comarca de Belém, Estado do Pará, para dirimir eventuais controvérsias decorrentes destes Termos."),
  ];

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(title: const Text('Termos de Uso')),
      body: FundoCinza(
        child: SingleChildScrollView(
          padding: const EdgeInsets.only(top: 16, bottom: 24),
          child: Column(
            children: [
              SecaoCard(
                titulo: 'Termos de Uso e Política de Privacidade',
                children: [
                  const Text(
                    'Última atualização: dezembro de 2026',
                    style: TextStyle(color: AppColors.azulMedio, fontSize: 12, fontStyle: FontStyle.italic),
                  ),
                  const SizedBox(height: 12),
                  const TextoCorpo(
                    'Estes Termos de Uso e Política de Privacidade regulam o uso do aplicativo REAP Pós-Covid 19, vinculado ao Programa de Atenção Integral à Saúde de Pacientes Pós-Covid-19 da Unidade de Ensino e Assistência em Fisioterapia e Terapia Ocupacional (UEAFTO/CER III), da Universidade do Estado do Pará (UEPA). Ao escolher seu perfil e utilizar o aplicativo, você declara que leu, compreendeu e concorda com os termos abaixo.',
                    espacoAbaixo: 14,
                  ),
                  const Divider(color: AppColors.cinzaLinha, height: 24),
                  for (final s in _secoes) ...[
                    Text(s.titulo,
                        style: const TextStyle(color: AppColors.textoTitulo, fontSize: 16, fontWeight: FontWeight.bold)),
                    const SizedBox(height: 6),
                    TextoCorpo(s.texto, espacoAbaixo: 16),
                  ],
                ],
              ),
            ],
          ),
        ),
      ),
    );
  }
}

class _Secao {
  final String titulo;
  final String texto;
  const _Secao(this.titulo, this.texto);
}
