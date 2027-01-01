import 'package:flutter_test/flutter_test.dart';
import 'package:vyse_tv/data/catalog/tmdb.dart';
import 'package:vyse_tv/data/playback/watch_progress.dart';
import 'package:vyse_tv/data/playback/watch_stats.dart';

Media _movie(int id, String title) => Media(
      id: id,
      title: title,
      isTv: false,
      rating: 7.5,
      year: '2026',
    );

Media _show(int id, String title) => Media(
      id: id,
      title: title,
      isTv: true,
      rating: 8.2,
      year: '2025',
    );

void main() {
  test('WatchStats handles empty history cleanly', () {
    final s = WatchStats.fromEntries(const []);
    expect(s.totalTitles, 0);
    expect(s.completionRate, 0);
    expect(s.totalHours, 0);
    expect(s.currentStreakDays, 0);
  });

  test('WatchStats aggregates types, hours, episodes, and streak', () {
    final now = DateTime(2027, 1, 1, 12);
    final entries = [
      WatchEntry(
        media: _movie(1, 'Film A'),
        position: const Duration(minutes: 95),
        duration: const Duration(minutes: 100),
        updated: now,
      ),
      WatchEntry(
        media: _show(2, 'Show B'),
        position: const Duration(minutes: 25),
        duration: const Duration(minutes: 50),
        updated: now.subtract(const Duration(days: 1)),
        episodes: const {'S1E1': 1.0, 'S1E2': 0.5},
      ),
    ];

    final s = WatchStats.fromEntries(entries, now: now);
    expect(s.totalTitles, 2);
    expect(s.movies, 1);
    expect(s.series, 1);
    expect(s.anime, 0);
    expect(s.finishedTitles, 1);
    expect(s.inProgressTitles, 1);
    expect(s.episodesTracked, 2);
    expect(s.totalWatchDuration, const Duration(minutes: 120));
    expect(s.totalHours, closeTo(2.0, 0.001));
    expect(s.activeDaysLast30, 2);
    expect(s.currentStreakDays, 2);
  });
}
