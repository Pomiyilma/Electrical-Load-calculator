import 'package:flutter/material.dart';
import '../models/load_record.dart';
import '../services/storage_service.dart';
import '../l10n/app_localizations.dart';   // ← Important

class HistoryScreen extends StatefulWidget {
  const HistoryScreen({super.key});

  @override
  State<HistoryScreen> createState() => _HistoryScreenState();
}

class _HistoryScreenState extends State<HistoryScreen> {
  late Future<List<LoadRecord>> _historyFuture;

  @override
  void initState() {
    super.initState();
    _loadHistory();
  }

  void _loadHistory() {
    _historyFuture = StorageService.getRecords();
  }

  Future<void> _clearHistory() async {
    await StorageService.clearHistory();
    setState(() {
      _loadHistory();
    });

    if (mounted) {
      final local = AppLocalizations.of(context)!;
      ScaffoldMessenger.of(context).showSnackBar(
        SnackBar(content: Text(local.historyCleared)),
      );
    }
  }

  String _formatDate(DateTime date) {
    return '${date.day}/${date.month}/${date.year} ${date.hour}:${date.minute.toString().padLeft(2, '0')}';
  }

  Widget _buildHistoryCard(LoadRecord record) {
    final local = AppLocalizations.of(context)!;

    return Card(
      margin: const EdgeInsets.only(bottom: 12),
      child: Padding(
        padding: const EdgeInsets.all(16),
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            Row(
              mainAxisAlignment: MainAxisAlignment.spaceBetween,
              children: [
                Text(
                  record.applianceName,
                  style: Theme.of(context).textTheme.titleLarge,
                ),
                Text(
                  '\$${record.monthlyCost.toStringAsFixed(2)}',
                  style: const TextStyle(
                    fontSize: 18,
                    fontWeight: FontWeight.bold,
                    color: Colors.green,
                  ),
                ),
              ],
            ),
            Text(
              _formatDate(record.createdAt),
              style: const TextStyle(color: Colors.grey),
            ),
            const Divider(height: 20),
            _row(local.power, '${record.power.toStringAsFixed(0)} W'),
            _row(local.dailyEnergy, '${record.dailyEnergy.toStringAsFixed(3)} kWh'),
            _row(local.monthlyEnergy, '${record.monthlyEnergy.toStringAsFixed(2)} kWh'),
          ],
        ),
      ),
    );
  }

  Widget _row(String label, String value) {
    return Padding(
      padding: const EdgeInsets.symmetric(vertical: 4),
      child: Row(
        mainAxisAlignment: MainAxisAlignment.spaceBetween,
        children: [
          Text(label),
          Text(
            value,
            style: const TextStyle(fontWeight: FontWeight.bold),
          ),
        ],
      ),
    );
  }

  @override
  Widget build(BuildContext context) {
    final local = AppLocalizations.of(context)!;

    return Scaffold(
      appBar: AppBar(
        title: Text(local.history),
        actions: [
          IconButton(
            icon: const Icon(Icons.delete),
            tooltip: local.historyCleared,
            onPressed: _clearHistory,
          ),
        ],
      ),
      body: FutureBuilder<List<LoadRecord>>(
        future: _historyFuture,
        builder: (context, snapshot) {
          if (snapshot.connectionState == ConnectionState.waiting) {
            return const Center(child: CircularProgressIndicator());
          }

          if (snapshot.hasError) {
            return Center(child: Text('Error loading history'));
          }

          final records = snapshot.data ?? [];

          if (records.isEmpty) {
            return Center(
              child: Text(
                local.noCalculationsYet,
                textAlign: TextAlign.center,
                style: const TextStyle(fontSize: 16),
              ),
            );
          }

          return ListView.builder(
            padding: const EdgeInsets.all(16),
            itemCount: records.length,
            itemBuilder: (context, index) => _buildHistoryCard(records[index]),
          );
        },
      ),
    );
  }
}