import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:intl/intl.dart';

import '../bloc/air_quality_cubit.dart';
import '../bloc/settings_cubit.dart';
import '../l10n/app_localizations.dart';
import '../models/air_quality.dart';
import '../models/city.dart';
import '../utils/load_status.dart';
import '../widgets/status_views.dart';

class AirScreen extends StatelessWidget {
  const AirScreen({super.key});

  @override
  Widget build(BuildContext context) {
    final l10n = AppLocalizations.of(context);
    final city = context.select<SettingsCubit, City>(
      (cubit) => cubit.state.city,
    );
    Future<void> reload() => context.read<AirQualityCubit>().load(city);

    return Scaffold(
      appBar: AppBar(
        title: Text(l10n.airTitle),
        actions: [
          IconButton(
            tooltip: l10n.retry,
            onPressed: reload,
            icon: const Icon(Icons.refresh),
          ),
        ],
      ),
      body: Column(
        children: [
          Padding(
            padding: const EdgeInsets.fromLTRB(16, 8, 16, 8),
            child: DropdownButtonFormField<City>(
              initialValue: city,
              decoration: InputDecoration(labelText: l10n.city),
              items: [
                for (final item in City.values)
                  DropdownMenuItem(
                    value: item,
                    child: Text(item.title(l10n.localeName)),
                  ),
              ],
              onChanged: (value) {
                if (value == null) return;
                context.read<SettingsCubit>().setCity(value);
                context.read<AirQualityCubit>().load(value);
              },
            ),
          ),
          Expanded(
            child: BlocBuilder<AirQualityCubit, AirQualityState>(
              builder: (context, state) => AnimatedSwitcher(
                duration: const Duration(milliseconds: 300),
                child: switch (state.status) {
                  LoadStatus.loading => const LoadingView(),
                  LoadStatus.failure => MessageView.error(
                      context,
                      state.error,
                      onRetry: reload,
                    ),
                  LoadStatus.empty => MessageView(
                      icon: Icons.sensors_off,
                      text: l10n.airEmpty,
                      onRetry: reload,
                    ),
                  LoadStatus.success => _AirDetails(air: state.air!),
                },
              ),
            ),
          ),
        ],
      ),
    );
  }
}

class _AirDetails extends StatelessWidget {
  const _AirDetails({required this.air});

  final CurrentAir air;

  @override
  Widget build(BuildContext context) {
    final l10n = AppLocalizations.of(context);
    final text = Theme.of(context).textTheme;
    final level = air.level!;
    final (label, color) = switch (level) {
      AqiLevel.good => (l10n.aqiGood, const Color(0xFF1F7A4D)),
      AqiLevel.fair => (l10n.aqiFair, const Color(0xFF4F7A1F)),
      AqiLevel.moderate => (l10n.aqiModerate, const Color(0xFF8F6500)),
      AqiLevel.poor => (l10n.aqiPoor, const Color(0xFFB4483C)),
      AqiLevel.veryPoor => (l10n.aqiVeryPoor, const Color(0xFF8E2A4A)),
      AqiLevel.extreme => (l10n.aqiExtreme, const Color(0xFF5B2A86)),
    };
    final goodAir = level == AqiLevel.good || level == AqiLevel.fair;
    final time = air.time;

    return ListView(
      padding: const EdgeInsets.all(16),
      children: [
        Card(
          color: color,
          child: Padding(
            padding: const EdgeInsets.all(24),
            child: Column(
              children: [
                Text(
                  l10n.aqiLabel,
                  style: text.titleMedium?.copyWith(color: Colors.white),
                ),
                Text(
                  '${air.aqi}',
                  style: text.displayLarge?.copyWith(
                    color: Colors.white,
                    fontWeight: FontWeight.w700,
                  ),
                ),
                Text(
                  label,
                  style: text.headlineSmall?.copyWith(color: Colors.white),
                ),
              ],
            ),
          ),
        ),
        const SizedBox(height: 12),
        Card(
          child: ListTile(
            leading: Icon(goodAir ? Icons.directions_bike : Icons.masks),
            title: Text(goodAir ? l10n.airTipGood : l10n.airTipBad),
          ),
        ),
        const SizedBox(height: 12),
        Card(
          child: Column(
            children: [
              _Pollutant('PM2.5', air.pm25),
              _Pollutant('PM10', air.pm10),
              _Pollutant('NO₂', air.no2),
              _Pollutant('O₃', air.ozone),
            ],
          ),
        ),
        const SizedBox(height: 12),
        if (time != null)
          Text(
            l10n.updatedAt(
              DateFormat.MMMd(l10n.localeName).add_Hm().format(time),
            ),
            style: text.bodySmall,
          ),
        Text(l10n.airSource, style: text.bodySmall),
      ],
    );
  }
}

class _Pollutant extends StatelessWidget {
  const _Pollutant(this.name, this.value);

  final String name;
  final double? value;

  @override
  Widget build(BuildContext context) => ListTile(
        title: Text(name),
        trailing: Text(
          value == null ? '–' : '${value!.toStringAsFixed(1)} µg/m³',
          style: Theme.of(context).textTheme.titleMedium,
        ),
      );
}
