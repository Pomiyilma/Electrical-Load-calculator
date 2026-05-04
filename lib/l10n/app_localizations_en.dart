// ignore: unused_import
import 'package:intl/intl.dart' as intl;
import 'app_localizations.dart';

// ignore_for_file: type=lint

/// The translations for English (`en`).
class AppLocalizationsEn extends AppLocalizations {
  AppLocalizationsEn([String locale = 'en']) : super(locale);

  @override
  String get appTitle => 'Electrical Load Calculator';

  @override
  String get calculate => 'Calculate';

  @override
  String get clear => 'Clear';

  @override
  String get applianceName => 'Appliance Name';

  @override
  String get voltage => 'Voltage (V)';

  @override
  String get current => 'Current (A)';

  @override
  String get hoursPerDay => 'Usage Hours per Day';

  @override
  String get ratePerKwh => 'Electricity Rate per kWh';

  @override
  String get resultFor => 'Result for';

  @override
  String get power => 'Power';

  @override
  String get dailyEnergy => 'Daily Energy';

  @override
  String get monthlyEnergy => 'Monthly Energy';

  @override
  String get monthlyCost => 'Est. Monthly Cost';

  @override
  String get history => 'History';

  @override
  String get noCalculationsYet => 'No calculations yet.\nStart calculating!';

  @override
  String get calculationSaved => 'Calculation saved to history ✓';

  @override
  String get historyCleared => 'History cleared';

  @override
  String get estimateEnergyUsage => 'Estimate Energy Usage';

  @override
  String get instantCalculation => 'Instant power & cost calculation';
}
