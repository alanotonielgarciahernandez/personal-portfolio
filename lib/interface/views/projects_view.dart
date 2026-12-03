// projects_view.dart
// Projects view for the app.

// Import Flutter material.
import 'package:material_ui/material_ui.dart';

// Import custom widgets.
import 'package:personal_portfolio/widgets/widgets.dart';


class ProjectsView extends StatelessWidget
{
  const ProjectsView( { super.key } );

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
      
            child: CarouselContainer()
          ),
        ],
      ),
    );
  }
}
