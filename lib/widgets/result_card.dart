import 'package:flutter/material.dart';
import '../models/load_record.dart';

class ResultCard extends StatelessWidget {
  final LoadRecord record;

  const ResultCard({super.key, required this.record});

  @override
  Widget build(BuildContext context) {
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
              record.applianceName,
              style: Theme.of(context).textTheme.headlineSmall?.copyWith(
                fontWeight: FontWeight.bold,
              ),
            ),
            const Divider(height: 24),
            _buildRow('Voltage', '${record.voltage.toStringAsFixed(1)} V'),
            _buildRow('Current', '${record.current.toStringAsFixed(2)} A'),
            _buildRow('Power', '${record.power.toStringAsFixed(0)} W'),
            _buildRow('Daily Energy', '${record.dailyEnergy.toStringAsFixed(3)} kWh'),
            _buildRow('Monthly Energy', '${record.monthlyEnergy.toStringAsFixed(2)} kWh'),
            _buildRow('Est. Monthly Cost', '\$${record.monthlyCost.toStringAsFixed(2)}'),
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