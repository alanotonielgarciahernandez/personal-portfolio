// ignore: unused_import
import 'package:intl/intl.dart' as intl;
import 'app_localizations.dart';

// ignore_for_file: type=lint

/// The translations for English (`en`).
class AppLocalizationsEn extends AppLocalizations {
  AppLocalizationsEn([String locale = 'en']) : super(locale);

  @override
  String get role => 'Web Developer';

  @override
  String get pitch =>
      'I design and ship web applications and the APIs behind them.\nThe projects here are software I built, ran, and can walk through from the repository.';

  @override
  String get personal_projects_title => 'Personal Projects';

  @override
  String get personal_projects_summary =>
      'GitHub-like web application for browsing the source code of personal projects.';

  @override
  String get personal_projects_problem =>
      'A project should be browsable in one place: its tree, its files, its commits, its issues, and a download of any point in its history.';

  @override
  String get personal_projects_built =>
      'The React frontend walks repository trees, previews files, compares commits, tracks issues, and downloads a project at any point in its history. A Go API, built with Gin and GraphQL, stores project metadata in MongoDB and reads the repositories on disk through libgit2.';

  @override
  String get personal_projects_decisions =>
      'React for the frontend.\nGo, Gin, and GraphQL for the API.\nMongoDB for project metadata, and libgit2 for the repositories on disk.';

  @override
  String get personal_projects_outcome =>
      'The app is under maintenance and not publicly available. The React client and the Go API each have their source code available on GitHub.';

  @override
  String get personal_portfolio_title => 'Personal Portfolio';

  @override
  String get personal_portfolio_summary =>
      'Portfolio website for showcasing personal projects and certificates in a clean, fast, and organized way.';

  @override
  String get personal_portfolio_problem =>
      'A portfolio website should showcase personal projects and certificates in a clean, fast, and organized way.';

  @override
  String get personal_portfolio_built =>
      'The website is built with Flutter and Dart, and uses the Material UI library for the UI.';

  @override
  String get personal_portfolio_decisions =>
      'Flutter and Dart for the website.';

  @override
  String get personal_portfolio_outcome =>
      'The website is published, receiving regular updates and maintenance. Its source code is available on GitHub.';

  @override
  String get pass_the_bomb_idea_title => 'Pass the Bomb Idea';

  @override
  String get pass_the_bomb_idea_summary =>
      'Roblox experience inspired by the existing Pass the Bomb experience.';

  @override
  String get pass_the_bomb_idea_problem =>
      'The round needs one bomb that players pass by touch, when a player dies they are eliminated, and a shrinking map when few players remain.';

  @override
  String get pass_the_bomb_idea_built =>
      'One player carries a bomb that can be passed by touch. Players who die are eliminated, and the last one standing wins. When few players remain, sudden death shrinks the map.';

  @override
  String get pass_the_bomb_idea_decisions =>
      'The round, bomb, and map logic are split into version-controlled Luau modules with Rojo.';

  @override
  String get pass_the_bomb_idea_outcome =>
      'The experience is published on Roblox, and its Luau source is available on GitHub.';

  @override
  String get tower_of_hell_idea_title => 'Tower of Hell Idea';

  @override
  String get tower_of_hell_idea_summary =>
      'Roblox experience inspired by the existing Tower of Hell experience.';

  @override
  String get tower_of_hell_idea_problem =>
      'The round needs a tower of random sections, a timer, and a return to the lobby when time runs out.';

  @override
  String get tower_of_hell_idea_built =>
      'The tower is built by stacking random sections, and players must reach the top before the timer hits zero to earn points. When time runs out, everyone returns to the lobby and a new tower is generated.';

  @override
  String get tower_of_hell_idea_decisions =>
      'The tower generation, the timer, and scoring are split into version-controlled Luau modules with Rojo.';

  @override
  String get tower_of_hell_idea_outcome =>
      'The experience is published on Roblox, and its Luau source is available on GitHub.';
}
