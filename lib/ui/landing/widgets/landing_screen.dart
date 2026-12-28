import 'package:flutter/services.dart';
import 'package:go_router/go_router.dart';
import 'package:material_ui/material_ui.dart';

import '../../../domain/models/complaint.dart';
import '../../../routing/routes.dart';
import '../../core/app_theme.dart';
import '../../core/band.dart';
import '../../core/brand.dart';
import '../../core/labels.dart';
import '../../core/page_body.dart';
import '../../core/sheet.dart';

const _limits = {
  DeadlineKind.providerResponse: ('Resposta à reclamação', '7 dias'),
  DeadlineKind.chargeSuspension: (
    'Suspensão de cobrança contestada',
    '48 horas',
  ),
  DeadlineKind.historyDelivery: (
    'Envio do histórico do atendimento',
    '5 dias úteis',
  ),
  DeadlineKind.recordingRetention: ('Guarda da gravação', '90 dias'),
};

/// Apresentação do aplicativo para quem ainda não entrou.
class LandingScreen extends StatelessWidget {
  const LandingScreen({super.key});

  /// Quanto o exemplo avança para fora da faixa.
  static const _overlap = 120.0;

  @override
  Widget build(BuildContext context) => AnnotatedRegion<SystemUiOverlayStyle>(
    // Nas outras telas, quem ajusta a barra de status é a AppBar.
    value: bandOverlayStyle,
    child: Scaffold(
      // A área da barra de status continua verde quando a tela rola.
      backgroundColor: context.colors.band,
      body: SafeArea(
        bottom: false,
        child: ColoredBox(
          color: context.colors.desk,
          child: SizedBox.expand(
            child: SingleChildScrollView(
              child: Column(
                children: [
                  const Stack(
                    children: [
                      Positioned.fill(
                        bottom: _overlap,
                        child: Band(hasTopBubble: false),
                      ),
                      _Readable(children: [_Introduction(), _SampleSlip()]),
                    ],
                  ),
                  const SizedBox(height: 32),
                  const _Readable(children: [_LimitList()]),
                  SizedBox(height: 32 + MediaQuery.paddingOf(context).bottom),
                ],
              ),
            ),
          ),
        ),
      ),
    ),
  );
}

/// Coluna centralizada, com margens e largura de leitura confortável.
class _Readable extends StatelessWidget {
  const _Readable({required this.children});

  final List<Widget> children;

  @override
  Widget build(BuildContext context) => Center(
    child: Container(
      constraints: const BoxConstraints(maxWidth: 672),
      padding: const EdgeInsets.symmetric(horizontal: 16),
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.stretch,
        children: children,
      ),
    ),
  );
}

class _Introduction extends StatelessWidget {
  const _Introduction();

  @override
  Widget build(BuildContext context) {
    final colors = context.colors;
    return Column(
      crossAxisAlignment: CrossAxisAlignment.stretch,
      children: [
        const SizedBox(height: 24),
        Center(child: Brand(color: colors.onBand)),
        const SizedBox(height: 28),
        Semantics(
          header: true,
          child: Text(
            'A empresa tem prazo. Você tem o protocolo.',
            textAlign: TextAlign.center,
            style: context.texts.displaySmall?.copyWith(
              color: colors.onBand,
              fontSize: 30,
            ),
          ),
        ),
        const SizedBox(height: 14),
        Text(
          'Registre cada atendimento, mesmo sem internet, e veja quando o '
          'prazo do SAC vence.',
          textAlign: TextAlign.center,
          style: context.texts.bodyLarge?.copyWith(color: colors.onBand),
        ),
        const SizedBox(height: 24),
        FilledButton(
          style: FilledButton.styleFrom(
            backgroundColor: colors.onBand,
            foregroundColor: colors.band,
          ),
          onPressed: () => context.push(Routes.registration),
          child: const Text('Criar conta'),
        ),
        const SizedBox(height: 12),
        OutlinedButton(
          style: OutlinedButton.styleFrom(
            foregroundColor: colors.onBand,
            side: BorderSide(color: colors.onBand),
          ),
          onPressed: () => context.push(Routes.login),
          child: const Text('Entrar'),
        ),
        const SizedBox(height: 28),
      ],
    );
  }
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
      const SizedBox(height: 8),
      SheetHeader(
        leading: const IconTile(Icons.mark_chat_read_outlined),
        children: [
          Text(
            '2026 0847 1530',
            style: context.texts.titleLarge?.copyWith(fontFamily: monospace),
          ),
          const Text('Cobrança em dobro na fatura'),
        ],
      ),
      const SheetDivider(),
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
      for (final MapEntry(key: kind, value: (fact, limit)) in _limits.entries)
        Padding(
          padding: const EdgeInsets.only(bottom: 12),
          child: _LimitTile(icon: deadlineIcon(kind), fact: fact, limit: limit),
        ),
      const SizedBox(height: 4),
      Text(
        'O Protocolaí organiza informações. Ele não presta orientação jurídica '
        'nem redige petições.',
        style: context.texts.bodySmall?.copyWith(color: context.colors.muted),
      ),
    ],
  );
}

class _LimitTile extends StatelessWidget {
  const _LimitTile({
    required this.icon,
    required this.fact,
    required this.limit,
  });

  final IconData icon;
  final String fact;
  final String limit;

  @override
  Widget build(BuildContext context) => MergeSemantics(
    child: Container(
      padding: const EdgeInsets.all(16),
      decoration: BoxDecoration(
        color: context.colors.mint,
        border: Border.all(color: context.colors.line),
        borderRadius: BorderRadius.circular(8),
      ),
      child: Row(
        spacing: 16,
        children: [
          Icon(icon, size: 32, color: context.colors.pen),
          Expanded(
            child: Column(
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                Text(
                  limit,
                  style: context.texts.titleMedium?.copyWith(
                    color: context.colors.penStrong,
                  ),
                ),
                Text(fact),
              ],
            ),
          ),
        ],
      ),
    ),
  );
}
