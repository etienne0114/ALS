// ignore: unused_import
import 'package:intl/intl.dart' as intl;
import 'app_localizations.dart';

// ignore_for_file: type=lint

/// The translations for French (`fr`).
class AppLocalizationsFr extends AppLocalizations {
  AppLocalizationsFr([String locale = 'fr']) : super(locale);

  @override
  String get appTitle => 'Détection des Taches Angulaires';

  @override
  String get captureImage => 'Prendre une photo';

  @override
  String get uploadImage => 'Importer une image';

  @override
  String get offlineSyncing => 'Synchronisation des données hors ligne...';

  @override
  String get scanResult => 'Résultat de l\'analyse';

  @override
  String get healthy => 'Sain';

  @override
  String get infected => 'Infecté';

  @override
  String get recommendations => 'Recommandations';

  @override
  String get settings => 'Paramètres';

  @override
  String get language => 'Langue';

  @override
  String get theme => 'Thème';
}
