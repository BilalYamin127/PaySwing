import 'dart:convert';
import 'dart:io';
import 'dart:typed_data';

import 'package:file_picker/file_picker.dart';
import 'package:path/path.dart' as p;
import 'package:path_provider/path_provider.dart';
import 'package:riverpod_annotation/riverpod_annotation.dart';
import 'package:share_plus/share_plus.dart';

part 'file_service.g.dart';

/// Platform file operations used by backup. ViewModels depend on this
/// interface only, so web or iOS can provide their own version.
abstract interface class FileService {
  /// Lets the user choose where to save [content]. Returns false if cancelled.
  Future<bool> saveText(String fileName, String content);

  /// Opens the system share sheet with [content] as a file.
  Future<void> shareText(String fileName, String content);

  /// Lets the user pick a JSON file and returns its text, or null if cancelled.
  Future<String?> pickJsonText();
}

class DeviceFileService implements FileService {
  const DeviceFileService();

  @override
  Future<bool> saveText(String fileName, String content) async {
    final uri = await FilePicker.saveFile(
      fileName: fileName,
      bytes: Uint8List.fromList(utf8.encode(content)),
      mimeType: 'application/json',
      dialogTitle: 'Save backup',
    );
    return uri != null;
  }

  @override
  Future<void> shareText(String fileName, String content) async {
    final dir = await getTemporaryDirectory();
    final file = File(p.join(dir.path, fileName));
    await file.writeAsString(content, flush: true);
    await SharePlus.instance.share(
      ShareParams(
        files: [XFile(file.path, mimeType: 'application/json')],
        subject: 'PaySwing backup',
      ),
    );
  }

  @override
  Future<String?> pickJsonText() async {
    final file = await FilePicker.pickFile(
      dialogTitle: 'Choose a PaySwing backup',
      type: FileType.custom,
      allowedExtensions: const ['json'],
    );
    if (file == null) return null;
    return utf8.decode(await file.readAsBytes(), allowMalformed: false);
  }
}

@Riverpod(keepAlive: true)
FileService fileService(Ref ref) => const DeviceFileService();
