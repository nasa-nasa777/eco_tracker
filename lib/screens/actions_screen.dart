import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:intl/intl.dart';

import '../bloc/actions_cubit.dart';
import '../bloc/settings_cubit.dart';
import '../l10n/app_localizations.dart';
import '../models/eco_action.dart';
import '../utils/load_status.dart';
import '../widgets/category_style.dart';
import '../widgets/fade_slide_in.dart';
import '../widgets/status_views.dart';
import 'action_form_screen.dart';

class ActionsScreen extends StatelessWidget {
  const ActionsScreen({super.key});

  void _openForm(BuildContext context, [EcoAction? action]) {
    // Новый маршрут лежит выше HomeShell, поэтому кубит передаётся явно.
    final cubit = context.read<ActionsCubit>();
    Navigator.of(context).push(
      MaterialPageRoute<void>(
        builder: (_) => BlocProvider.value(
          value: cubit,
          child: ActionFormScreen(action: action),
        ),
      ),
    );
  }

  @override
  Widget build(BuildContext context) {
    final l10n = AppLocalizations.of(context);
    final filter = context.select<SettingsCubit, EcoCategory?>(
      (cubit) => cubit.state.filter,
    );

    return Scaffold(
      appBar: AppBar(title: Text(l10n.tabActions)),
      floatingActionButton: FloatingActionButton.extended(
        heroTag: 'add-action',
        onPressed: () => _openForm(context),
        icon: const Icon(Icons.add),
        label: Text(l10n.newAction),
      ),
      body: Column(
        children: [
          _FilterBar(selected: filter),
          Expanded(
            child: BlocBuilder<ActionsCubit, ActionsState>(
              builder: (context, state) => switch (state.status) {
                LoadStatus.loading => const LoadingView(),
                LoadStatus.failure => MessageView.error(
                    context,
                    state.error,
                    onRetry: context.read<ActionsCubit>().subscribe,
                  ),
                LoadStatus.empty => MessageView(
                    icon: Icons.eco_outlined,
                    text: l10n.actionsEmpty,
                  ),
                LoadStatus.success => _list(context, state.actions, filter),
              },
            ),
          ),
        ],
      ),
    );
  }

  Widget _list(
    BuildContext context,
    List<EcoAction> actions,
    EcoCategory? filter,
  ) {
    final visible = filter == null
        ? actions
        : actions.where((action) => action.category == filter).toList();
    if (visible.isEmpty) {
      return MessageView(
        icon: Icons.filter_alt_off,
        text: AppLocalizations.of(context).actionsEmptyFilter,
      );
    }
    return ListView.separated(
      padding: const EdgeInsets.fromLTRB(16, 8, 16, 96),
      itemCount: visible.length,
      separatorBuilder: (_, _) => const SizedBox(height: 8),
      itemBuilder: (context, index) {
        final action = visible[index];
        return FadeSlideIn(
          key: ValueKey(action.id),
          index: index,
          child: _ActionCard(
            action: action,
            onTap: () => _openForm(context, action),
          ),
        );
      },
    );
  }
}

class _FilterBar extends StatelessWidget {
  const _FilterBar({required this.selected});

  final EcoCategory? selected;

  @override
  Widget build(BuildContext context) {
    final l10n = AppLocalizations.of(context);
    final settings = context.read<SettingsCubit>();
    return SingleChildScrollView(
      scrollDirection: Axis.horizontal,
      padding: const EdgeInsets.symmetric(horizontal: 16, vertical: 4),
      child: Row(
        children: [
          for (final category in <EcoCategory?>[null, ...EcoCategory.values])
            Padding(
              padding: const EdgeInsets.only(right: 8),
              child: ChoiceChip(
                label: Text(category?.label(l10n) ?? l10n.all),
                selected: category == selected,
                onSelected: (_) => settings.setFilter(category),
              ),
            ),
        ],
      ),
    );
  }
}

class _ActionCard extends StatelessWidget {
  const _ActionCard({required this.action, required this.onTap});

  final EcoAction action;
  final VoidCallback onTap;

  @override
  Widget build(BuildContext context) {
    final l10n = AppLocalizations.of(context);
    final theme = Theme.of(context);
    final date = DateFormat.yMMMd(l10n.localeName).format(action.date);
    return Card(
      clipBehavior: Clip.antiAlias,
      child: ListTile(
        onTap: onTap,
        // Анимация 4: значок «перелетает» на экран редактирования.
        leading: Hero(
          tag: 'action-${action.id}',
          child: CategoryIcon(action.category),
        ),
        title: Text(
          action.title,
          maxLines: 2,
          overflow: TextOverflow.ellipsis,
        ),
        subtitle: Text('${action.category.label(l10n)}, $date'),
        trailing: Text(
          '+${action.points}',
          style: theme.textTheme.titleMedium?.copyWith(
            color: theme.colorScheme.primary,
            fontWeight: FontWeight.w700,
          ),
        ),
      ),
    );
  }
}
