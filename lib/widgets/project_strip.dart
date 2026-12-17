// project_strip.dart
// Horizontal selector for the projects on the landing page.

// Import Flutter packages.
import 'package:material_ui/material_ui.dart';

// Import localization.
import 'package:personal_portfolio/l10n/app_localizations.dart';

// Import models.
import 'package:personal_portfolio/models/project_copy.dart';
import 'package:personal_portfolio/models/project_model.dart';

// Import theme.
import 'package:personal_portfolio/theme/app_theme.dart';


class ProjectStrip extends StatelessWidget
{
  const ProjectStrip(
    {
      super.key,
      required this.projects,
      required this.selectedId,
      required this.onSelected,
    }
  );

  final List< Project > projects;
  final String selectedId;
  final ValueChanged< Project > onSelected;

  @override
  Widget build( BuildContext context )
  {
    return SizedBox(
      height: 92.0,

      child: ListView.separated(
        scrollDirection: Axis.horizontal,
        padding: const EdgeInsets.symmetric( horizontal: 8.0 ),
        itemCount: projects.length,
        separatorBuilder: ( context, index ) => const SizedBox( width: 12.0 ),

        itemBuilder: ( context, index )
        {
          final project = projects[ index ];

          return _StripCard(
            project: project,
            selected: project.id == selectedId,
            onPressed: () => onSelected( project ),
          );
        },
      ),
    );
  }
}

class _StripCard extends StatelessWidget
{
  const _StripCard(
    {
      required this.project,
      required this.selected,
      required this.onPressed,
    }
  );

  final Project project;
  final bool selected;
  final VoidCallback onPressed;

  @override
  Widget build( BuildContext context )
  {
    final image = project.imagePaths.isEmpty ? '' : project.imagePaths.first;

    return Material(
      color: AppTheme.ink( context, selected ? 0.08 : 0.04 ),
      shape: RoundedRectangleBorder(
        borderRadius: BorderRadius.circular( 12.0 ),
        side: BorderSide(
          color: AppTheme.ink( context, selected ? 0.7 : 0.12 ),
        ),
      ),

      child: InkWell(
        onTap: onPressed,
        borderRadius: BorderRadius.circular( 12.0 ),

        child: Padding(
          padding: const EdgeInsets.symmetric( horizontal: 10.0, vertical: 8.0 ),

          child: Row(
            mainAxisSize: MainAxisSize.min,
            spacing: 10.0,

            children:
            [
              ClipRRect(
                borderRadius: BorderRadius.circular( 8.0 ),

                child: SizedBox(
                  width: 72.0,
                  height: 48.0,

                  child: image.isEmpty
                    ? const ColoredBox( color: Colors.black26 )
                    : Image.asset( image, fit: BoxFit.cover ),
                ),
              ),

              ConstrainedBox(
                constraints: const BoxConstraints( maxWidth: 180.0 ),

                child: Text(
                  ProjectCopy.of( AppLocalizations.of( context ), project.id ).title,
                  maxLines: 2,
                  overflow: TextOverflow.ellipsis,

                  style: Theme.of( context ).textTheme.bodySmall?.copyWith(
                    fontWeight: selected ? FontWeight.w700 : FontWeight.w500,
                    color: AppTheme.ink( context ),
                  ),
                ),
              ),
            ],
          ),
        ),
      ),
    );
  }
}
