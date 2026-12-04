import 'package:riverpod_annotation/riverpod_annotation.dart';

part 'clock.g.dart';

/// Source of "now". Tests override it to freeze time.
@Riverpod(keepAlive: true)
DateTime Function() clock(Ref ref) => DateTime.now;
