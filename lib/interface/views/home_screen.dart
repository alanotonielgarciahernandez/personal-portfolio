// home_screen.dart
// Home screen for the app.

// Import Flutter packages.
import 'package:material_ui/material_ui.dart';


class HomeScreen extends StatelessWidget
{
  const HomeScreen( { super.key } );

  @override
  Widget build( BuildContext context )
  {
    return Stack(
      children: [
        // Background image.
        Container(
          decoration: const BoxDecoration(
            image: DecorationImage(
              image: AssetImage( 'assets/background.jpg' ),
              fit: BoxFit.cover,
            ),
          ),
        ),
        
        // Application Logo.
        Center(
          child: Image.asset(
            'assets/logo.png',
            width: 500.0,
          ),
        ),

        // Scroll down icon.
        Align(
          alignment: Alignment.bottomCenter,

          child: Padding(
            padding: const EdgeInsets.only( bottom: 32.0 ),

            child: Icon(
              size: 48.0,

              Icons.keyboard_double_arrow_down_rounded,
            ),
          ),
        )
      ],
    );
  }
}