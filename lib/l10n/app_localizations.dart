import 'dart:async';

import 'package:flutter/widgets.dart';
import 'package:material_ui/material_ui.dart' show GlobalMaterialLocalizations;
import 'package:intl/intl.dart' as intl;

import 'app_localizations_en.dart' deferred as app_localizations_en;
import 'app_localizations_es.dart' deferred as app_localizations_es;

// ignore_for_file: type=lint

/// Callers can lookup localized strings with an instance of AppLocalizations
/// returned by `AppLocalizations.of(context)`.
///
/// Applications need to include `AppLocalizations.delegate()` in their app's
/// `localizationDelegates` list, and the locales they support in the app's
/// `supportedLocales` list. For example:
///
/// ```dart
/// import 'l10n/app_localizations.dart';
///
/// return MaterialApp(
///   localizationsDelegates: AppLocalizations.localizationsDelegates,
///   supportedLocales: AppLocalizations.supportedLocales,
///   home: MyApplicationHome(),
/// );
/// ```
///
/// ## Update pubspec.yaml
///
/// Please make sure to update your pubspec.yaml to include the following
/// packages:
///
/// ```yaml
/// dependencies:
///   # Internationalization support.
///   flutter_localizations:
///     sdk: flutter
///   intl: any # Use the pinned version from flutter_localizations
///
///   # Rest of dependencies
/// ```
///
/// ## iOS Applications
///
/// iOS applications define key application metadata, including supported
/// locales, in an Info.plist file that is built into the application bundle.
/// To configure the locales supported by your app, you’ll need to edit this
/// file.
///
/// First, open your project’s ios/Runner.xcworkspace Xcode workspace file.
/// Then, in the Project Navigator, open the Info.plist file under the Runner
/// project’s Runner folder.
///
/// Next, select the Information Property List item, select Add Item from the
/// Editor menu, then select Localizations from the pop-up menu.
///
/// Select and expand the newly-created Localizations item then, for each
/// locale your application supports, add a new item and select the locale
/// you wish to add from the pop-up menu in the Value field. This list should
/// be consistent with the languages listed in the AppLocalizations.supportedLocales
/// property.
abstract class AppLocalizations {
  AppLocalizations(String locale)
    : localeName = intl.Intl.canonicalizedLocale(locale.toString());

  final String localeName;

  static AppLocalizations? of(BuildContext context) {
    return Localizations.of<AppLocalizations>(context, AppLocalizations);
  }

  static const LocalizationsDelegate<AppLocalizations> delegate =
      _AppLocalizationsDelegate();

  /// A list of this localizations delegate along with the default localizations
  /// delegates.
  ///
  /// Returns a list of localizations delegates containing this delegate along with
  /// GlobalMaterialLocalizations.delegates.
  ///
  /// Additional delegates can be added by appending to this list in
  /// MaterialApp. This list does not have to be used at all if a custom list
  /// of delegates is preferred or required.
  static const List<LocalizationsDelegate<dynamic>> localizationsDelegates =
      <LocalizationsDelegate<dynamic>>[
        delegate,
        ...GlobalMaterialLocalizations.delegates,
      ];

  /// A list of this localizations delegate's supported locales.
  static const List<Locale> supportedLocales = <Locale>[
    Locale('en'),
    Locale('es'),
  ];

  /// Role used in Home Screen
  ///
  /// In en, this message translates to:
  /// **'Web Developer'**
  String get role;

  /// Pitch used in Home Screen
  ///
  /// In en, this message translates to:
  /// **'I design and ship web applications and the APIs behind them.\nThe projects here are software I built, ran, and can walk through from the repository.'**
  String get pitch;

  /// Title for Personal Projects project card in Projects Screen
  ///
  /// In en, this message translates to:
  /// **'Personal Projects'**
  String get personal_projects_title;

  /// Summary for Personal Projects project card in Projects Screen
  ///
  /// In en, this message translates to:
  /// **'GitHub-like web application for browsing the source code of personal projects.'**
  String get personal_projects_summary;

  /// Problem for Personal Projects project card in Projects Screen
  ///
  /// In en, this message translates to:
  /// **'A project should be browsable in one place: its tree, its files, its commits, its issues, and a download of any point in its history.'**
  String get personal_projects_problem;

  /// Built for Personal Projects project card in Projects Screen
  ///
  /// In en, this message translates to:
  /// **'The React frontend walks repository trees, previews files, compares commits, tracks issues, and downloads a project at any point in its history. A Go API, built with Gin and GraphQL, stores project metadata in MongoDB and reads the repositories on disk through libgit2.'**
  String get personal_projects_built;

  /// Decisions for Personal Projects project card in Projects Screen
  ///
  /// In en, this message translates to:
  /// **'React for the frontend.\nGo, Gin, and GraphQL for the API.\nMongoDB for project metadata, and libgit2 for the repositories on disk.'**
  String get personal_projects_decisions;

  /// Outcome for Personal Projects project card in Projects Screen
  ///
  /// In en, this message translates to:
  /// **'The app is under maintenance and not publicly available. The React client and the Go API each have their source code available on GitHub.'**
  String get personal_projects_outcome;

  /// Title for Personal Portfolio project card in Projects Screen
  ///
  /// In en, this message translates to:
  /// **'Personal Portfolio'**
  String get personal_portfolio_title;

