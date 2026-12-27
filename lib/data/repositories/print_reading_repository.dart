import '../../domain/local_file.dart';
import '../../domain/models/drafts.dart';
import '../../utils/result.dart';
import '../services/api_client.dart';
import '../services/authorized_api.dart';

/// Leitura de um print por inteligência artificial, feita pela API.
abstract interface class PrintReadingRepository {
  /// Só chame depois de a pessoa autorizar o envio da imagem.
  Future<Result<PrintReading>> read(LocalFile image);
}

class PrintReadingRepositoryRemote implements PrintReadingRepository {
  const PrintReadingRepositoryRemote(this._api);

  final AuthorizedApi _api;

  @override
  Future<Result<PrintReading>> read(LocalFile image) => _api.send(
    ApiRequest(
      'POST',
      '/extractions',
      upload: ApiUpload(image, fields: const {'consent': 'true'}),
      timeout: const Duration(seconds: 60),
    ),
    (json) => PrintReading.fromJson(json! as Map<String, Object?>),
  );
}
