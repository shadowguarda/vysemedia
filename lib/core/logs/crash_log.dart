import 'dart:async';

import 'package:flutter/foundation.dart';
import 'package:shared_preferences/shared_preferences.dart';

/// Lightweight local crash reporter that persists the last uncaught Flutter/Platform
/// error (with basic token redaction) so on-device issues can be viewed or copied.
abstract final class CrashLog {
  static const _storageKey = 'device.last_crash_log';
  static const _maxChars = 8192;

  static final last = ValueNotifier<String?>(null);
  static bool _installed = false;

  static String redact(String input) {
    return input
        .replaceAll(RegExp(r'Bearer\s+[A-Za-z0-9\-._~+/=]+', caseSensitive: false), 'Bearer [REDACTED]')
        .replaceAll(RegExp(r'(api_key|key|token|password)=([^&\s]+)', caseSensitive: false), r'$1=[REDACTED]');
  }

  static String format(Object error, StackTrace? stack, {String source = 'Flutter', DateTime? now}) {
    final ts = (now ?? DateTime.now()).toUtc().toIso8601String();
    final raw = '[$ts] ($source)\n$error\n${stack ?? ''}'.trim();
    final clean = redact(raw);
    return clean.length > _maxChars ? '${clean.substring(0, _maxChars)}\n…(truncated)' : clean;
  }

  static Future<void> load() async {
    try {
      final prefs = await SharedPreferences.getInstance();
      last.value = prefs.getString(_storageKey);
    } catch (_) {}
  }

  static Future<void> record(Object error, StackTrace? stack, {String source = 'Flutter'}) async {
    final entry = format(error, stack, source: source);
    last.value = entry;
    try {
      final prefs = await SharedPreferences.getInstance();
      await prefs.setString(_storageKey, entry);
    } catch (_) {}
  }

  static Future<void> clear() async {
    last.value = null;
    try {
      final prefs = await SharedPreferences.getInstance();
      await prefs.remove(_storageKey);
    } catch (_) {}
  }

  /// Hooks global Flutter & PlatformDispatcher error handlers while preserving prior ones.
  static void install() {
    if (_installed) return;
    _installed = true;
    final prevFlutter = FlutterError.onError;
    FlutterError.onError = (details) {
      unawaited(record(details.exception, details.stack, source: 'FlutterError'));
      if (prevFlutter != null) prevFlutter(details);
    };
    final prevPlatform = PlatformDispatcher.instance.onError;
    PlatformDispatcher.instance.onError = (error, stack) {
      unawaited(record(error, stack, source: 'PlatformDispatcher'));
      if (prevPlatform != null) return prevPlatform(error, stack);
      return false;
    };
  }
}
