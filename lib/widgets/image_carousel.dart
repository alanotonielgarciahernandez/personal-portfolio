// image_carousel.dart
// Auto-advancing image carousel for project cards.

// Import Dart packages.
import 'dart:async';

// Import Flutter material.
import 'package:material_ui/material_ui.dart';


class ImageCarousel extends StatefulWidget
{
  const ImageCarousel(
    {
      super.key,
      required this.images,
    }
  );

  final List< String > images;

  @override
  State< ImageCarousel > createState() => _ImageCarouselState();
}

class _ImageCarouselState extends State< ImageCarousel >
{
  static const _interval = Duration( seconds: 4 );
  static const _slide = Duration( milliseconds: 450 );

  final _controller = PageController();
  Timer? _timer;
  var _index = 0;
  var _holding = false;

  bool get _canSlide => widget.images.length > 1;

  @override
  void initState()
  {
    super.initState();
    _schedule();
  }

  @override
  void didUpdateWidget( ImageCarousel oldWidget )
  {
    super.didUpdateWidget( oldWidget );

    if ( _sameImages( oldWidget.images, widget.images ) ) return;

    _index = 0;
    _holding = false;

    if ( _controller.hasClients )
    {
      _controller.jumpToPage( 0 );
    }

    _schedule();
  }

  @override
  void dispose()
  {
    _timer?.cancel();
    _controller.dispose();
    super.dispose();
  }

  bool _sameImages( List< String > previous, List< String > next )
  {
    if ( previous.length != next.length ) return false;

    for ( var index = 0; index < previous.length; index++ )
    {
      if ( previous[ index ] != next[ index ] ) return false;
    }

    return true;
  }

  void _schedule()
  {
    _timer?.cancel();

    if ( !_canSlide ) return;

    _timer = Timer( _interval, _advance );
  }

  void _advance()
  {
    if ( !mounted ) return;

    if ( _holding || !_controller.hasClients )
    {
      _schedule();
      return;
    }

    _goTo( ( _index + 1 ) % widget.images.length );
  }

  void _goTo( int index )
  {
    if ( !_controller.hasClients || widget.images.isEmpty ) return;

    final page = index % widget.images.length;

    _controller.animateToPage(
      page,
      duration: _slide,
      curve: Curves.easeInOut,
    );

    _schedule();
  }

  bool _onScroll( ScrollNotification notification )
  {
    if ( notification.depth != 0 ) return false;

    if ( notification is ScrollStartNotification && notification.dragDetails != null )
    {
      _holding = true;
      _timer?.cancel();
    }
    else if ( notification is ScrollEndNotification && _holding )
    {
      _holding = false;
      _schedule();
    }

    return false;
  }

  @override
  Widget build( BuildContext context )
  {
    final images = widget.images;

    return ClipRRect(
      borderRadius: BorderRadius.circular( 14.0 ),

      child: ColoredBox(
        color: Colors.black.withValues( alpha: 0.28 ),

        child: Stack(
          fit: StackFit.expand,

          children:
          [
            NotificationListener< ScrollNotification >(
              onNotification: _onScroll,

              child: PageView(
                controller: _controller,

                onPageChanged: ( index ) => setState( () => _index = index ),

                children:
                [
                  for ( final image in images )
                    Image.asset(
                      image,
                      fit: BoxFit.contain,
                      width: double.infinity,
                      height: double.infinity,
                      errorBuilder: ( context, error, stackTrace ) => const SizedBox.expand(),
                    ),
                ],
              ),
            ),

            if ( _canSlide ) ...
            [
              Positioned(
                left: 8.0,
                top: 0.0,
                bottom: 0.0,

                child: Center(
                  child: _CarouselArrow(
                    tooltip: 'Previous image',
                    icon: Icons.chevron_left_rounded,
                    onPressed: () => _goTo( ( _index - 1 ) % images.length ),
                  ),
                ),
              ),

              Positioned(
                right: 8.0,
                top: 0.0,
                bottom: 0.0,

                child: Center(
                  child: _CarouselArrow(
                    tooltip: 'Next image',
                    icon: Icons.chevron_right_rounded,
                    onPressed: () => _goTo( ( _index + 1 ) % images.length ),
                  ),
                ),
              ),

              Positioned(
                left: 0.0,
                right: 0.0,
                bottom: 12.0,

                child: Row(
                  mainAxisAlignment: MainAxisAlignment.center,

                  children:
                  [
                    for ( var index = 0; index < images.length; index++ )
                      _CarouselDot(
                        selected: index == _index,
                        onPressed: () => _goTo( index ),
                      ),
                  ],
                ),
              ),
            ],
          ],
        ),
      ),
    );
  }
}

class _CarouselArrow extends StatelessWidget
{
  const _CarouselArrow(
    {
      required this.tooltip,
      required this.icon,
      required this.onPressed,
    }
  );

  final String tooltip;
  final IconData icon;
  final VoidCallback onPressed;

  @override
  Widget build( BuildContext context )
  {
    return IconButton(
      tooltip: tooltip,
      onPressed: onPressed,
      icon: Icon( icon ),

      style: IconButton.styleFrom(
        foregroundColor: Theme.of( context ).colorScheme.onSurface,
        backgroundColor: Theme.of( context ).colorScheme.scrim.withValues( alpha: 0.45 ),
        minimumSize: const Size( 36.0, 36.0 ),
        padding: EdgeInsets.zero,
      ),
    );
  }
}

class _CarouselDot extends StatelessWidget
{
  const _CarouselDot(
    {
      required this.selected,
      required this.onPressed,
    }
  );

  final bool selected;
  final VoidCallback onPressed;

  @override
  Widget build( BuildContext context )
  {
    return Padding(
      padding: const EdgeInsets.symmetric( horizontal: 3.0 ),

      child: InkWell(
        onTap: onPressed,
        borderRadius: BorderRadius.circular( 99.0 ),

        child: AnimatedContainer(
          duration: const Duration( milliseconds: 180 ),
          curve: Curves.easeOut,
          width: selected ? 16.0 : 7.0,
          height: 7.0,

          decoration: BoxDecoration(
            color: Theme.of( context ).colorScheme.onSurface.withValues( alpha: selected ? 0.95 : 0.45 ),
            borderRadius: BorderRadius.circular( 99.0 ),
          ),
        ),
      ),
    );
  }
}
