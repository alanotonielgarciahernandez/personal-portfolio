// certificates_screen.dart
// Certificates screen for the app.

// Import Flutter material.
import 'package:material_ui/material_ui.dart';

// Import widgets.
import 'package:alan_otoniel_garcia_hernandez_personal_portfolio_frontend/widgets/widgets.dart';

class CertificatesScreen extends StatelessWidget
{
  const CertificatesScreen( { super.key } );

  @override
  Widget build( BuildContext context )
  {
    return Scaffold(
      body: Column(
        spacing: 16.0,
      
        children: [
          Container(
            padding: EdgeInsets.all( 16.0 ),
            alignment: Alignment.topCenter,
      
            child: Text(
              style: TextStyle( fontSize: 24.0, fontWeight: FontWeight.bold ),
      
              'Certified Courses',
            ),
          ),
      
          SizedBox(
            width: MediaQuery.of( context ).size.width * 0.8,
            height: MediaQuery.of( context ).size.height * 0.8,
      
            child: GridContainer(
              elements: [
                'Certificate 1',
                'Certificate 2',
                'Certificate 3',
                'Certificate 4',
              ],
            ),
          ),
        ],
      ),
    );
  }
}