// carousel_container.dart
// Carousel container widget used in projects and certificates views.

// Import Flutter material.
import 'package:material_ui/material_ui.dart';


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
  final _controller = PageController();
  var _index = 0;

  @override
  bool get wantKeepAlive => true;

  @override
  void dispose()
  {
    _controller.dispose();
    super.dispose();
  }

  String _titleAt( int index )
  {
    return widget.items[ index ][ 'title' ]?.toString() ?? '';
  }

  void _goTo( int index )
  {
    if ( !_controller.hasClients ) return;

    _controller.animateToPage(
      index,
      duration: const Duration( milliseconds: 350 ),
      curve: Curves.easeInOut,
    );
  }

  @override
  Widget build( BuildContext context )
  {
    super.build( context );

    final count = widget.items.length;
    final hasNeighbors = count > 1;

    return Column(
      children:
      [
        Expanded(
          child: PageView(
            controller: _controller,
            scrollDirection: Axis.vertical,

            onPageChanged: ( index ) => setState( () => _index = index ),

            children:
            [
              for ( final item in widget.items ) widget.itemBuilder( item ),
            ],
          ),
        ),

        if ( hasNeighbors )
          _CardPager(
            index: _index,
            count: count,
            previousTitle: _index > 0 ? _titleAt( _index - 1 ) : null,
            nextTitle: _index < count - 1 ? _titleAt( _index + 1 ) : null,
            onPrevious: () => _goTo( _index - 1 ),
            onNext: () => _goTo( _index + 1 ),
          ),
      ],
    );
  }
}

class _CardPager extends StatelessWidget
{
  const _CardPager(
    {
      required this.index,
      required this.count,
      required this.previousTitle,
      required this.nextTitle,
      required this.onPrevious,
      required this.onNext,
    }
  );

  final int index;
  final int count;
  final String? previousTitle;
  final String? nextTitle;
  final VoidCallback onPrevious;
  final VoidCallback onNext;

  @override
  Widget build( BuildContext context )
  {
    return Padding(
      padding: const EdgeInsets.only( top: 4.0 ),

      child: Row(
        children:
        [
          Expanded(
            child: _NeighborButton(
              title: previousTitle,
              icon: Icons.keyboard_arrow_up_rounded,
              iconFirst: true,
              alignment: MainAxisAlignment.start,
              onPressed: previousTitle == null ? null : onPrevious,
            ),
          ),

          Padding(
            padding: const EdgeInsets.symmetric( horizontal: 12.0 ),

            child: Text(
              '${ index + 1 } / $count',
              style: TextStyle(
                fontSize: 13.0,
                fontWeight: FontWeight.w600,
                color: Colors.white.withValues( alpha: 0.45 ),
              ),
            ),
          ),

          Expanded(
            child: _NeighborButton(
              title: nextTitle,
              icon: Icons.keyboard_arrow_down_rounded,
              iconFirst: false,
              alignment: MainAxisAlignment.end,
              onPressed: nextTitle == null ? null : onNext,
            ),
          ),
        ],
      ),
    );
  }
}

class _NeighborButton extends StatelessWidget
{
  const _NeighborButton(
    {
      required this.title,
      required this.icon,
      required this.iconFirst,
      required this.alignment,
      required this.onPressed,
    }
  );

  final String? title;
  final IconData icon;
  final bool iconFirst;
  final MainAxisAlignment alignment;
  final VoidCallback? onPressed;

  @override
  Widget build( BuildContext context )
  {
    final label = title ?? '';
    final iconWidget = Icon( icon, size: 22.0 );

    return TextButton(
      onPressed: onPressed,

      style: TextButton.styleFrom(
        foregroundColor: Colors.white.withValues( alpha: 0.86 ),
        disabledForegroundColor: Colors.white.withValues( alpha: 0.28 ),
        padding: const EdgeInsets.symmetric( horizontal: 8.0, vertical: 10.0 ),
        textStyle: const TextStyle( fontSize: 14.0, fontWeight: FontWeight.w500 ),
      ),

      child: Row(
        mainAxisAlignment: alignment,

        children:
        [
          if ( iconFirst ) iconWidget,

          if ( label.isNotEmpty )
            Flexible(
              child: Padding(
                padding: EdgeInsets.only(
                  left: iconFirst ? 2.0 : 0.0,
                  right: iconFirst ? 0.0 : 2.0,
                ),

                child: Text(
                  label,
                  maxLines: 1,
                  overflow: TextOverflow.ellipsis,
                ),
              ),
            ),

          if ( !iconFirst ) iconWidget,
        ],
      ),
    );
  }
}
