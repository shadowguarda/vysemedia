import 'package:flutter/material.dart';

import '../../core/lang.dart';
import '../../core/theme.dart';
import '../../data/playback/watch_progress.dart';
import '../../data/playback/watch_stats.dart';

/// Purely local viewing insights dashboard built from [WatchProgress.entries].
class WatchStatsPage extends StatelessWidget {
  const WatchStatsPage({super.key});

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: VyseColors.bg,
      appBar: AppBar(
        backgroundColor: Colors.transparent,
        elevation: 0,
        title: ownText(
          tr('Watch Statistics'),
          style: const TextStyle(fontWeight: FontWeight.w800),
        ),
      ),
      body: ValueListenableBuilder<List<WatchEntry>>(
        valueListenable: WatchProgress.entries,
        builder: (context, entries, _) {
          final stats = WatchStats.fromEntries(entries);
          if (stats.totalTitles == 0) {
            return Center(
              child: Padding(
                padding: const EdgeInsets.all(32),
                child: Column(
                  mainAxisSize: MainAxisSize.min,
                  children: [
                    Icon(Icons.bar_chart_rounded, size: 48, color: VyseColors.textFaint),
                    const SizedBox(height: 12),
                    ownText(
                      tr('No viewing statistics yet'),
                      style: TextStyle(fontSize: 16, fontWeight: FontWeight.w700, color: VyseColors.text),
                    ),
                    const SizedBox(height: 6),
                    ownText(
                      tr('Start watching a movie, series, or anime to see your local stats here.'),
                      textAlign: TextAlign.center,
                      style: TextStyle(color: VyseColors.textDim),
                    ),
                  ],
                ),
              ),
            );
          }

          return SingleChildScrollView(
            padding: const EdgeInsets.fromLTRB(20, 12, 20, 32),
            child: Center(
              child: ConstrainedBox(
                constraints: const BoxConstraints(maxWidth: 720),
                child: Column(
                  crossAxisAlignment: CrossAxisAlignment.start,
                  children: [
                    Wrap(
                      spacing: 12,
                      runSpacing: 12,
                      children: [
                        _StatCard(
                          label: tr('Titles watched'),
                          value: '${stats.totalTitles}',
                          icon: Icons.movie_filter_rounded,
                        ),
                        _StatCard(
                          label: tr('Finished'),
                          value: '${stats.finishedTitles}',
                          icon: Icons.check_circle_outline_rounded,
                        ),
                        _StatCard(
                          label: tr('Tracked hours'),
                          value: stats.totalHours.toStringAsFixed(1),
                          icon: Icons.schedule_rounded,
                        ),
                        _StatCard(
                          label: tr('Episodes logged'),
                          value: '${stats.episodesTracked}',
                          icon: Icons.playlist_play_rounded,
                        ),
                        _StatCard(
                          label: tr('Active days (30d)'),
                          value: '${stats.activeDaysLast30}',
                          icon: Icons.calendar_today_rounded,
                        ),
                        _StatCard(
                          label: tr('Current streak'),
                          value: '${stats.currentStreakDays}d',
                          icon: Icons.local_fire_department_rounded,
                        ),
                      ],
                    ),
                    const SizedBox(height: 24),
                    _Panel(
                      title: tr('Completion rate'),
                      child: Column(
                        crossAxisAlignment: CrossAxisAlignment.start,
                        children: [
                          ownText(
                            '${(stats.completionRate * 100).round()}%  ·  ${stats.finishedTitles} / ${stats.totalTitles} ${tr('titles finished')}',
                            style: TextStyle(color: VyseColors.textDim, fontWeight: FontWeight.w600),
                          ),
                          const SizedBox(height: 10),
                          ClipRRect(
                            borderRadius: BorderRadius.circular(8),
                            child: LinearProgressIndicator(
                              minHeight: 8,
                              value: stats.completionRate,
                              backgroundColor: VyseColors.ink.withValues(alpha: 0.1),
                              valueColor: AlwaysStoppedAnimation<Color>(VyseColors.accent),
                            ),
                          ),
                        ],
                      ),
                    ),
                    const SizedBox(height: 16),
                    _Panel(
                      title: tr('Breakdown by type'),
                      child: Column(
                        children: [
                          _BreakdownRow(label: tr('Movies'), count: stats.movies, total: stats.totalTitles),
                          const SizedBox(height: 12),
                          _BreakdownRow(label: tr('Series'), count: stats.series, total: stats.totalTitles),
                          const SizedBox(height: 12),
                          _BreakdownRow(label: tr('Anime'), count: stats.anime, total: stats.totalTitles),
                        ],
                      ),
                    ),
                  ],
                ),
              ),
            ),
          );
        },
      ),
    );
  }
}

class _StatCard extends StatelessWidget {
  const _StatCard({required this.label, required this.value, required this.icon});
  final String label;
  final String value;
  final IconData icon;

  @override
  Widget build(BuildContext context) {
    return Container(
      width: 160,
      padding: const EdgeInsets.all(16),
      decoration: BoxDecoration(
        color: VyseColors.surface,
        borderRadius: BorderRadius.circular(18),
      ),
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          Icon(icon, size: 20, color: VyseColors.accent),
          const SizedBox(height: 10),
          ownText(value, style: const TextStyle(fontSize: 24, fontWeight: FontWeight.w900)),
          const SizedBox(height: 2),
          ownText(label, style: TextStyle(fontSize: 12.5, color: VyseColors.textDim)),
        ],
      ),
    );
  }
}

class _Panel extends StatelessWidget {
  const _Panel({required this.title, required this.child});
  final String title;
  final Widget child;

  @override
  Widget build(BuildContext context) {
    return Container(
      width: double.infinity,
      padding: const EdgeInsets.all(18),
      decoration: BoxDecoration(
        color: VyseColors.surface,
        borderRadius: BorderRadius.circular(20),
      ),
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          ownText(title, style: const TextStyle(fontSize: 15, fontWeight: FontWeight.w800)),
          const SizedBox(height: 12),
          child,
        ],
      ),
    );
  }
}

class _BreakdownRow extends StatelessWidget {
  const _BreakdownRow({required this.label, required this.count, required this.total});
  final String label;
  final int count;
  final int total;

  @override
  Widget build(BuildContext context) {
    final frac = total == 0 ? 0.0 : count / total;
    return Column(
      crossAxisAlignment: CrossAxisAlignment.start,
      children: [
        Row(
          mainAxisAlignment: MainAxisAlignment.spaceBetween,
          children: [
            ownText(label, style: const TextStyle(fontWeight: FontWeight.w600)),
            ownText('$count (${(frac * 100).round()}%)', style: TextStyle(color: VyseColors.textDim, fontSize: 12.5)),
          ],
        ),
        const SizedBox(height: 6),
        ClipRRect(
          borderRadius: BorderRadius.circular(6),
          child: LinearProgressIndicator(
            minHeight: 6,
            value: frac,
            backgroundColor: VyseColors.ink.withValues(alpha: 0.1),
            valueColor: AlwaysStoppedAnimation<Color>(VyseColors.accent),
          ),
        ),
      ],
    );
  }
}
