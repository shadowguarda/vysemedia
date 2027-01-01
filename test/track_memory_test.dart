import 'package:flutter_test/flutter_test.dart';
import 'package:vyse_tv/data/playback/track_memory.dart';

void main() {
  test('TrackMemory stores, encodes, and decodes preferences', () {
    final mem = TrackMemory(maxEntries: 5);
    mem.set('tv:42', const SeriesTrackPref(audioLang: 'ja', subLang: 'en'));
    mem.set('tv:99', const SeriesTrackPref(audioLang: 'en', subOff: true));

    final encoded = mem.encode();
    final restored = TrackMemory(maxEntries: 5)..decode(encoded);

    expect(restored.get('tv:42')?.audioLang, 'ja');
    expect(restored.get('tv:42')?.subLang, 'en');
    expect(restored.get('tv:42')?.subOff, isFalse);
    expect(restored.get('tv:99')?.audioLang, 'en');
    expect(restored.get('tv:99')?.subOff, isTrue);
  });

  test('TrackMemory evicts least-recently-used entries beyond cap', () {
    final mem = TrackMemory(maxEntries: 2);
    mem.set('tv:1', const SeriesTrackPref(audioLang: 'ja'));
    mem.set('tv:2', const SeriesTrackPref(audioLang: 'en'));
    // Access tv:1 so tv:2 becomes least-recently used
    expect(mem.get('tv:1')?.audioLang, 'ja');
    mem.set('tv:3', const SeriesTrackPref(audioLang: 'es'));

    expect(mem.length, 2);
    expect(mem.get('tv:1')?.audioLang, 'ja');
    expect(mem.get('tv:2'), isNull);
    expect(mem.get('tv:3')?.audioLang, 'es');
  });
}
