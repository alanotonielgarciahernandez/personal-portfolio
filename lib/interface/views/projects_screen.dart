// projects_screen.dart
// Projects screen for the app.

// Import Flutter material.
import 'package:alan_otoniel_garcia_hernandez_personal_portfolio_frontend/widgets/grid_container.dart';
import 'package:material_ui/material_ui.dart';

class ProjectsScreen extends StatelessWidget
{
  const ProjectsScreen( { super.key } );

  @override
  Widget build( BuildContext context )
  {
    return Scaffold(
      body: Column(
        children: [
          Container(
            padding: EdgeInsets.all( 50.0 ),
            alignment: Alignment.topCenter,
      
            child: Text(
              style: TextStyle( fontSize: 24.0, fontWeight: FontWeight.bold ),
      
              'Featured Projects',
            ),
          ),
      
          SizedBox(
            width: MediaQuery.of( context ).size.width * 0.8,
            height: MediaQuery.of( context ).size.height * 0.8,
      
            child: GridContainer(
              elements: [
                'Project 1',
                'Project 2',
                'Project 3',
                'Project 4',
              ],
            ),
          ),
        ],
      ),
    );
  }
}
