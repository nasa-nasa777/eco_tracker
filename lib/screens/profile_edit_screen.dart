import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';

import '../bloc/profile_cubit.dart';
import '../l10n/app_localizations.dart';
import '../models/user_profile.dart';
import '../widgets/status_views.dart';

class ProfileEditScreen extends StatefulWidget {
  const ProfileEditScreen({super.key, required this.profile});

  final UserProfile profile;

  @override
  State<ProfileEditScreen> createState() => _ProfileEditScreenState();
}

class _ProfileEditScreenState extends State<ProfileEditScreen> {
  final _formKey = GlobalKey<FormState>();
  late final _name = TextEditingController(text: widget.profile.name);
  late final _about = TextEditingController(text: widget.profile.about);
  late final _goal = TextEditingController(
    text: '${widget.profile.weeklyGoal}',
  );
  bool _busy = false;

  @override
  void dispose() {
    _name.dispose();
    _about.dispose();
    _goal.dispose();
    super.dispose();
  }

  Future<void> _save() async {
    if (!_formKey.currentState!.validate()) return;
    setState(() => _busy = true);
    final outcome = await context.read<ProfileCubit>().save(
          UserProfile(
            name: _name.text.trim(),
            about: _about.text.trim(),
            weeklyGoal: int.parse(_goal.text.trim()),
          ),
        );
    if (!mounted) return;
    setState(() => _busy = false);
    showOutcome(context, outcome, AppLocalizations.of(context).saved);
    if (outcome.error == null) Navigator.pop(context);
  }

  @override
  Widget build(BuildContext context) {
    final l10n = AppLocalizations.of(context);
    return Scaffold(
      appBar: AppBar(title: Text(l10n.editProfile)),
      body: Form(
        key: _formKey,
        child: ListView(
          padding: const EdgeInsets.all(16),
          children: [
            TextFormField(
              controller: _name,
              textCapitalization: TextCapitalization.words,
              decoration: InputDecoration(labelText: l10n.name),
              validator: (value) =>
                  (value ?? '').trim().isEmpty ? l10n.fieldRequired : null,
            ),
            const SizedBox(height: 16),
            TextFormField(
              controller: _about,
              maxLines: 3,
              maxLength: 200,
              textCapitalization: TextCapitalization.sentences,
              decoration: InputDecoration(labelText: l10n.about),
            ),
            const SizedBox(height: 16),
            TextFormField(
              controller: _goal,
              keyboardType: TextInputType.number,
              decoration: InputDecoration(labelText: l10n.weekGoalField),
              validator: (value) {
                final goal = int.tryParse((value ?? '').trim());
                return goal == null || goal < 10 || goal > 1000
                    ? l10n.goalRange
                    : null;
              },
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
