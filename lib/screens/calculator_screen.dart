import 'package:flutter/material.dart';
import '../models/load_record.dart';
import '../services/load_calculator_service.dart';
import '../services/storage_service.dart';
import '../widgets/result_card.dart';
import 'history_screen.dart';
import '../l10n/app_localizations.dart';

class CalculatorScreen extends StatefulWidget {
  final VoidCallback onLanguageToggle;
  const CalculatorScreen({super.key, required this.onLanguageToggle});

  @override
  State<CalculatorScreen> createState() => _CalculatorScreenState();
}

class _CalculatorScreenState extends State<CalculatorScreen> {
  final _formKey = GlobalKey<FormState>();

  final _applianceController = TextEditingController();
  final _voltageController = TextEditingController();
  final _currentController = TextEditingController();
  final _hoursController = TextEditingController();
  final _rateController = TextEditingController();

  LoadRecord? _currentResult;

  @override
  void dispose() {
    _applianceController.dispose();
    _voltageController.dispose();
    _currentController.dispose();
    _hoursController.dispose();
    _rateController.dispose();
    super.dispose();
  }

  Future<void> _calculate() async {
    if (!_formKey.currentState!.validate()) return;

    final record = LoadCalculatorService.calculate(
      applianceName: _applianceController.text.trim(),
      voltage: double.parse(_voltageController.text),
      current: double.parse(_currentController.text),
      hoursPerDay: double.parse(_hoursController.text),
      ratePerKwh: double.parse(_rateController.text),
    );

    await StorageService.saveRecord(record);

    setState(() => _currentResult = record);

    if (mounted) {
      ScaffoldMessenger.of(context).showSnackBar(
        SnackBar(
          content: Text(AppLocalizations.of(context)!.calculationSaved),
        ),
      );
    }
  }

  void _clearForm() {
    _applianceController.clear();
    _voltageController.clear();
    _currentController.clear();
    _hoursController.clear();
    _rateController.clear();
    setState(() => _currentResult = null);
  }

  @override
  Widget build(BuildContext context) {
    final local = AppLocalizations.of(context)!;   // ← This makes localization easy

    return Scaffold(
      appBar: AppBar(
        title: Text(
            local.appTitle,
            style: const TextStyle(
              fontSize: 18,
              fontWeight: FontWeight.bold,
            )
        ),
        centerTitle: false,
        actions: [
          TextButton(
            onPressed: widget.onLanguageToggle,
            child: Text(
              Localizations.localeOf(context).languageCode == 'am' ? "En" : "አማ",
              style: const TextStyle(
                fontSize: 18,
                color: Colors.black,
              ),
            ),
          ),
          IconButton(
            icon: const Icon(Icons.history),
            tooltip: local.history,
            onPressed: () => Navigator.push(
              context,
              MaterialPageRoute(builder: (_) => const HistoryScreen()),
            ),
          ),
        ],
      ),
      body: SingleChildScrollView(
        padding: const EdgeInsets.all(20),
        child: Form(
          key: _formKey,
          child: Column(
            crossAxisAlignment: CrossAxisAlignment.center,
            children: [
              // Hero Card
              // Hero Card
              Card(
                color: Colors.lightBlue.shade50,
                child: Padding(
                  padding: const EdgeInsets.all(20),
                  child: Column(
                    children: [
                      const Icon(Icons.flash_on, size: 48, color: Colors.indigo),
                      const SizedBox(height: 12),
                      Text(
                        local.estimateEnergyUsage,
                        style: const TextStyle(fontSize: 20, fontWeight: FontWeight.bold),
                      ),
                      Text(local.instantCalculation),
                    ],
                  ),
                ),
              ),

              const SizedBox(height: 24),

              // Input Fields
              TextFormField(
                controller: _applianceController,
                decoration: InputDecoration(
                  labelText: local.applianceName,
                  prefixIcon: const Icon(Icons.electrical_services),
                  border: const OutlineInputBorder(),
                ),
                validator: (val) => val?.trim().isEmpty ?? true ? "Required" : null,
              ),
              const SizedBox(height: 16),

              _buildNumberField(
                controller: _voltageController,
                label: local.voltage,
                hint: "220",
                icon: Icons.bolt,
              ),
              _buildNumberField(
                controller: _currentController,
                label: local.current,
                hint: "0.5",
                icon: Icons.power,
              ),
              _buildNumberField(
                controller: _hoursController,
                label: local.hoursPerDay,
                hint: "8",
                icon: Icons.timer,
              ),
              _buildNumberField(
                controller: _rateController,
                label: local.ratePerKwh,
                hint: "0.12",
                icon: Icons.attach_money,
              ),

              const SizedBox(height: 24),

              Row(
                children: [
                  Expanded(
                    child: ElevatedButton.icon(
                      onPressed: _calculate,
                      icon: const Icon(Icons.calculate),
                      label: Text(local.calculate),
                      style: ElevatedButton.styleFrom(
                        padding: const EdgeInsets.symmetric(vertical: 16),
                      ),
                    ),
                  ),
                  const SizedBox(width: 12),
                  Expanded(
                    child: OutlinedButton.icon(
                      onPressed: _clearForm,
                      icon: const Icon(Icons.clear),
                      label: Text(local.clear),
                      style: OutlinedButton.styleFrom(
                        padding: const EdgeInsets.symmetric(vertical: 16),
                      ),
                    ),
                  ),
                ],
              ),

              if (_currentResult != null) ...[
                const SizedBox(height: 30),
                ResultCard(record: _currentResult!),
              ],
            ],
          ),
        ),
      ),
    );
  }

  Widget _buildNumberField({
    required TextEditingController controller,
    required String label,
    required String hint,
    required IconData icon,
  }) {
    return Padding(
      padding: const EdgeInsets.only(bottom: 16),
      child: TextFormField(
        controller: controller,
        keyboardType: TextInputType.number,
        decoration: InputDecoration(
          labelText: label,
          hintText: hint,
          prefixIcon: Icon(icon),
          border: const OutlineInputBorder(),
        ),
        validator: (value) {
          if (value?.trim().isEmpty ?? true) return "Required";
          final num = double.tryParse(value!);
          if (num == null || num <= 0) return "Enter valid positive number";
          return null;
        },
      ),
    );
  }
}