  /// Summary for Personal Portfolio project card in Projects Screen
  ///
  /// In en, this message translates to:
  /// **'Portfolio website for showcasing personal projects and certificates in a clean, fast, and organized way.'**
  String get personal_portfolio_summary;

  /// Problem for Personal Portfolio project card in Projects Screen
  ///
  /// In en, this message translates to:
  /// **'A portfolio website should showcase personal projects and certificates in a clean, fast, and organized way.'**
  String get personal_portfolio_problem;

  /// Built for Personal Portfolio project card in Projects Screen
  ///
  /// In en, this message translates to:
  /// **'The website is built with Flutter and Dart, and uses the Material UI library for the UI.'**
  String get personal_portfolio_built;

  /// Decisions for Personal Portfolio project card in Projects Screen
  ///
  /// In en, this message translates to:
  /// **'Flutter and Dart for the website.'**
  String get personal_portfolio_decisions;

  /// Outcome for Personal Portfolio project card in Projects Screen
  ///
  /// In en, this message translates to:
  /// **'The website is published, receiving regular updates and maintenance. Its source code is available on GitHub.'**
  String get personal_portfolio_outcome;

  /// Title for Pass the Bomb Idea project card in Projects Screen
  ///
  /// In en, this message translates to:
  /// **'Pass the Bomb Idea'**
  String get pass_the_bomb_idea_title;

  /// Summary for Pass the Bomb Idea project card in Projects Screen
  ///
  /// In en, this message translates to:
  /// **'Roblox experience inspired by the existing Pass the Bomb experience.'**
  String get pass_the_bomb_idea_summary;

  /// Problem for Pass the Bomb Idea project card in Projects Screen
  ///
  /// In en, this message translates to:
  /// **'The round needs one bomb that players pass by touch, when a player dies they are eliminated, and a shrinking map when few players remain.'**
  String get pass_the_bomb_idea_problem;

  /// Built for Pass the Bomb Idea project card in Projects Screen
  ///
  /// In en, this message translates to:
  /// **'One player carries a bomb that can be passed by touch. Players who die are eliminated, and the last one standing wins. When few players remain, sudden death shrinks the map.'**
  String get pass_the_bomb_idea_built;

  /// Decisions for Pass the Bomb Idea project card in Projects Screen
  ///
  /// In en, this message translates to:
  /// **'The round, bomb, and map logic are split into version-controlled Luau modules with Rojo.'**
  String get pass_the_bomb_idea_decisions;

  /// Outcome for Pass the Bomb Idea project card in Projects Screen
  ///
  /// In en, this message translates to:
  /// **'The experience is published on Roblox, and its Luau source is available on GitHub.'**
  String get pass_the_bomb_idea_outcome;

  /// Title for Tower of Hell Idea project card in Projects Screen
  ///
  /// In en, this message translates to:
  /// **'Tower of Hell Idea'**
  String get tower_of_hell_idea_title;

  /// Summary for Tower of Hell Idea project card in Projects Screen
  ///
  /// In en, this message translates to:
  /// **'Roblox experience inspired by the existing Tower of Hell experience.'**
  String get tower_of_hell_idea_summary;

  /// Problem for Tower of Hell Idea project card in Projects Screen
  ///
  /// In en, this message translates to:
  /// **'The round needs a tower of random sections, a timer, and a return to the lobby when time runs out.'**
  String get tower_of_hell_idea_problem;

  /// Built for Tower of Hell Idea project card in Projects Screen
  ///
  /// In en, this message translates to:
  /// **'The tower is built by stacking random sections, and players must reach the top before the timer hits zero to earn points. When time runs out, everyone returns to the lobby and a new tower is generated.'**
  String get tower_of_hell_idea_built;

  /// Decisions for Tower of Hell Idea project card in Projects Screen
  ///
  /// In en, this message translates to:
  /// **'The tower generation, the timer, and scoring are split into version-controlled Luau modules with Rojo.'**
  String get tower_of_hell_idea_decisions;

  /// Outcome for Tower of Hell Idea project card in Projects Screen
  ///
  /// In en, this message translates to:
  /// **'The experience is published on Roblox, and its Luau source is available on GitHub.'**
  String get tower_of_hell_idea_outcome;
}

class _AppLocalizationsDelegate
    extends LocalizationsDelegate<AppLocalizations> {
  const _AppLocalizationsDelegate();

  @override
  Future<AppLocalizations> load(Locale locale) {
    return lookupAppLocalizations(locale);
  }

  @override
  bool isSupported(Locale locale) =>
      <String>['en', 'es'].contains(locale.languageCode);

  @override
  bool shouldReload(_AppLocalizationsDelegate old) => false;
}

Future<AppLocalizations> lookupAppLocalizations(Locale locale) {
  // Lookup logic when only language code is specified.
  switch (locale.languageCode) {
    case 'en':
      return app_localizations_en.loadLibrary().then(
        (dynamic _) => app_localizations_en.AppLocalizationsEn(),
      );
    case 'es':
      return app_localizations_es.loadLibrary().then(
        (dynamic _) => app_localizations_es.AppLocalizationsEs(),
      );
  }

  throw FlutterError(
    'AppLocalizations.delegate failed to load unsupported locale "$locale". This is likely '
    'an issue with the localizations generation tool. Please file an issue '
    'on GitHub with a reproducible sample app and the gen-l10n configuration '
    'that was used.',
  );
}
