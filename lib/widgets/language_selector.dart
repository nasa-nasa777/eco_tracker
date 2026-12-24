import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';

import '../bloc/settings_cubit.dart';

/// Переключатель языка, меняет интерфейс без перезапуска.
class LanguageSelector extends StatelessWidget {
  const LanguageSelector({super.key});

  @override
  Widget build(BuildContext context) {
    final code = context.select<SettingsCubit, String>(
      (cubit) => cubit.state.locale.languageCode,
    );
    return SegmentedButton<String>(
      showSelectedIcon: false,
      segments: const [
        ButtonSegment(value: 'kk', label: Text('Қазақша')),
        ButtonSegment(value: 'ru', label: Text('Русский')),
        ButtonSegment(value: 'en', label: Text('English')),
      ],
      selected: {code},
      onSelectionChanged: (value) =>
          context.read<SettingsCubit>().setLocale(value.first),
    );
  }
}
