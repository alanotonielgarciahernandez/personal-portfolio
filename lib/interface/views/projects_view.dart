// projects_view.dart
// Projects view for the app.

// Import Dart packages.
import 'dart:convert';

// Import Flutter packages.
import 'package:flutter/services.dart';
import 'package:material_ui/material_ui.dart';

// Import custom widgets.
import 'package:personal_portfolio/widgets/widgets.dart';


class ProjectsView extends StatefulWidget
{
  const ProjectsView( { super.key } );

  @override
  State< ProjectsView > createState() => _ProjectsViewState();
}

class _ProjectsViewState extends State< ProjectsView >
{
  late final Future< List< Map< String, dynamic > > > _projects = _loadProjects();

  Future< List< Map< String, dynamic > > > _loadProjects() async
  {
    final source = await rootBundle.loadString( 'assets/projects/projects.json' );
    final decoded = jsonDecode( source ) as List< dynamic >;

    return decoded.cast< Map< String, dynamic > >();
  }

  @override
  Widget build( BuildContext context )
  {
    return Column(
      children:
      [
        Container(
          padding: EdgeInsets.all( 16.0 ),
          alignment: Alignment.topCenter,
    
          child: Text(
            style: TextStyle( fontSize: 24.0, fontWeight: FontWeight.bold ),
    
            'Featured Projects',
          ),
        ),
    
        SizedBox(
          width: MediaQuery.of( context ).size.width * 0.8,
          height: MediaQuery.of( context ).size.height * 0.8,
    
          child: FutureBuilder< List< Map< String, dynamic > > >(
            future: _projects,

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

              return CarouselContainer(
                items: snapshot.data!,
                itemBuilder: ( item ) => ProjectCard( item: item ),
              );
            },
          ),
        ),
      ],
    );
  }
}
