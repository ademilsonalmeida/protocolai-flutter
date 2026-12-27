import 'dart:io';
import 'dart:ui';

import 'package:drift/drift.dart';
import 'package:drift/native.dart';
import 'package:protocolai/data/services/app_database.dart';
import 'package:protocolai/data/services/file_picker_service.dart';
import 'package:protocolai/data/services/reminder_scheduler.dart';
import 'package:protocolai/data/services/session_store.dart';
import 'package:protocolai/data/services/share_service.dart';
import 'package:protocolai/domain/local_file.dart';
import 'package:protocolai/domain/models/account.dart';
import 'package:protocolai/domain/models/reminder.dart';

AppDatabase createMemoryDatabase() => AppDatabase(
  DatabaseConnection(NativeDatabase.memory(), closeStreamsSynchronously: true),
);

class MemorySessionStore implements SessionStore {
  Session? session;

  @override
  Future<Session?> read() async => session;

  @override
  Future<void> write(Session session) async => this.session = session;

  @override
  Future<void> clear() async => session = null;
}

/// Guarda os lembretes em vez de entregá-los ao sistema.
class MemoryReminderScheduler implements ReminderScheduler {
  bool isPermissionGranted = true;
  List<Reminder> scheduled = [];
  void Function(String complaintId)? onOpened;

  @override
  Future<String?> initialize(void Function(String complaintId) onOpened) async {
    this.onOpened = onOpened;
    return null;
  }

  @override
  Future<bool> requestPermission() async => isPermissionGranted;

  @override
  Future<void> replaceAll(List<Reminder> reminders) async =>
      scheduled = reminders;

  @override
  Future<void> cancelAll() async => scheduled = [];
}

/// Entrega sempre o mesmo arquivo, sem abrir câmera nem galeria.
class FixedFilePicker implements FilePickerService {
  LocalFile? file = fileOfSize(2048);

  @override
  Future<LocalFile?> takePhoto() async => file;

  @override
  Future<LocalFile?> pickImage() async => file;

  @override
  Future<LocalFile?> pickFile(List<String> extensions) async => file;
}

LocalFile fileOfSize(int length, {String name = 'fatura.pdf'}) => LocalFile(
  name: name,
  length: length,
  open: () => Stream.value(List.filled(length, 0x25)),
);

class RecordingShareService implements ShareService {
  final shared = <File>[];

  @override
  Future<void> share(File file, Rect origin) async => shared.add(file);
}
