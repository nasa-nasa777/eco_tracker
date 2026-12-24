import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';

import '../bloc/actions_cubit.dart';
import '../bloc/profile_cubit.dart';
import '../l10n/app_localizations.dart';
import '../models/eco_stats.dart';
import '../utils/load_status.dart';
import '../widgets/fade_slide_in.dart';
import '../widgets/status_views.dart';

class HomeScreen extends StatelessWidget {
  const HomeScreen({super.key});

  @override
  Widget build(BuildContext context) {
    final l10n = AppLocalizations.of(context);
    final profile = context.watch<ProfileCubit>().state.profile;
    final state = context.watch<ActionsCubit>().state;

    final Widget body;
    if (state.status == LoadStatus.loading) {
      body = const LoadingView();
    } else if (state.status == LoadStatus.failure) {
      body = MessageView.error(
        context,
        state.error,
        onRetry: context.read<ActionsCubit>().subscribe,
      );
    } else {
      final stats = state.stats;
      body = ListView(
        padding: const EdgeInsets.all(16),
        children: [
          _GoalCard(points: stats.weekPoints, goal: profile.weeklyGoal),
          const SizedBox(height: 12),
          Row(
            children: [
              _Metric(value: stats.totalPoints, label: l10n.totalPoints),
              const SizedBox(width: 12),
              _Metric(value: stats.count, label: l10n.totalActions),
              const SizedBox(width: 12),
              _Metric(value: stats.streak, label: l10n.streak),
            ],
          ),
          const SizedBox(height: 24),
          Text(
            l10n.achievements,
            style: Theme.of(context).textTheme.titleLarge,
          ),
          const SizedBox(height: 12),
          for (final achievement in Achievement.values)
            Padding(
              padding: const EdgeInsets.only(bottom: 8),
              child: FadeSlideIn(
                index: achievement.index,
                child: _AchievementTile(
                  achievement: achievement,
                  unlocked: stats.unlocked.contains(achievement),
                ),
              ),
            ),
        ],
      );
    }

    return Scaffold(
      appBar: AppBar(
        title: Text(
          profile.name.isEmpty ? l10n.appTitle : l10n.greeting(profile.name),
        ),
        actions: [
          Padding(
            padding: const EdgeInsets.only(right: 16),
            child: Chip(label: Text(l10n.level(state.stats.level))),
          ),
        ],
      ),
      body: body,
    );
  }
}

class _GoalCard extends StatelessWidget {
  const _GoalCard({required this.points, required this.goal});

  final int points;
  final int goal;

  @override
  Widget build(BuildContext context) {
    final l10n = AppLocalizations.of(context);
    final theme = Theme.of(context);
    final scheme = theme.colorScheme;
    final progress = goal <= 0 ? 0.0 : (points / goal).clamp(0.0, 1.0);

    return Card(
      color: scheme.primaryContainer,
      child: Padding(
        padding: const EdgeInsets.all(20),
        child: Row(
          children: [
            // Анимация 3: кольцо плавно доходит до нового значения.
            TweenAnimationBuilder<double>(
              tween: Tween(begin: 0, end: progress),
              duration: const Duration(milliseconds: 900),
              curve: Curves.easeOutCubic,
              builder: (context, value, _) => SizedBox.square(
                dimension: 96,
                child: Stack(
                  fit: StackFit.expand,
                  children: [
                    CircularProgressIndicator(
                      value: value,
                      strokeWidth: 10,
                      strokeCap: StrokeCap.round,
                      backgroundColor: scheme.surface,
                    ),
                    Center(
                      child: Text(
                        '${(value * 100).round()}%',
                        style: theme.textTheme.titleLarge?.copyWith(
                          fontWeight: FontWeight.w700,
                          color: scheme.onPrimaryContainer,
                        ),
                      ),
                    ),
                  ],
                ),
              ),
            ),
            const SizedBox(width: 20),
            Expanded(
              child: Column(
                crossAxisAlignment: CrossAxisAlignment.start,
                children: [
                  Text(
                    l10n.weekGoal,
                    style: theme.textTheme.titleLarge?.copyWith(
                      color: scheme.onPrimaryContainer,
                    ),
                  ),
                  const SizedBox(height: 4),
                  Text(
                    l10n.pointsOf(points, goal),
                    style: theme.textTheme.bodyLarge?.copyWith(
                      color: scheme.onPrimaryContainer,
                    ),
                  ),
                ],
              ),
            ),
          ],
        ),
      ),
    );
  }
}

class _Metric extends StatelessWidget {
  const _Metric({required this.value, required this.label});

  final int value;
  final String label;

  @override
  Widget build(BuildContext context) {
    final text = Theme.of(context).textTheme;
    return Expanded(
      child: Card(
        child: Padding(
          padding: const EdgeInsets.symmetric(vertical: 16, horizontal: 8),
          child: Column(
            children: [
              Text(
                '$value',
                style: text.headlineSmall?.copyWith(
                  fontWeight: FontWeight.w700,
                ),
              ),
              const SizedBox(height: 4),
              Text(
                label,
                textAlign: TextAlign.center,
                maxLines: 2,
                style: text.bodySmall,
              ),
            ],
          ),
        ),
      ),
    );
  }
}

class _AchievementTile extends StatelessWidget {
  const _AchievementTile({required this.achievement, required this.unlocked});

  final Achievement achievement;
  final bool unlocked;

  @override
  Widget build(BuildContext context) {
    final l10n = AppLocalizations.of(context);
    final scheme = Theme.of(context).colorScheme;
    final (title, description, icon) = switch (achievement) {
      Achievement.first => (l10n.achFirst, l10n.achFirstDesc, Icons.flag),
      Achievement.ten => (l10n.achTen, l10n.achTenDesc, Icons.checklist),
      Achievement.streak3 => (
          l10n.achStreak3,
          l10n.achStreak3Desc,
          Icons.trending_up,
        ),
      Achievement.streak7 => (
          l10n.achStreak7,
          l10n.achStreak7Desc,
          Icons.local_fire_department,
        ),
      Achievement.points100 => (
          l10n.achPoints100,
          l10n.achPoints100Desc,
          Icons.star,
        ),
      Achievement.points500 => (
          l10n.achPoints500,
          l10n.achPoints500Desc,
          Icons.emoji_events,
        ),
      Achievement.all => (l10n.achAll, l10n.achAllDesc, Icons.category),
    };

    return Card(
      child: ListTile(
        leading: AnimatedContainer(
          duration: const Duration(milliseconds: 400),
          width: 44,
          height: 44,
          decoration: BoxDecoration(
            shape: BoxShape.circle,
            color: unlocked ? scheme.primary : scheme.surfaceContainerHighest,
          ),
          child: Icon(
            unlocked ? icon : Icons.lock_outline,
            color: unlocked ? scheme.onPrimary : scheme.onSurfaceVariant,
          ),
        ),
        title: Text(title),
        subtitle: Text(description),
        trailing:
            unlocked ? Icon(Icons.check_circle, color: scheme.primary) : null,
      ),
    );
  }
}
