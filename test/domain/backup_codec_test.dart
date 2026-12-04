import 'dart:convert';

import 'package:flutter_test/flutter_test.dart';
import 'package:payswing/core/errors/app_failure.dart';
import 'package:payswing/data/demo/demo_data.dart';
import 'package:payswing/domain/services/backup_codec.dart';

void main() {
  final snapshot = buildDemoSnapshot(DateTime(2026, 5, 14, 10));

  test('encode and decode round-trip', () {
    final decoded = BackupCodec.decode(BackupCodec.encode(snapshot));
    expect(decoded, snapshot);
  });

  test('rejects text that is not JSON', () {
    expect(
      () => BackupCodec.decode('not json'),
      throwsA(
        isA<ImportFailure>().having(
          (e) => e.message,
          'message',
          contains('not JSON'),
        ),
      ),
    );
  });

  test('rejects JSON from another app', () {
    expect(
      () => BackupCodec.decode('{"app":"Other","formatVersion":1}'),
      throwsA(
        isA<ImportFailure>().having(
          (e) => e.message,
          'message',
          contains('not a PaySwing'),
        ),
      ),
    );
  });

  test('rejects backups from newer versions', () {
    final json = snapshot.toJson()..['formatVersion'] = 99;
    expect(
      () => BackupCodec.decode(jsonEncode(json)),
      throwsA(
        isA<ImportFailure>().having(
          (e) => e.message,
          'message',
          contains('newer'),
        ),
      ),
    );
  });

  test('rejects missing fields and broken references', () {
    final missing = snapshot.toJson()..remove('transactions');
    expect(
      () => BackupCodec.decode(jsonEncode(missing)),
      throwsA(isA<ImportFailure>()),
    );

    final broken = snapshot.copyWith(
      transactions: [snapshot.transactions.first.copyWith(categoryId: 999)],
    );
    expect(
      () => BackupCodec.decode(BackupCodec.encode(broken)),
      throwsA(isA<ImportFailure>()),
    );
  });
}
