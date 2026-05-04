// lib/screens/calculator_screen.dart
import 'package:flutter/material.dart';
import '../models/load_record.dart';
import '../services/load_calculator_service.dart';
import '../services/storage_service.dart';
import '../widgets/result_card.dart';
import 'history_screen.dart';

class CalculatorScreen extends StatefulWidget {
  const CalculatorScreen({super.key});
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
    // Always dispose controllers to prevent memory leaks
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
        const SnackBar(content: Text('Calculation is saved to history ✓')),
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
    return Scaffold(
      appBar: AppBar(
        title: const Text('Energy Load Calculator'),
        centerTitle: true,
        actions: [
          IconButton(
            icon: const Icon(Icons.history),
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
              Card(
                color: Colors.lightBlue.shade50,
                child: Padding(
                  padding: const EdgeInsets.all(20),
                  child: Column(
                    children: const [
                      Icon(Icons.flash_on, size: 48, color: Colors.indigo),
                      SizedBox(height: 12),
                      Text(
                        "Estimate Energy Usage",
                        style: TextStyle(fontSize: 20, fontWeight: FontWeight.bold),
                      ),
                      Text("Instant power & cost calculation"),
                    ],
                  ),
                ),
              ),

              const SizedBox(height: 24),  // the gap between the card and the text boxes

              // Input Fields (make a reusable widget later for the rest for learning)
              TextFormField(
                controller: _applianceController,
                decoration: const InputDecoration(
                  labelText: "Appliance Name",
                  prefixIcon: Icon(Icons.electrical_services),
                  border: OutlineInputBorder(),
                ),
                validator: (val) => val?.trim().isEmpty ?? true ? "Required" : null,
              ),
              const SizedBox(height: 16),

              //reused the above TextFormField for all
              _buildNumberField(_voltageController, "Voltage (V)", "220", Icons.bolt),
              _buildNumberField(_currentController, "Current (A)", "0.5", Icons.power),
              _buildNumberField(_hoursController, "Hours per Day", "8", Icons.timer),
              _buildNumberField(_rateController, "Rate per kWh (\$)", "0.12", Icons.attach_money),

              const SizedBox(height: 24),

              Row(
                children: [
                  Expanded(
                    child: ElevatedButton.icon(
                      onPressed: _calculate,
                      icon: const Icon(Icons.calculate),
                      label: const Text("CALCULATE"),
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
                      label: const Text("CLEAR"),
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

  Widget _buildNumberField(
      TextEditingController controller,
      String label,
      String hint,
      IconData icon,
      ) {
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