import 'package:go_router/go_router.dart';
import 'package:material_ui/material_ui.dart';

import '../../../domain/brasilia_time.dart';
import '../../../domain/models/complaint.dart';
import '../../../domain/models/local_records.dart';
import '../../../routing/routes.dart';
import '../../complaints/view_models/complaint_view_model.dart';
import '../../complaints/widgets/complaint_tags.dart';
import '../../complaints/widgets/fact_forms.dart';
import '../../core/app_theme.dart';
import '../../core/confirm.dart';
import '../../core/empty_state.dart';
import '../../core/feedback.dart';
import '../../core/form_sheet.dart';
import '../../core/labels.dart';
import '../../core/page_body.dart';
import '../../core/sheet.dart';

/// Contatos enviados e os que ainda estão só neste aparelho.
class ContactSection extends StatelessWidget {
  const ContactSection({
    super.key,
    required this.viewModel,
    required this.details,
  });

  final ComplaintViewModel viewModel;
  final ComplaintDetails details;

  @override
  Widget build(BuildContext context) {
    final sent = details.sent?.contacts ?? const <Contact>[];
    final isEditable = !(details.sent?.isResolved ?? false);
    return Column(
      crossAxisAlignment: CrossAxisAlignment.stretch,
      children: [
        const SectionTitle('Contatos'),
        const SizedBox(height: 12),
        if (sent.isEmpty && details.contacts.isEmpty)
          const EmptyState(
            icon: Icons.forum_outlined,
            message: 'Registre cada ligação, chat ou mensagem com o protocolo.',
          ),
        for (final contact in sent)
          _ContactSlip(
            protocolNumber: contact.protocolNumber,
            channel: contact.channel,
            occurredAt: contact.occurredAt,
            attendantName: contact.attendantName,
            notes: contact.notes,
            footer: _SentFooter(
              viewModel: viewModel,
              contact: contact,
              isEditable: isEditable,
            ),
          ),
        for (final contact in details.contacts)
          _ContactSlip(
            protocolNumber: contact.draft.protocolNumber,
            channel: contact.draft.channel,
            occurredAt: contact.draft.occurredAt,
            attendantName: contact.draft.attendantName,
            notes: contact.draft.notes,
            footer: _PendingFooter(viewModel: viewModel, contact: contact),
          ),
        if (isEditable) ...[
          const SizedBox(height: 12),
          OutlinedButton(
            onPressed: () => context.push(Routes.newContact(viewModel.id)),
            child: const Text('Registrar contato'),
          ),
        ],
      ],
    );
  }
}

class _ContactSlip extends StatelessWidget {
  const _ContactSlip({
    required this.protocolNumber,
    required this.channel,
    required this.occurredAt,
    required this.attendantName,
    required this.notes,
    required this.footer,
  });

  final String? protocolNumber;
  final ContactChannel channel;
  final DateTime occurredAt;
  final String? attendantName;
  final String? notes;
  final Widget footer;

  @override
  Widget build(BuildContext context) {
    final attendant = attendantName == null ? '' : ', com $attendantName';
    return Padding(
      padding: const EdgeInsets.only(bottom: 12),
      child: Sheet(
        children: [
          SheetHeader(
            leading: IconTile(channelIcon(channel)),
            children: [
              Text(
                protocolNumber ?? 'Sem protocolo',
                style: context.texts.titleLarge?.copyWith(
                  fontFamily: monospace,
                ),
              ),
              Text(
                '${channelLabels[channel]}, ${formatDateTime(occurredAt)}'
                '$attendant',
              ),
              if (notes case final notes?) ...[
                const SizedBox(height: 8),
                Text(notes, style: TextStyle(color: context.colors.muted)),
              ],
            ],
          ),
          if (protocolNumber case final protocol?)
            Align(
              alignment: Alignment.centerLeft,
              child: TextButton(
                onPressed: () =>
                    copyText(context, protocol, 'Protocolo copiado.'),
                child: const Text('Copiar protocolo'),
              ),
            ),
          footer,
        ],
      ),
    );
  }
}

class _SentFooter extends StatelessWidget {
  const _SentFooter({
    required this.viewModel,
    required this.contact,
    required this.isEditable,
  });

  final ComplaintViewModel viewModel;
  final Contact contact;
  final bool isEditable;

  Future<void> _remove(BuildContext context) async {
    final isConfirmed = await confirm(
      context,
      title: 'Remover contato?',
      message: 'O protocolo e as anotações deste contato serão apagados.',
      action: 'Remover',
    );
    if (isConfirmed && context.mounted) {
      await announce(
        context,
        viewModel.removeContact,
        viewModel.removeContact.execute(contact.id),
        success: 'Contato removido.',
      );
    }
  }

  @override
  Widget build(BuildContext context) {
    final requestedAt = contact.recordingRequestedAt;
    return Column(
      crossAxisAlignment: CrossAxisAlignment.stretch,
      children: [
        if (requestedAt != null)
          Padding(
            padding: const EdgeInsets.only(top: 8),
            child: Text('Gravação pedida em ${formatDateTime(requestedAt)}'),
          ),
        if (isEditable) ...[
          const SheetDivider(),
          Wrap(
            spacing: 8,
            children: [
              if (requestedAt == null)
                TextButton(
                  onPressed: () => showFormSheet(
                    context,
                    title: 'Pedi a gravação',
                    builder: (_) => RecordingRequestForm(
                      viewModel: viewModel,
                      contactId: contact.id,
                    ),
                  ),
                  child: const Text('Pedi a gravação'),
                ),
              TextButton(
                style: TextButton.styleFrom(
                  foregroundColor: context.colors.stampInk,
                ),
                onPressed: () => _remove(context),
                child: const Text('Remover contato'),
              ),
            ],
          ),
        ],
      ],
    );
  }
}

class _PendingFooter extends StatelessWidget {
  const _PendingFooter({required this.viewModel, required this.contact});

  final ComplaintViewModel viewModel;
  final PendingContact contact;

  Future<void> _discard(BuildContext context) async {
    final isConfirmed = await confirm(
      context,
      title: 'Descartar contato?',
      message: 'Ele será apagado deste aparelho.',
      action: 'Descartar',
    );
    if (isConfirmed && context.mounted) {
      await announce(
        context,
        viewModel.discard,
        viewModel.discard.execute(contact.id),
        success: 'Contato descartado.',
      );
    }
  }

  @override
  Widget build(BuildContext context) => Column(
    crossAxisAlignment: CrossAxisAlignment.stretch,
    children: [
      const SizedBox(height: 8),
      Align(
        alignment: Alignment.centerLeft,
        child: PendingTag(rejection: contact.rejection),
      ),
      if (contact.rejection case final rejection?) ...[
        const SizedBox(height: 12),
        RejectionPanel(
          rejection: rejection,
          onCorrect: () =>
              context.push(Routes.correctContact(viewModel.id, contact.id)),
          onDiscard: () => _discard(context),
        ),
      ],
    ],
  );
}
