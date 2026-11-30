// carousel_container.dart
// Carousel container widget used in projects and certificates screen.

// Import Flutter material.
import 'package:material_ui/material_ui.dart';

class CarouselContainer extends StatelessWidget
{
  const CarouselContainer( { super.key } );

  @override
  Widget build( BuildContext context )
  {
    return Scaffold(
      body: CarouselView(
        scrollDirection: Axis.horizontal,
        itemExtent: 200.0,
        children: List<Widget>.generate( 10, ( int index )
          {
            return Center( child: Text( 'Item $index' ) );
          }
        ),
      ),
    );
  }
}
