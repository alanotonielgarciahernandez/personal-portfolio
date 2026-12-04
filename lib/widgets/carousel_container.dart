// carousel_container.dart
// Carousel container widget used in projects and certificates views.

// Import Flutter material.
import 'package:flutter/widgets.dart';


class CarouselContainer extends StatelessWidget
{
  const CarouselContainer(
    {
      super.key,
      required this.items,
      required this.itemBuilder,
    }
  );

  final List< Map< String, dynamic > > items;
  final Widget Function( Map< String, dynamic > item ) itemBuilder;

  @override
  Widget build( BuildContext context )
  {
    return PageView(
      //controller: pageProvider.scrollController,
      scrollDirection: Axis.vertical,
      

      children:
      [
        for ( final item in items ) itemBuilder( item ),
      ],
    );
  }
}
