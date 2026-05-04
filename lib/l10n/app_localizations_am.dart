// ignore: unused_import
import 'package:intl/intl.dart' as intl;
import 'app_localizations.dart';

// ignore_for_file: type=lint

/// The translations for Amharic (`am`).
class AppLocalizationsAm extends AppLocalizations {
  AppLocalizationsAm([String locale = 'am']) : super(locale);

  @override
  String get appTitle => 'የኤሌክትሪክ ሸክም ማስሊያ';

  @override
  String get calculate => 'አስላ';

  @override
  String get clear => 'አጽዳ';

  @override
  String get applianceName => 'የመሳሪያ ስም';

  @override
  String get voltage => 'ቮልቴጅ (V)';

  @override
  String get current => 'ጅረት (A)';

  @override
  String get hoursPerDay => 'በቀን የሚጠቀሙበት ሰዓት';

  @override
  String get ratePerKwh => 'በኪሎዋት ሰዓት ዋጋ';

  @override
  String get resultFor => 'ውጤት';

  @override
  String get power => 'ኃይል';

  @override
  String get dailyEnergy => 'ዕለታዊ ኃይል';

  @override
  String get monthlyEnergy => 'ወርሃዊ ኃይል';

  @override
  String get monthlyCost => 'ወርሃዊ ወጪ';

  @override
  String get history => 'ታሪክ';

  @override
  String get noCalculationsYet => 'እስካሁን ምንም ስሌት አላደረጉም።\nአስላ!';

  @override
  String get calculationSaved => 'ስሌቱ በታሪክ ተቀምጧል ✓';

  @override
  String get historyCleared => 'ታሪኩ ተጠርጧል';

  @override
  String get estimateEnergyUsage => 'የኃይል ፍጆታ ግምት';

  @override
  String get instantCalculation => 'የኃይል እና ወጪ ስሌት በፍጥነት';
}
