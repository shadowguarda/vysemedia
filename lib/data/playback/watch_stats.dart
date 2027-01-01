import 'watch_progress.dart';

/// Purely local watch statistics computed from [WatchEntry] records (no network calls).
class WatchStats {
  const WatchStats({
    required this.totalTitles,
    required this.movies,
    required this.series,
    required this.anime,
    required this.finishedTitles,
    required this.inProgressTitles,
    required this.episodesTracked,
    required this.totalWatchDuration,
    required this.activeDaysLast30,
    required this.currentStreakDays,
  });

  final int totalTitles;
  final int movies;
  final int series;
  final int anime;
  final int finishedTitles;
  final int inProgressTitles;
  final int episodesTracked;
  final Duration totalWatchDuration;
  final int activeDaysLast30;
  final int currentStreakDays;

  double get completionRate => totalTitles == 0 ? 0 : finishedTitles / totalTitles;
  double get totalHours => totalWatchDuration.inMinutes / 60.0;

  static WatchStats fromEntries(Iterable<WatchEntry> entries, {DateTime? now}) {
    final clock = now ?? DateTime.now();
    final today = DateTime(clock.year, clock.month, clock.day);
    final activeDays = <DateTime>{};

    var totalTitles = 0;
    var movies = 0;
    var series = 0;
    var anime = 0;
    var finishedTitles = 0;
    var episodesTracked = 0;
    var totalSeconds = 0;

    for (final e in entries) {
      if (e.blank) continue;
      totalTitles++;
      if (e.media.anime) {
        anime++;
      } else if (e.media.isTv) {
        series++;
      } else {
        movies++;
      }
      if (e.finished) finishedTitles++;
      episodesTracked += e.episodes.length;
      if (e.position > Duration.zero) {
        totalSeconds += e.position.inSeconds;
      }
      final day = DateTime(e.updated.year, e.updated.month, e.updated.day);
      activeDays.add(day);
    }

    var last30 = 0;
    for (var i = 0; i < 30; i++) {
      final d = today.subtract(Duration(days: i));
      if (activeDays.contains(d)) last30++;
    }

    var streak = 0;
    var cursor = activeDays.contains(today) ? today : today.subtract(const Duration(days: 1));
    while (activeDays.contains(cursor)) {
      streak++;
      cursor = cursor.subtract(const Duration(days: 1));
    }

    return WatchStats(
      totalTitles: totalTitles,
      movies: movies,
      series: series,
      anime: anime,
      finishedTitles: finishedTitles,
      inProgressTitles: totalTitles - finishedTitles,
      episodesTracked: episodesTracked,
      totalWatchDuration: Duration(seconds: totalSeconds),
      activeDaysLast30: last30,
      currentStreakDays: streak,
    );
  }
}
