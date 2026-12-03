// card_container.dart
// Card container widget for the app.

// Import Flutter packages.
import 'package:material_ui/material_ui.dart';


class CardContainer extends StatelessWidget {

  final Widget child;

  const CardContainer( {
    super.key,
    required this.child
  } );

  @override
  Widget build( BuildContext context ) {
    return Material(
      type: MaterialType.transparency,

      child: InkWell(
        onTap: () => {},

        borderRadius: BorderRadius.circular( 25.0 ),

        child: Container(
          width: double.infinity,
          padding: const EdgeInsets.all( 20.0 ),

          decoration: _cardShape(),

          child: child,
        ),
      ),
    );
  }

  BoxDecoration _cardShape() => BoxDecoration(
    color: Colors.white10,
    borderRadius: BorderRadius.circular( 25.0 ),
    boxShadow: const [
      BoxShadow( color: Colors.black12, blurRadius: 15.0, offset: Offset( 0.0, 5.0 ) )
    ]
  );
}
