import 'package:flutter_test/flutter_test.dart';
import 'package:vyse_tv/data/catalog/custom_lists.dart';

void main() {
  test('CustomLists creates, manages items, and round-trips JSON export/import', () {
    final store = CustomLists();
    store.create('fav', 'Favorites', emoji: '⭐');
    store.create('later', 'Watch Later', emoji: '🍿');
    store.addItem('fav', const CollectionItem(key: 'movie:1', title: 'Film A'));
    store.addItem('fav', const CollectionItem(key: 'movie:1', title: 'Film A')); // dedupe
    store.addItem('later', const CollectionItem(key: 'tv:2', title: 'Show B', isTv: true));

    expect(store.collections.value.first.items.length, 1);

    final exported = store.exportJson();
    final restored = CustomLists();
    final count = restored.importJson(exported);
    expect(count, 2);
    expect(restored.collections.value.first.name, 'Favorites');
    expect(restored.collections.value.last.items.single.isTv, isTrue);

    restored.removeItem('fav', 'movie:1');
    expect(restored.collections.value.first.items, isEmpty);
    restored.deleteCollection('later');
    expect(restored.collections.value.length, 1);
  });
}
