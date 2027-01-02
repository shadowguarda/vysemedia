import 'package:flutter_test/flutter_test.dart';
import 'package:vyse_tv/core/logs/crash_log.dart';

void main() {
  test('CrashLog redacts Bearer tokens and query secrets', () {
    final cleaned = CrashLog.redact(
      'GET https://api.example.com?api_key=SECRET123&token=XYZ Authorization: Bearer abc.def.ghi',
    );
    expect(cleaned, isNot(contains('SECRET123')));
    expect(cleaned, isNot(contains('XYZ')));
    expect(cleaned, isNot(contains('abc.def.ghi')));
    expect(cleaned, contains('[REDACTED]'));
  });

  test('CrashLog formats timestamped report and truncates oversized stacks', () {
    final now = DateTime.utc(2027, 1, 2, 5, 30);
    final formatted = CrashLog.format(StateError('boom'), StackTrace.fromString('frame1\n' * 1500), now: now);
    expect(formatted, startsWith('[2027-01-02T05:30:00.000Z] (Flutter)'));
    expect(formatted, contains('Bad state: boom'));
    expect(formatted, endsWith('…(truncated)'));
  });
}
