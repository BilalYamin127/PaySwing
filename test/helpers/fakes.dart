import 'package:payswing/core/platform/file_service.dart';
import 'package:payswing/core/platform/notification_service.dart';

class FakeNotificationService implements NotificationService {
  bool allowPermission = true;
  int permissionRequests = 0;
  List<ScheduledReminder> scheduled = const [];

  @override
  Future<bool> requestPermission() async {
    permissionRequests++;
    return allowPermission;
  }

  @override
  Future<void> replaceAll(List<ScheduledReminder> reminders) async {
    scheduled = reminders;
  }
}

class FakeFileService implements FileService {
  String? savedName;
  String? savedContent;
  String? sharedContent;
  bool cancelSave = false;

  /// Returned by [pickJsonText]; null means the user cancelled.
  String? fileToPick;

  @override
  Future<bool> saveText(String fileName, String content) async {
    if (cancelSave) return false;
    savedName = fileName;
    savedContent = content;
    return true;
  }

  @override
  Future<void> shareText(String fileName, String content) async {
    sharedContent = content;
  }

  @override
  Future<String?> pickJsonText() async => fileToPick;
}
