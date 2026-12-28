import 'dart:io';

import 'package:go_router/go_router.dart';
import 'package:material_ui/material_ui.dart';
import 'package:provider/provider.dart';

import '../../../data/services/share_service.dart';
import '../../../domain/brasilia_time.dart';
import '../../../domain/models/complaint.dart';
import '../../../routing/routes.dart';
import '../../../utils/command.dart';
import '../../complaints/view_models/complaint_view_model.dart';
import '../../core/app_theme.dart';
import '../../core/confirm.dart';
import '../../core/empty_state.dart';
import '../../core/feedback.dart';
import '../../core/labels.dart';
import '../../core/page_body.dart';
import '../../core/sheet.dart';

/// Provas anexadas e o dossiê que as reúne.
class EvidenceSection extends StatelessWidget {
  const EvidenceSection({
    super.key,
    required this.viewModel,
    required this.complaint,
  });

  final ComplaintViewModel viewModel;
  final Complaint complaint;

  @override
  Widget build(BuildContext context) => Column(
    crossAxisAlignment: CrossAxisAlignment.stretch,
    children: [
      const SectionTitle('Provas'),
      const SizedBox(height: 12),
      if (complaint.evidences.isEmpty)
        const EmptyState(
          icon: Icons.attach_file,
          message: 'Anexe prints, faturas, gravações ou documentos.',
        ),
      for (final evidence in complaint.evidences)
        _EvidenceCard(
          viewModel: viewModel,
          evidence: evidence,
          isEditable: !complaint.isResolved,
        ),
      if (!complaint.isResolved) ...[
        const SizedBox(height: 12),
        OutlinedButton(
          onPressed: () => context.push(Routes.newEvidence(complaint.id)),
          child: const Text('Anexar prova'),
        ),
      ],
      const SizedBox(height: 28),
      _Dossier(viewModel: viewModel),
    ],
  );
}

class _EvidenceCard extends StatelessWidget {
  const _EvidenceCard({
    required this.viewModel,
    required this.evidence,
    required this.isEditable,
  });

  final ComplaintViewModel viewModel;
  final Evidence evidence;
  final bool isEditable;

  Future<void> _remove(BuildContext context) async {
    final isConfirmed = await confirm(
      context,
      title: 'Remover prova?',
      message: 'O arquivo será apagado e sairá do dossiê.',
      action: 'Remover',
    );
    if (isConfirmed && context.mounted) {
      await announce(
        context,
        viewModel.removeEvidence,
        viewModel.removeEvidence.execute(evidence.id),
        success: 'Prova removida.',
      );
    }
  }

  @override
  Widget build(BuildContext context) {
    final small = context.texts.bodySmall?.copyWith(
      color: context.colors.muted,
    );
    return Padding(
      padding: const EdgeInsets.only(bottom: 12),
      child: Sheet(
        children: [
          SheetHeader(
            leading: const IconTile(Icons.attach_file),
            children: [
              Text(evidence.fileName, style: context.texts.titleMedium),
              if (evidence.description case final description?)
                Text(description),
              const SizedBox(height: 6),
              Text(
                '${formatSize(evidence.sizeInBytes)}, anexada em '
                '${formatDateTime(evidence.uploadedAt)}',
                style: small,
              ),
              const SizedBox(height: 4),
              Text(
                'SHA-256 ${evidence.sha256}',
                style: small?.copyWith(fontFamily: monospace, fontSize: 12),
              ),
            ],
          ),
          const SheetDivider(),
          Wrap(
            spacing: 8,
            children: [
              _ShareButton(
                label: 'Compartilhar',
                command: viewModel.downloadEvidence,
                download: () => viewModel.downloadEvidence.execute(evidence),
              ),
              if (isEditable)
                TextButton(
                  style: TextButton.styleFrom(
                    foregroundColor: context.colors.stampInk,
                  ),
                  onPressed: () => _remove(context),
                  child: const Text('Remover prova'),
                ),
            ],
          ),
        ],
      ),
    );
  }
}

class _Dossier extends StatelessWidget {
  const _Dossier({required this.viewModel});

  final ComplaintViewModel viewModel;

  @override
  Widget build(BuildContext context) => Sheet(
    children: [
      SheetHeader(
        leading: const IconTile(Icons.picture_as_pdf_outlined),
        children: [
          const SectionTitle('Dossiê'),
          const SizedBox(height: 6),
          Text(
            'PDF com a linha do tempo, os prazos e a lista de provas. Não é '
            'petição nem orientação jurídica.',
            style: TextStyle(color: context.colors.muted),
          ),
        ],
      ),
      const SheetDivider(),
      Align(
        alignment: Alignment.centerLeft,
        child: _ShareButton(
          label: 'Compartilhar dossiê',
          command: viewModel.downloadDossier,
          download: viewModel.downloadDossier.execute,
        ),
      ),
    ],
  );
}

/// Baixa um arquivo e abre a folha de compartilhamento do sistema.
class _ShareButton extends StatelessWidget {
  const _ShareButton({
    required this.label,
    required this.command,
    required this.download,
  });

  final String label;
  final Command<File> command;
  final Future<void> Function() download;

  Future<void> _share(BuildContext context) {
    final service = context.read<ShareService>();
    final box = context.findRenderObject()! as RenderBox;
    final origin = box.localToGlobal(Offset.zero) & box.size;
    return announce(
      context,
      command,
      download(),
      onDone: (file) => service.share(file, origin),
    );
  }

  @override
  Widget build(BuildContext context) => ListenableBuilder(
    listenable: command,
    builder: (context, _) => TextButton(
      onPressed: command.isRunning ? null : () => _share(context),
      child: Text(command.isRunning ? 'Baixando…' : label),
    ),
  );
}
