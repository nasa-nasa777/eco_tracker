import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:intl/intl.dart';

import '../bloc/actions_cubit.dart';
import '../l10n/app_localizations.dart';
import '../models/eco_action.dart';
import '../widgets/category_style.dart';
import '../widgets/status_views.dart';

/// Создание, изменение и удаление действия.
class ActionFormScreen extends StatefulWidget {
  const ActionFormScreen({super.key, this.action});

  final EcoAction? action;

  @override
  State<ActionFormScreen> createState() => _ActionFormScreenState();
}

class _ActionFormScreenState extends State<ActionFormScreen> {
  static const _maxQuantity = 20;

  final _formKey = GlobalKey<FormState>();
  late final _title = TextEditingController(text: widget.action?.title);
  late final _note = TextEditingController(text: widget.action?.note);
  late EcoCategory _category = widget.action?.category ?? EcoCategory.waste;
  late int _quantity = widget.action?.quantity ?? 1;
  late DateTime _date = widget.action?.date ?? DateTime.now();
  bool _busy = false;

  bool get _editing => widget.action != null;

  @override
  void dispose() {
    _title.dispose();
    _note.dispose();
    super.dispose();
  }

  Future<void> _pickDate() async {
    final picked = await showDatePicker(
      context: context,
      initialDate: _date,
      firstDate: DateTime(2020),
      lastDate: DateTime.now(),
    );
    if (picked != null) setState(() => _date = picked);
  }

  Future<void> _save() async {
    if (!_formKey.currentState!.validate()) return;
    final action = EcoAction(
      id: widget.action?.id ?? '',
      title: _title.text.trim(),
      category: _category,
      quantity: _quantity,
      date: _date,
      note: _note.text.trim(),
    );
    await _finish(
      context.read<ActionsCubit>().save(action),
      AppLocalizations.of(context).saved,
    );
  }

  Future<void> _delete() async {
    final l10n = AppLocalizations.of(context);
    final cubit = context.read<ActionsCubit>();
    final yes = await confirm(
      context,
      text: l10n.deleteConfirm,
      action: l10n.delete,
    );
    if (yes && mounted) {
      await _finish(cubit.delete(widget.action!.id), l10n.deleted);
    }
  }

  /// При ошибке форма остаётся открытой, чтобы не потерять введённое.
  Future<void> _finish(Future<Outcome> operation, String success) async {
    setState(() => _busy = true);
    final outcome = await operation;
    if (!mounted) return;
    setState(() => _busy = false);
    showOutcome(context, outcome, success);
    if (outcome.error == null) Navigator.pop(context);
  }

  @override
  Widget build(BuildContext context) {
    final l10n = AppLocalizations.of(context);
    final theme = Theme.of(context);
    final icon = CategoryIcon(_category, size: 88);

    return Scaffold(
      appBar: AppBar(
        title: Text(_editing ? l10n.editAction : l10n.newAction),
        actions: [
          if (_editing)
            IconButton(
              tooltip: l10n.delete,
              onPressed: _busy ? null : _delete,
              icon: const Icon(Icons.delete_outline),
            ),
        ],
      ),
      body: Form(
        key: _formKey,
        child: ListView(
          padding: const EdgeInsets.all(16),
          children: [
            Center(
              child: _editing
                  ? Hero(tag: 'action-${widget.action!.id}', child: icon)
                  : icon,
            ),
            const SizedBox(height: 12),
            Center(
              child: Text(
                l10n.pointsPlus(_category.basePoints * _quantity),
                style: theme.textTheme.titleLarge?.copyWith(
                  color: theme.colorScheme.primary,
                  fontWeight: FontWeight.w700,
                ),
              ),
            ),
            const SizedBox(height: 20),
            TextFormField(
              controller: _title,
              maxLength: 80,
              textCapitalization: TextCapitalization.sentences,
              decoration: InputDecoration(
                labelText: l10n.actionTitle,
                hintText: l10n.actionTitleHint,
              ),
              validator: (value) =>
                  (value ?? '').trim().isEmpty ? l10n.fieldRequired : null,
            ),
            const SizedBox(height: 8),
            Text(l10n.category, style: theme.textTheme.labelLarge),
            const SizedBox(height: 8),
            Wrap(
              spacing: 8,
              runSpacing: 4,
              children: [
                for (final category in EcoCategory.values)
                  ChoiceChip(
                    showCheckmark: false,
                    avatar: Icon(category.icon, color: category.color),
                    label: Text(category.label(l10n)),
                    selected: category == _category,
                    onSelected: (_) => setState(() => _category = category),
                  ),
              ],
            ),
            const SizedBox(height: 16),
            Row(
              children: [
                Expanded(
                  child: Text(
                    l10n.quantity,
                    style: theme.textTheme.titleMedium,
                  ),
                ),
                IconButton.filledTonal(
                  onPressed: _quantity > 1
                      ? () => setState(() => _quantity--)
                      : null,
                  icon: const Icon(Icons.remove),
                ),
                SizedBox(
                  width: 48,
                  child: Text(
                    '$_quantity',
                    textAlign: TextAlign.center,
                    style: theme.textTheme.titleLarge,
                  ),
                ),
                IconButton.filledTonal(
                  onPressed: _quantity < _maxQuantity
                      ? () => setState(() => _quantity++)
                      : null,
                  icon: const Icon(Icons.add),
                ),
              ],
            ),
            ListTile(
              contentPadding: EdgeInsets.zero,
              title: Text(l10n.date),
              subtitle: Text(DateFormat.yMMMMd(l10n.localeName).format(_date)),
              trailing: const Icon(Icons.calendar_month),
              onTap: _pickDate,
            ),
            const SizedBox(height: 8),
            TextFormField(
              controller: _note,
              maxLines: 3,
              textCapitalization: TextCapitalization.sentences,
              decoration: InputDecoration(labelText: l10n.note),
            ),
            const SizedBox(height: 24),
            FilledButton(
              onPressed: _busy ? null : _save,
              child: Text(l10n.save),
            ),
          ],
        ),
      ),
    );
  }
}
