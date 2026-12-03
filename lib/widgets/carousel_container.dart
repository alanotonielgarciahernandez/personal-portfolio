// carousel_container.dart
// Carousel container widget used in projects and certificates views.

// Import Flutter material.
import 'package:flutter/widgets.dart';

// Import custom widgets.
import 'package:personal_portfolio/widgets/widgets.dart';


class CarouselContainer extends StatelessWidget
{
  const CarouselContainer( { super.key } );

  @override
  Widget build( BuildContext context )
  {
    return PageView(
      //controller: pageProvider.scrollController,
      scrollDirection: Axis.vertical,
      

      children:
      [
        ProjectContainer(),
        ProjectContainer(),
        ProjectContainer(),
      ],
    );
  }
}
