// project_container.dart
// Project container widget for the app.

// Import Flutter packages.
import 'package:material_ui/material_ui.dart';

class ProjectContainer extends StatelessWidget
{
  const ProjectContainer( { super.key } );

  @override
  Widget build( BuildContext context )
  {
    return Card(
      margin: const EdgeInsets.all( 16.0 ),

      child: Padding(
        padding: const EdgeInsets.all( 32.0 ),
        child: Row(
          spacing: 16.0,
          crossAxisAlignment: CrossAxisAlignment.start,
        
          children:
          [
            Expanded(
              child: Placeholder()
            ),
        
            Expanded(
              child: Column(
                crossAxisAlignment: CrossAxisAlignment.start,
                spacing: 16.0,

                children:
                [
                  const Text(
                    style: TextStyle( fontSize: 24.0, fontWeight: FontWeight.bold ),

                    'Project Title'
                  ),

                  const Text(
                    style: TextStyle( fontSize: 16.0 ),

                    'Officia exercitation culpa veniam aliqua esse sint id Lorem quis adipisicing. Consequat proident minim minim ut dolore aliqua est fugiat ullamco id aute adipisicing labore. Fugiat id occaecat laborum commodo et ad elit minim. Voluptate anim aliqua magna commodo sunt consectetur qui anim est id culpa consectetur labore enim. Qui fugiat consequat elit sint est esse tempor excepteur do adipisicing est consectetur. Velit in culpa deserunt voluptate dolor ea voluptate. Irure aliqua non tempor veniam id magna laborum.'
                  ),

                  Spacer(),

                  TextButton(
                    onPressed: () {},
                    style: TextButton.styleFrom(
                      backgroundColor: Colors.indigo,
                      foregroundColor: Colors.white,
                      padding: const EdgeInsets.all( 16.0 ),
                      shape: RoundedRectangleBorder(
                        borderRadius: BorderRadius.circular( 8.0 ),
                      ),
                      textStyle: const TextStyle( fontSize: 16.0, fontWeight: FontWeight.bold ),
                    ),
                    
                    child: const Row(
                      mainAxisSize: MainAxisSize.min,
                      spacing: 8.0,
                      
                      children:
                      [
                        Icon( Icons.open_in_new_rounded ),
                        Text( 'View Project' ),
                      ],
                    ),
                  ),
                ],
              ),
            ),
          ],
        ),
      ),
    );
  }
}