// project_detail_card.dart
// Selected project, with its case study beside the screenshots.

// Import Flutter packages.
import 'package:flutter_svg/flutter_svg.dart';
import 'package:material_ui/material_ui.dart';

// Import theme.
import 'package:personal_portfolio/theme/app_theme.dart';

// Import localization.
import 'package:personal_portfolio/l10n/app_localizations.dart';

// Import models.
import 'package:personal_portfolio/models/certificate_copy.dart';
import 'package:personal_portfolio/models/certificate_model.dart';
import 'package:personal_portfolio/models/project_copy.dart';
import 'package:personal_portfolio/models/project_model.dart';

// Import helpers.
import 'package:personal_portfolio/helpers/html_extensions.dart';
import 'package:personal_portfolio/helpers/technology_icons.dart';

// Import widgets.
import 'package:personal_portfolio/widgets/widgets.dart';


class ProjectDetailCard extends StatelessWidget
{
  const ProjectDetailCard(
    {
      super.key,
      required this.project,
      required this.certificates,
      required this.onOpenCertificates,
    }
  );

  final Project project;
  final List< Certificate > certificates;
  final VoidCallback onOpenCertificates;

  @override
  Widget build( BuildContext context )
  {
    final width = MediaQuery.sizeOf( context ).width;
    final wide = width >= 900.0;

    return DecoratedBox(
      decoration: BoxDecoration(
        color: AppTheme.ink( context, 0.04 ),
        borderRadius: BorderRadius.circular( 20.0 ),
        border: Border.all( color: AppTheme.ink( context, 0.08 ) ),
      ),

      child: Padding(
        padding: EdgeInsets.all( width < 700.0 ? 16.0 : 24.0 ),

        child: wide ? _wide( context ) : _narrow( context ),
      ),
    );
  }

  Widget _wide( BuildContext context )
  {
    return Row(
      crossAxisAlignment: CrossAxisAlignment.stretch,
      spacing: 28.0,

      children:
      [
        Expanded(
          flex: 5,
          child: ImageCarousel( images: project.imagePaths ),
        ),

        Expanded(
          flex: 4,
          child: SingleChildScrollView( child: _copy( context, wide: true ) ),
        ),
      ],
    );
  }

