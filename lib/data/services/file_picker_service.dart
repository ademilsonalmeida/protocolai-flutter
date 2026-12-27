import 'package:file_picker/file_picker.dart';
import 'package:image_picker/image_picker.dart';

import '../../domain/local_file.dart';

/// Câmera, galeria e arquivos do aparelho. Nulo quando a pessoa desiste.
abstract interface class FilePickerService {
  Future<LocalFile?> takePhoto();

  Future<LocalFile?> pickImage();

  Future<LocalFile?> pickFile(List<String> extensions);
}

class DeviceFilePicker implements FilePickerService {
  DeviceFilePicker(this._images);

  final ImagePicker _images;

  @override
  Future<LocalFile?> takePhoto() async => _toLocalFile(
    await _images.pickImage(
      source: ImageSource.camera,
      requestFullMetadata: false,
    ),
  );

  @override
  Future<LocalFile?> pickImage() async => _toLocalFile(
    await _images.pickImage(
      source: ImageSource.gallery,
      // Sem isso o iOS pediria acesso à biblioteca inteira.
      requestFullMetadata: false,
    ),
  );

  @override
  Future<LocalFile?> pickFile(List<String> extensions) async {
    final file = await FilePicker.pickFile(
      type: FileType.custom,
      allowedExtensions: extensions,
    );
    return _toLocalFile(file?.xFile);
  }

  static Future<LocalFile?> _toLocalFile(XFile? file) async => file == null
      ? null
      : LocalFile(
          name: file.name,
          length: await file.length(),
          open: file.openRead,
        );
}
