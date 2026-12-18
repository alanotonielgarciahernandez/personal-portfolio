// projects_view.dart
// Projects screen: one selected project and a strip of the rest.

// Import Dart packages.
import 'dart:convert';

// Import Flutter packages.
import 'package:flutter/services.dart';
import 'package:material_ui/material_ui.dart';
import 'package:flutter_svg/flutter_svg.dart';

// Import Provider.
import 'package:provider/provider.dart';
import 'package:personal_portfolio/providers/landing_page_provider.dart';

// Import localization.
import 'package:personal_portfolio/l10n/app_localizations.dart';

// Import models.
import 'package:personal_portfolio/models/certificate_model.dart';
import 'package:personal_portfolio/models/project_model.dart';

// Import widgets.
import 'package:personal_portfolio/widgets/widgets.dart';


class ProjectsView extends StatefulWidget
{
  const ProjectsView( { super.key } );

  @override
  State< ProjectsView > createState() => _ProjectsViewState();
}

class _ProjectsViewState extends State< ProjectsView >
{
  late final Future< _PortfolioContent > _content = _load();

  Future< _PortfolioContent > _load() async
  {
    final projectsSource = await rootBundle.loadString( 'assets/projects/projects.json' );
    final certificatesSource = await rootBundle.loadString( 'assets/certificates/certificates.json' );

    final projects = ( jsonDecode( projectsSource ) as List< dynamic > )
      .cast< Map< String, dynamic > >()
      .map( Project.fromJson )
      .toList();

    final certificates = ( jsonDecode( certificatesSource ) as List< dynamic > )
      .cast< Map< String, dynamic > >()
      .map( Certificate.fromJson )
      .toList();

    return _PortfolioContent( projects: projects, certificates: certificates );
  }

  @override
  Widget build( BuildContext context )
  {
    return FutureBuilder< _PortfolioContent >(
      future: _content,

      builder: ( context, snapshot )
      {
        if ( snapshot.connectionState != ConnectionState.done )
        {
          return const Center( child: CircularProgressIndicator() );
        }

        if ( snapshot.hasError || snapshot.data == null )
        {
          return const Center( child: Text( 'Could not load projects' ) );
        }

        return _ProjectsBody( content: snapshot.data! );
      },
    );
  }
}

class _PortfolioContent
{
  const _PortfolioContent(
    {
      required this.projects,
      required this.certificates,
    }
  );

  final List< Project > projects;
  final List< Certificate > certificates;
}

class _ProjectsBody extends StatelessWidget
{
  const _ProjectsBody( { required this.content } );

  final _PortfolioContent content;

  @override
  Widget build( BuildContext context )
  {
    final page = context.watch< LandingPageProvider >();
    final projects = content.projects;

    if ( projects.isEmpty )
    {
      return const Center( child: Text( 'No projects yet' ) );
    }

    final wanted = ( page.selectedProjectId == null || page.selectedProjectId!.isEmpty )
      ? 'personal-projects'
      : page.selectedProjectId;

    var selected = projects.first;

    for ( final project in projects )
    {
      if ( project.id == wanted )
      {
        selected = project;
        break;
      }
    }

    final width = MediaQuery.sizeOf( context ).width;
    final narrow = width < 700.0;

    final headerStyle = OutlinedButton.styleFrom(
      visualDensity: narrow ? VisualDensity.compact : VisualDensity.standard,
      padding: narrow ? const EdgeInsets.symmetric( horizontal: 12.0, vertical: 12.0 ) : null,
    );

    return Stack(
      children:
      [
        SafeArea(
          child: Padding(
          padding: EdgeInsets.fromLTRB( narrow ? 16.0 : 24.0, 12.0, narrow ? 16.0 : 24.0, 16.0 ),

          child: Column(
            children:
            [
              Row(
                children:
                [
                  OutlinedButton.icon(
                    onPressed: () => page.goTo( 0 ),
                    style: headerStyle,
                    icon: const Icon( Icons.arrow_back ),
                    label: Text( narrow ? AppLocalizations.of( context )?.projects_home_button_text ?? 'Home' : AppLocalizations.of( context )?.projects_return_to_home_text ?? 'Return to Home' ),
                  ),

                  const Spacer(),

                  OutlinedButton.icon(
                    onPressed: page.openCertificates,
                    style: headerStyle,
                    icon: SvgPicture.asset( 'assets/icons/certificate.svg', width: 20.0, height: 20.0 ),
                    label: Text( AppLocalizations.of( context )?.projects_certificates_button_text ?? 'Certificates' ),
                  ),
                ],
              ),

              const SizedBox( height: 12.0 ),

              Expanded(
                child: ProjectDetailCard(
                  project: selected,
                  certificates: content.certificates,
                  onOpenCertificates: page.openCertificates,
                ),
              ),

              const SizedBox( height: 12.0 ),

              ProjectStrip(
                projects: projects,
                selectedId: selected.id,
                onSelected: ( project ) => page.selectProject( project.id ),
              ),
            ],
          ),
        ),
        ),

        if ( page.certificatesOpen ) ...
        [
          Positioned.fill(
            child: GestureDetector(
              onTap: page.closeCertificates,
              child: ColoredBox( color: Theme.of( context ).colorScheme.scrim.withValues( alpha: 0.72 ) ),
            ),
          ),

          Positioned.fill(
            child: CertificateOverlay(
              certificates: content.certificates,
              onClose: page.closeCertificates,
            ),
          ),
        ],
      ],
    );
  }
}
