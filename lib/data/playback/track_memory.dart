import 'dart:convert';

import 'package:shared_preferences/shared_preferences.dart';

/// Remembered audio and subtitle preferences for a specific series or anime.
class SeriesTrackPref {
  const SeriesTrackPref({this.audioLang, this.subLang, this.subOff = false});

  final String? audioLang;
  final String? subLang;
  final bool subOff;

  Map<String, dynamic> toJson() => {
        if (audioLang != null && audioLang!.isNotEmpty) 'a': audioLang,
        if (subLang != null && subLang!.isNotEmpty) 's': subLang,
        if (subOff) 'o': true,
      };

  static SeriesTrackPref? fromJson(dynamic raw) {
    if (raw is! Map) return null;
    final audio = raw['a'] is String ? (raw['a'] as String).trim() : null;
    final sub = raw['s'] is String ? (raw['s'] as String).trim() : null;
    final off = raw['o'] == true;
    if ((audio == null || audio.isEmpty) && (sub == null || sub.isEmpty) && !off) return null;
    return SeriesTrackPref(
      audioLang: (audio == null || audio.isEmpty) ? null : audio,
      subLang: (sub == null || sub.isEmpty) ? null : sub,
      subOff: off,
    );
  }
}

/// Capped LRU memory for per-series audio & subtitle track choices (zero network, local only).
class TrackMemory {
  TrackMemory({this.maxEntries = 150});

  static const _storageKey = 'vysemedia.track_memory.v1';
  static final instance = TrackMemory();

  final int maxEntries;
  final Map<String, SeriesTrackPref> _lru = {};

  int get length => _lru.length;

  SeriesTrackPref? get(String seriesKey) {
    final key = seriesKey.trim();
    if (key.isEmpty) return null;
    final v = _lru.remove(key);
    if (v != null) _lru[key] = v; // refresh recency
    return v;
  }

  void set(String seriesKey, SeriesTrackPref pref) {
    final key = seriesKey.trim();
    if (key.isEmpty) return;
    _lru.remove(key);
    _lru[key] = pref;
    while (_lru.length > maxEntries) {
      _lru.remove(_lru.keys.first);
    }
  }

  void clear() => _lru.clear();

  String encode() => jsonEncode({for (final e in _lru.entries) e.key: e.value.toJson()});

  void decode(String raw) {
    _lru.clear();
    try {
      final decoded = jsonDecode(raw);
      if (decoded is! Map) return;
      for (final entry in decoded.entries) {
        final pref = SeriesTrackPref.fromJson(entry.value);
        if (pref != null) set(entry.key.toString(), pref);
      }
    } catch (_) {}
  }

  Future<void> load() async {
    final prefs = await SharedPreferences.getInstance();
    final raw = prefs.getString(_storageKey);
    if (raw != null && raw.isNotEmpty) decode(raw);
  }

  Future<void> save() async {
    final prefs = await SharedPreferences.getInstance();
    await prefs.setString(_storageKey, encode());
  }
}
