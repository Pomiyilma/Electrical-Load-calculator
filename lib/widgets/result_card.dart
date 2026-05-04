import 'package:flutter/material.dart';
import '../models/load_record.dart';
import '../l10n/app_localizations.dart';

class ResultCard extends StatelessWidget {
  final LoadRecord record;

  const ResultCard({super.key, required this.record});

  @override
  Widget build(BuildContext context) {
    final local = AppLocalizations.of(context)!;

    return Card(
      elevation: 6,
      shape: RoundedRectangleBorder(borderRadius: BorderRadius.circular(16)),
      margin: const EdgeInsets.only(top: 20),
      child: Padding(
        padding: const EdgeInsets.all(20),
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            Text(
              '${local.resultFor} ${record.applianceName}',
              style: Theme.of(context).textTheme.headlineSmall?.copyWith(
                fontWeight: FontWeight.bold,
              ),
            ),
            const Divider(height: 24),
            _buildRow(local.power, '${record.power.toStringAsFixed(0)} W'),
            _buildRow(local.voltage ?? 'Voltage', '${record.voltage.toStringAsFixed(1)} V'),
            _buildRow(local.current ?? 'Current', '${record.current.toStringAsFixed(2)} A'),
            _buildRow(local.dailyEnergy, '${record.dailyEnergy.toStringAsFixed(3)} kWh'),
            _buildRow(local.monthlyEnergy, '${record.monthlyEnergy.toStringAsFixed(2)} kWh'),
            _buildRow(local.monthlyCost, '\$${record.monthlyCost.toStringAsFixed(2)}'),
          ],
        ),
      ),
    );
  }

  Widget _buildRow(String label, String value) {
    return Padding(
      padding: const EdgeInsets.symmetric(vertical: 8),
      child: Row(
        mainAxisAlignment: MainAxisAlignment.spaceBetween,
        children: [
          Text(label, style: const TextStyle(fontSize: 16)),
          Text(
            value,
            style: const TextStyle(fontWeight: FontWeight.bold, fontSize: 16),
          ),
        ],
      ),
    );
  }
}