import 'package:flutter/foundation.dart';

import '../../../data/repositories/evidence_repository.dart';
import '../../../data/services/file_picker_service.dart';
import '../../../domain/local_file.dart';
import '../../../utils/app_failure.dart';
import '../../../utils/command.dart';
import '../../../utils/result.dart';

const maxEvidenceMegabytes = 10;
const _extensions = ['png', 'jpg', 'jpeg', 'webp', 'pdf', 'mp3', 'm4a', 'ogg'];

enum EvidenceSource { camera, gallery, files }

class NewEvidenceViewModel extends ChangeNotifier {
  NewEvidenceViewModel({
    required this.complaintId,
    required this._evidences,
    required this._picker,
  });

  final String complaintId;
  final EvidenceRepository _evidences;
  final FilePickerService _picker;
  LocalFile? _file;

  /// Troca o arquivo escolhido; desistir mantém o anterior.
  late final choose = Command1<void, EvidenceSource>(_choose);
  late final attach = Command1<void, String>(
    (description) => _evidences.attach(complaintId, _file!, description),
  );

  LocalFile? get file => _file;

  Future<Result<void>> _choose(EvidenceSource source) async {
    final chosen = await switch (source) {
      EvidenceSource.camera => _picker.takePhoto(),
      EvidenceSource.gallery => _picker.pickImage(),
      EvidenceSource.files => _picker.pickFile(_extensions),
    };
    if (chosen == null) {
      return const Ok(null);
    }

    if (chosen.length > maxEvidenceMegabytes * 1024 * 1024) {
      return const Failure(
        InvalidInputFailure(
          'O arquivo passa de $maxEvidenceMegabytes MB. Escolha um menor.',
        ),
      );
    }

    _file = chosen;
    return const Ok(null);
  }

  @override
  void dispose() {
    choose.dispose();
    attach.dispose();
    super.dispose();
  }
}
