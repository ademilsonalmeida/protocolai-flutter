import 'package:flutter/services.dart';
import 'package:go_router/go_router.dart';
import 'package:material_ui/material_ui.dart';

import '../../../routing/routes.dart';
import '../../core/app_theme.dart';
import '../../core/page_body.dart';
import '../../core/sheet.dart';

const _limits = {
  'Resposta à reclamação': '7 dias',
  'Suspensão de cobrança contestada': '48 horas',
  'Envio do histórico do atendimento': '5 dias úteis',
  'Guarda da gravação': '90 dias',
};

/// Apresentação do aplicativo para quem ainda não entrou.
class LandingScreen extends StatelessWidget {
  const LandingScreen({super.key});

  @override
  Widget build(BuildContext context) => AnnotatedRegion(
    // Nas outras telas, quem ajusta a barra de status é a AppBar.
    value:
        (Theme.of(context).brightness == Brightness.light
                ? SystemUiOverlayStyle.dark
                : SystemUiOverlayStyle.light)
            .copyWith(statusBarColor: Colors.transparent),
    child: Scaffold(
      body: PageBody(
        children: [
          const SizedBox(height: 24),
          Text(
            'Protocolaí',
            style: context.texts.titleLarge?.copyWith(
              color: context.colors.pen,
            ),
          ),
          const SizedBox(height: 24),
          Semantics(
            header: true,
            child: Text(
              'A empresa tem prazo. Você tem o protocolo.',
              style: context.texts.displaySmall,
            ),
          ),
          const SizedBox(height: 16),
          Text(
            'Registre cada atendimento, mesmo sem internet, e veja quando o '
            'prazo do SAC vence.',
            style: context.texts.bodyLarge?.copyWith(
              color: context.colors.muted,
            ),
          ),
          const SizedBox(height: 28),
          FilledButton(
            onPressed: () => context.push(Routes.registration),
            child: const Text('Criar conta'),
          ),
          const SizedBox(height: 12),
          OutlinedButton(
            onPressed: () => context.push(Routes.login),
            child: const Text('Entrar'),
          ),
          const SizedBox(height: 36),
          const _SampleSlip(),
          const SizedBox(height: 36),
          const _LimitList(),
        ],
      ),
    ),
  );
}

class _SampleSlip extends StatelessWidget {
  const _SampleSlip();

  @override
  Widget build(BuildContext context) => Sheet(
    children: [
      Text(
        'Exemplo de registro',
        style: context.texts.bodySmall?.copyWith(color: context.colors.muted),
      ),
      Text(
        '2026 0847 1530',
        style: context.texts.headlineSmall?.copyWith(fontFamily: monospace),
      ),
      const Text('Cobrança em dobro na fatura'),
      const SizedBox(height: 14),
      const Perforation(),
      const SizedBox(height: 14),
      const FactList({
        'Contato': 'Telefone, 9 de novembro, 14:20',
        'Base legal': 'Decreto 13.135/2026, art. 21',
      }),
      const Align(
        alignment: Alignment.centerLeft,
        child: StatusTag('Vencido em 16 de novembro', tone: Tone.danger),
      ),
    ],
  );
}

class _LimitList extends StatelessWidget {
  const _LimitList();

  @override
  Widget build(BuildContext context) => Column(
    crossAxisAlignment: CrossAxisAlignment.stretch,
    children: [
      const SectionTitle('Prazos que o Protocolaí acompanha'),
      const SizedBox(height: 8),
      Text(
        'Valem para serviços regulados, bancos e pagamentos digitais, conforme '
        'o Decreto 13.135/2026. Fatos anteriores seguem o decreto da época.',
        style: TextStyle(color: context.colors.muted),
      ),
      const SizedBox(height: 16),
      FactList(_limits),
      const SizedBox(height: 8),
      Text(
        'O Protocolaí organiza informações. Ele não presta orientação jurídica '
        'nem redige petições.',
        style: context.texts.bodySmall?.copyWith(color: context.colors.muted),
      ),
    ],
  );
}