  Widget _narrow( BuildContext context )
  {
    return SingleChildScrollView(
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.stretch,
        spacing: 20.0,

        children:
        [
          SizedBox(
            height: 220.0,
            child: ImageCarousel( images: project.imagePaths ),
          ),

          _copy( context, wide: false ),
        ],
      ),
    );
  }

  Widget _copy( BuildContext context, { required bool wide } )
  {
    final copy = ProjectCopy.of( AppLocalizations.of( context ), project.id );

    final facts = [
      project.role,
      project.status,
      if ( project.year != null && project.year!.isNotEmpty ) project.year!,
    ];

    final related = certificates.where( ( certificate ) => project.certificateIds.contains( certificate.id ) );

    return Column(
      crossAxisAlignment: CrossAxisAlignment.start,

      children:
      [
        _heading( context, copy.title, facts, wide: wide ),

        const SizedBox( height: 16.0 ),

        Text(
          copy.summary,

          style: Theme.of( context ).textTheme.bodyMedium?.copyWith(
            color: AppTheme.ink( context, 0.86 ),
          ),
        ),

        _section( context, AppLocalizations.of( context )?.projects_problem ?? 'Problem', copy.problem ),
        _section( context, AppLocalizations.of( context )?.projects_built ?? '', copy.built ),
        _decisions( context, copy.decisions ),
        _section( context, AppLocalizations.of( context )?.projects_outcome ?? '', copy.outcome ),

        if ( project.technologies.isNotEmpty ) ...
        [
          const SizedBox( height: 18.0 ),
          _TechnologyBadges( technologies: project.technologies ),
        ],

        if ( project.links.isNotEmpty ) ...
        [
          const SizedBox( height: 20.0 ),
          Wrap(
            spacing: 12.0,
            runSpacing: 12.0,

            children:
            [
              for ( final link in project.links )
                OutlinedButton.icon(
                  onPressed: () => openInNewTab( link.url ),

                  style: OutlinedButton.styleFrom(
                    textStyle: Theme.of( context ).textTheme.labelMedium,
                  ),

                  icon: const Icon( Icons.open_in_new_rounded, size: 18.0 ),
                  label: Text( link.message ),
                ),
            ],
          ),
        ],

        if ( related.isNotEmpty ) ...
        [
          const SizedBox( height: 12.0 ),

          SizedBox(
            width: double.infinity,

            child: TextButton(
              style: TextButton.styleFrom( alignment: Alignment.centerLeft ),
              onPressed: onOpenCertificates,

              child: Text(
                related.length == 1 ? '${ AppLocalizations.of( context )?.projects_related_course ?? 'Related course' }: ${ CertificateCopy.of( AppLocalizations.of( context ), related.first.id ).title }' : AppLocalizations.of( context )?.projects_related_courses ?? 'Related courses',
              ),
            ),
          ),
        ],
      ],
    );
  }

  Widget _heading( BuildContext context, String title, List< String > facts, { required bool wide } )
  {
    final logoPath = project.logoPath;

    final heading = Column(
      crossAxisAlignment: CrossAxisAlignment.start,

      children:
      [
        Text(
          title,

          style: Theme.of( context ).textTheme.headlineSmall?.copyWith(
            color: AppTheme.ink( context ),
          ),
        ),

        const SizedBox( height: 10.0 ),

        Text(
          facts.join( '  ·  ' ),

          style: Theme.of( context ).textTheme.labelMedium?.copyWith(
            color: AppTheme.ink( context, 0.55 ),
          ),
        ),
      ],
    );

    if ( logoPath == null || logoPath.isEmpty ) return heading;

    final logo = Image(
      image: AssetImage( logoPath ),
      width: wide ? 220.0 : 180.0,
    );

    if ( !wide )
    {
      return Column(
        crossAxisAlignment: CrossAxisAlignment.start,

        children:
        [
          logo,
          const SizedBox( height: 16.0 ),
          heading,
        ],
      );
    }

    return Row(
      crossAxisAlignment: CrossAxisAlignment.start,

      children:
      [
        Expanded( child: heading ),
        const SizedBox( width: 16.0 ),
        logo,
      ],
    );
  }

  Widget _section( BuildContext context, String heading, String body )
  {
    final text = body.trim();

    if ( text.isEmpty || text == '...' ) return const SizedBox.shrink();

    return Padding(
      padding: const EdgeInsets.only( top: 16.0 ),

      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,

        children:
        [
          Text(
            heading,

            style: Theme.of( context ).textTheme.labelMedium?.copyWith(
              fontWeight: FontWeight.w700,
              letterSpacing: 0.4,
              color: AppTheme.ink( context, 0.5 ),
            ),
          ),

          const SizedBox( height: 6.0 ),

          Text(
            text,

            style: Theme.of( context ).textTheme.bodyMedium?.copyWith(
              color: AppTheme.ink( context, 0.78 ),
            ),
          ),
        ],
      ),
    );
  }

  Widget _decisions( BuildContext context, List< String > decisions )
  {
    final items = decisions.map( ( decision ) => decision.trim() ).where( ( decision ) => decision.isNotEmpty && decision != '...' );

    if ( items.isEmpty ) return const SizedBox.shrink();

    return Padding(
      padding: const EdgeInsets.only( top: 16.0 ),

      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,

        children:
        [
          Text(
            AppLocalizations.of( context )?.projects_decisions ?? 'Decisions',

            style: Theme.of( context ).textTheme.labelMedium?.copyWith(
              fontWeight: FontWeight.w700,
              letterSpacing: 0.4,
              color: AppTheme.ink( context, 0.5 ),
            ),
          ),

          const SizedBox( height: 6.0 ),

          for ( final decision in items )
            Padding(
              padding: const EdgeInsets.only( bottom: 6.0 ),

              child: Text(
                decision,

                style: Theme.of( context ).textTheme.bodyMedium?.copyWith(
                  color: AppTheme.ink( context, 0.78 ),
                ),
              ),
            ),
        ],
      ),
    );
  }
}

class _TechnologyBadges extends StatelessWidget
{
  const _TechnologyBadges( { required this.technologies } );

  final List< String > technologies;

  @override
  Widget build( BuildContext context )
  {
    return Wrap(
      spacing: 8.0,
      runSpacing: 8.0,

      children:
      [
        for ( final technology in technologies )
          _TechnologyBadge( technology: technology ),
      ],
    );
  }
}

class _TechnologyBadge extends StatelessWidget
{
  const _TechnologyBadge( { required this.technology } );

  final String technology;

  @override
  Widget build( BuildContext context )
  {
    final slug = technologySlug( technology );

    return Container(
      padding: const EdgeInsets.symmetric( horizontal: 10.0, vertical: 6.0 ),

      decoration: BoxDecoration(
        color: AppTheme.ink( context, 0.06 ),
        borderRadius: BorderRadius.circular( 999.0 ),
        border: Border.all( color: AppTheme.ink( context, 0.16 ) ),
      ),

      child: Row(
        mainAxisSize: MainAxisSize.min,
        spacing: 6.0,

        children:
        [
          if ( slug != null )
            SvgPicture.network(
              'https://cdn.simpleicons.org/$slug',
              width: 14.0,
              height: 14.0,
              placeholderBuilder: ( context ) => const SizedBox( width: 14.0, height: 14.0 ),
              errorBuilder: ( context, error, stackTrace ) => const SizedBox( width: 14.0, height: 14.0 ),
            ),

          Text(
            technology,

            style: Theme.of( context ).textTheme.labelSmall?.copyWith(
              color: AppTheme.ink( context, 0.86 ),
            ),
          ),
        ],
      ),
    );
  }
}
