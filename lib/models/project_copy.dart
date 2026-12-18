// project_copy.dart
// Localized title and case study for one project.

// Import localization.
import 'package:personal_portfolio/l10n/app_localizations.dart';


/// Localized title and case study for one project.
class ProjectCopy
{
  // Title of the project.
  final String title;

  // Summary of the project.
  final String summary;

  // Problem of the project.
  final String problem;

  // Built of the project.
  final String built;

  // Decisions of the project.
  final List< String > decisions;

  // Outcome of the project.
  final String outcome;

  const ProjectCopy(
    {
      required this.title,
      required this.summary,
      required this.problem,
      required this.built,
      required this.decisions,
      required this.outcome,
    }
  );

  static const empty = ProjectCopy(
    title: '',
    summary: '',
    problem: '',
    built: '',
    decisions: [],
    outcome: '',
  );

  /// Reads the arb strings for [id]. Keys use the id with hyphens replaced by underscores.
  static ProjectCopy of( AppLocalizations? l10n, String id )
  {
    if ( l10n == null ) return empty;

    switch ( id )
    {
      case 'personal-projects':
        return _from(
          l10n.project_personal_projects_title,
          l10n.project_personal_projects_summary,
          l10n.project_personal_projects_problem,
          l10n.project_personal_projects_built,
          l10n.project_personal_projects_decisions,
          l10n.project_personal_projects_outcome,
        );

      case 'personal-portfolio':
        return _from(
          l10n.project_personal_portfolio_title,
          l10n.project_personal_portfolio_summary,
          l10n.project_personal_portfolio_problem,
          l10n.project_personal_portfolio_built,
          l10n.project_personal_portfolio_decisions,
          l10n.project_personal_portfolio_outcome,
        );

      case 'pass-the-bomb-idea':
        return _from(
          l10n.project_pass_the_bomb_idea_title,
          l10n.project_pass_the_bomb_idea_summary,
          l10n.project_pass_the_bomb_idea_problem,
          l10n.project_pass_the_bomb_idea_built,
          l10n.project_pass_the_bomb_idea_decisions,
          l10n.project_pass_the_bomb_idea_outcome,
        );

      case 'tower-of-hell-idea':
        return _from(
          l10n.project_tower_of_hell_idea_title,
          l10n.project_tower_of_hell_idea_summary,
          l10n.project_tower_of_hell_idea_problem,
          l10n.project_tower_of_hell_idea_built,
          l10n.project_tower_of_hell_idea_decisions,
          l10n.project_tower_of_hell_idea_outcome,
        );

      default:
        return empty;
    }
  }

  static ProjectCopy _from(
    String title,
    String summary,
    String problem,
    String built,
    String decisions,
    String outcome,
  )
  {
    return ProjectCopy(
      title: title,
      summary: summary,
      problem: problem,
      built: built,
      outcome: outcome,

      decisions: decisions
        .split( '\n' )
        .map( ( line ) => line.trim() )
        .where( ( line ) => line.isNotEmpty )
        .toList(),
    );
  }
}
