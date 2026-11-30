// grid_container.dart
// Grid container widget used in projects and certificates screen.

// Import Flutter material.
import 'package:material_ui/material_ui.dart';

// Import widgets.
import 'package:alan_otoniel_garcia_hernandez_personal_portfolio_frontend/widgets/widgets.dart';

class GridContainer extends StatelessWidget
{
  final List< String > elements;

  const GridContainer(
    {
      super.key,
      required this.elements,
    }
  );

  @override
  Widget build( BuildContext context )
  {
    return GridView.builder(
      gridDelegate: SliverGridDelegateWithFixedCrossAxisCount(
        crossAxisCount: 4,
        childAspectRatio: 1.4,
        crossAxisSpacing: 16.0,
        mainAxisSpacing: 16.0,
      ),

      itemCount: elements.length,

      itemBuilder: ( context, index ) {
        return CardContainer(
          child: Center(
            child: Text(
              elements[ index ],
              style: TextStyle( fontSize: 18.0, fontWeight: FontWeight.bold ),
            ),
          ),
        );
      },
    );
  }
}
