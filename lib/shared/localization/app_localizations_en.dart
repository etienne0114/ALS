// ignore: unused_import
import 'package:intl/intl.dart' as intl;
import 'app_localizations.dart';

// ignore_for_file: type=lint

/// The translations for English (`en`).
class AppLocalizationsEn extends AppLocalizations {
  AppLocalizationsEn([String locale = 'en']) : super(locale);

  @override
  String get appTitle => 'Angular Leaf Spot Detection';

  @override
  String get captureImage => 'Capture Image';

  @override
  String get uploadImage => 'Upload Image';

  @override
  String get offlineSyncing => 'Syncing offline data...';

  @override
  String get scanResult => 'Scan Result';

  @override
  String get healthy => 'Healthy';

  @override
  String get infected => 'Infected';

  @override
  String get recommendations => 'Recommendations';

  @override
  String get settings => 'Settings';

  @override
  String get language => 'Language';

  @override
  String get theme => 'Theme';
}
