// carousel_container.dart
// Carousel container widget used in projects and certificates views.

// Import Flutter material.
import 'package:flutter/widgets.dart';


class CarouselContainer extends StatefulWidget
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
  State< CarouselContainer > createState() => _CarouselContainerState();
}

class _CarouselContainerState extends State< CarouselContainer > with AutomaticKeepAliveClientMixin
{
  @override
  bool get wantKeepAlive => true;

  @override
  Widget build( BuildContext context )
  {
    super.build( context );

    return PageView(
      scrollDirection: Axis.vertical,

      children:
      [
        for ( final item in widget.items ) widget.itemBuilder( item ),
      ],
    );
  }
}
