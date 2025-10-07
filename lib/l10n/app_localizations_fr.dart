// ignore: unused_import
import 'package:intl/intl.dart' as intl;
import 'app_localizations.dart';

// ignore_for_file: type=lint

/// The translations for French (`fr`).
class AppLocalizationsFr extends AppLocalizations {
  AppLocalizationsFr([String locale = 'fr']) : super(locale);

  @override
  String get appTitle => 'Modèle Flutter';

  @override
  String get home => 'Accueil';

  @override
  String get welcome => 'Bienvenue !';

  @override
  String get welcomeMessage =>
      'Ceci est votre application modèle Flutter avec une architecture standardisée et des modèles de conception.';

  @override
  String get dashboard => 'Tableau de bord';

  @override
  String get dashboardDescription => 'Voir votre tableau de bord principal';

  @override
  String get settings => 'Paramètres';

  @override
  String get settingsDescription =>
      'Configurer les préférences de l\'application';

  @override
  String get profile => 'Profil';

  @override
  String get profileDescription => 'Gérer votre profil';

  @override
  String get help => 'Aide';

  @override
  String get helpDescription => 'Obtenir de l\'aide et du support';

  @override
  String get login => 'Connexion';

  @override
  String get email => 'Email';

  @override
  String get password => 'Mot de passe';

  @override
  String get signIn => 'Se connecter';

  @override
  String get signingIn => 'Connexion en cours...';

  @override
  String get emailRequired => 'L\'email est requis';

  @override
  String get emailInvalid => 'Veuillez entrer un email valide';

  @override
  String get passwordRequired => 'Le mot de passe est requis';

  @override
  String get passwordTooShort =>
      'Le mot de passe doit contenir au moins 6 caractères';

  @override
  String get logout => 'Déconnexion';

  @override
  String get logoutConfirmation =>
      'Êtes-vous sûr de vouloir vous déconnecter ?';

  @override
  String get language => 'Langue';

  @override
  String get french => 'Français';

  @override
  String get arabic => 'العربية';

  @override
  String get english => 'English';

  @override
  String get selectLanguage => 'Sélectionner la langue';

  @override
  String get cancel => 'Annuler';

  @override
  String get confirm => 'Confirmer';

  @override
  String get ok => 'OK';

  @override
  String get retry => 'Réessayer';

  @override
  String get loading => 'Chargement...';

  @override
  String get error => 'Erreur';

  @override
  String get success => 'Succès';
}
