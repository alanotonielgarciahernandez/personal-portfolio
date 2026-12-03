// landing_page_provider.dart
// Provider for the landing page.

// Import Flutter packages.
import 'package:material_ui/material_ui.dart';
import 'package:universal_html/html.dart' as html;

// Import helpers.
import 'package:personal_portfolio/helpers/string_extensions.dart';


class LandingPageProvider extends ChangeNotifier
{
  var scrollController = PageController();

  final List< String > _pages =
  [
    'home',
    'projects',
    'certificates',
  ];

  int _currentIndex = 0;

  int get currentIndex => _currentIndex;

  List< String > get pages => List.unmodifiable( _pages );

  void createScrollController( String routeName )
  {
    final index = getPageIndex( routeName );
    _currentIndex = index;

    scrollController = PageController( initialPage: index );

    html.document.title = _pages[ index ].capitalize();

    scrollController.addListener(
      ()
      {
        final pageIndex = ( scrollController.page ?? 0 ).round();

        if ( pageIndex != _currentIndex )
        {
          html.window.history.pushState( null, 'none', '/${ _pages[pageIndex] }' );
          _currentIndex = pageIndex;
          html.document.title = _pages[ pageIndex ].capitalize();
          notifyListeners();
        }
      }
    );
  }

  int getPageIndex( String routeName )
  {
    return !_pages.contains( routeName ) ? 0 : _pages.indexOf( routeName );
  }

  void goTo( int index )
  {
    scrollController.animateToPage(
      index,
      duration: const Duration( milliseconds: 300 ),
      curve: Curves.easeInOut,
    );
  }
}