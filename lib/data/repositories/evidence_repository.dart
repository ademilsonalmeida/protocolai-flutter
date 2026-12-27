import 'dart:io';

import '../../domain/local_file.dart';
import '../../domain/models/complaint.dart';
import '../../utils/result.dart';
import '../services/api_client.dart';
import '../services/authorized_api.dart';
import '../services/complaint_loader.dart';
import '../services/download_folder.dart';

/// Provas e dossiê. Tudo aqui exige conexão.
abstract interface class EvidenceRepository {
  Future<Result<void>> attach(
    String complaintId,
    LocalFile file,
    String description,
  );

  Future<Result<void>> remove(String complaintId, String evidenceId);

  /// Baixa a prova para um arquivo temporário.
  Future<Result<File>> download(String complaintId, Evidence evidence);

  Future<Result<File>> downloadDossier(String complaintId);
}

class EvidenceRepositoryRemote implements EvidenceRepository {
  const EvidenceRepositoryRemote({
    required this._api,
    required this._loader,
    required this._downloads,
  });

  static const _uploadTimeout = Duration(seconds: 60);
  static const _downloadTimeout = Duration(minutes: 5);

  final AuthorizedApi _api;
  final ComplaintLoader _loader;
  final DownloadFolder _downloads;

  // O arquivo segue como está: qualquer recompressão mudaria o SHA-256 que
  // identifica a prova.
  @override
  Future<Result<void>> attach(
    String complaintId,
    LocalFile file,
    String description,
  ) async {
    final result = await _api.run(
      ApiRequest(
        'POST',
        '/complaints/$complaintId/evidences',
        upload: ApiUpload(file, fields: {'description': description}),
        timeout: _uploadTimeout,
      ),
    );
    return _reloadAfter(result, complaintId);
  }

  @override
  Future<Result<void>> remove(String complaintId, String evidenceId) async {
    final path = '/complaints/$complaintId/evidences/$evidenceId';
    return _reloadAfter(
      await _api.run(ApiRequest('DELETE', path)),
      complaintId,
    );
  }

  @override
  Future<Result<File>> download(String complaintId, Evidence evidence) =>
      _download(
        '/complaints/$complaintId/evidences/${evidence.id}/content',
        evidence.fileName,
      );

  @override
  Future<Result<File>> downloadDossier(String complaintId) =>
      _download('/complaints/$complaintId/dossier', 'dossie-protocolai.pdf');

  // A mudança já foi aceita; se a leitura falhar, a tela mostra o estado novo
  // na próxima atualização.
  Future<Result<void>> _reloadAfter(Result<void> result, String id) async {
    if (result is Ok) {
      await _loader.load(id);
    }
    return result;
  }

  Future<Result<File>> _download(String path, String fileName) async =>
      _api.download(
        ApiRequest('GET', path, timeout: _downloadTimeout),
        await _downloads.create(fileName),
      );
}
