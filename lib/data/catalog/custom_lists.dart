import 'dart:convert';

import 'package:flutter/foundation.dart';
import 'package:shared_preferences/shared_preferences.dart';

/// A single item entry inside a [MediaCollection].
class CollectionItem {
  const CollectionItem({required this.key, required this.title, this.isTv = false});
  final String key;
  final String title;
  final bool isTv;

  Map<String, dynamic> toJson() => {'k': key, 't': title, if (isTv) 'tv': true};

  static CollectionItem? fromJson(Object? raw) {
    if (raw is! Map || raw['k'] is! String) return null;
    return CollectionItem(
      key: raw['k'] as String,
      title: '${raw['t'] ?? ''}',
      isTv: raw['tv'] == true,
    );
  }
}

/// A named user collection (e.g. "Favorites", "Watch Later", "Sci-Fi Classics").
class MediaCollection {
  const MediaCollection({
    required this.id,
    required this.name,
    this.emoji = '🎬',
    this.items = const [],
  });

  final String id;
  final String name;
  final String emoji;
  final List<CollectionItem> items;

  MediaCollection copyWith({String? name, String? emoji, List<CollectionItem>? items}) => MediaCollection(
        id: id,
        name: name ?? this.name,
        emoji: emoji ?? this.emoji,
        items: items ?? this.items,
      );

  Map<String, dynamic> toJson() => {
        'id': id,
        'name': name,
        'emoji': emoji,
        'items': [for (final i in items) i.toJson()],
      };

  static MediaCollection? fromJson(Object? raw) {
    if (raw is! Map || raw['id'] is! String || raw['name'] is! String) return null;
    final list = raw['items'] is List ? raw['items'] as List : const [];
    return MediaCollection(
      id: raw['id'] as String,
      name: raw['name'] as String,
      emoji: '${raw['emoji'] ?? '🎬'}',
      items: [for (final e in list) ?CollectionItem.fromJson(e)],
    );
  }
}

/// Local JSON-exportable custom collections store (separate from flat MyList).
class CustomLists {
  CustomLists();

  static const _storageKey = 'vysemedia.custom_lists.v1';
  static final instance = CustomLists();

  final collections = ValueNotifier<List<MediaCollection>>(const []);

  void create(String id, String name, {String emoji = '🎬'}) {
    final trimmed = name.trim();
    if (id.isEmpty || trimmed.isEmpty) return;
    if (collections.value.any((c) => c.id == id)) return;
    collections.value = [...collections.value, MediaCollection(id: id, name: trimmed, emoji: emoji)];
  }

  void addItem(String collectionId, CollectionItem item) {
    collections.value = [
      for (final c in collections.value)
        if (c.id == collectionId && !c.items.any((e) => e.key == item.key))
          c.copyWith(items: [...c.items, item])
        else
          c,
    ];
  }

  void removeItem(String collectionId, String itemKey) {
    collections.value = [
      for (final c in collections.value)
        if (c.id == collectionId)
          c.copyWith(items: [for (final e in c.items) if (e.key != itemKey) e])
        else
          c,
    ];
  }

  void deleteCollection(String collectionId) {
    collections.value = [for (final c in collections.value) if (c.id != collectionId) c];
  }

  String exportJson() => jsonEncode({
        'schema': 1,
        'collections': [for (final c in collections.value) c.toJson()],
      });

  int importJson(String raw) {
    final decoded = jsonDecode(raw);
    if (decoded is! Map || decoded['collections'] is! List) return 0;
    final parsed = [for (final e in decoded['collections'] as List) ?MediaCollection.fromJson(e)];
    collections.value = parsed;
    return parsed.length;
  }

  Future<void> load() async {
    final prefs = await SharedPreferences.getInstance();
    final raw = prefs.getString(_storageKey);
    if (raw != null && raw.isNotEmpty) {
      try {
        importJson(raw);
      } catch (_) {}
    }
  }

  Future<void> save() async {
    final prefs = await SharedPreferences.getInstance();
    await prefs.setString(_storageKey, exportJson());
  }
}
