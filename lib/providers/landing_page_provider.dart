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
  ];

  int _currentIndex = 0;
  String? selectedProjectId;
  var certificatesOpen = false;

  int get currentIndex => _currentIndex;

  List< String > get pages => List.unmodifiable( _pages );

  void createScrollController(
    String routeName,
    {
      String? projectId,
      bool showCertificates = false,
    }
  )
  {
    final index = getPageIndex( routeName );
    _currentIndex = index;
    selectedProjectId = projectId;
    certificatesOpen = showCertificates && index == 1;

    scrollController = PageController( initialPage: index );
    _setTitle();

    scrollController.addListener(
      ()
      {
        final pageIndex = ( scrollController.page ?? 0 ).round();

        if ( pageIndex == _currentIndex ) return;

        _currentIndex = pageIndex;

        if ( pageIndex == 0 ) certificatesOpen = false;

        _writeAddress();
        _setTitle();
        notifyListeners();
      }
    );
  }

  int getPageIndex( String routeName )
  {
    return !_pages.contains( routeName ) ? 0 : _pages.indexOf( routeName );
  }

  void goTo( int index )
  {
    if ( !scrollController.hasClients ) return;

    scrollController.animateToPage(
      index,
      duration: const Duration( milliseconds: 300 ),
      curve: Curves.easeInOut,
    );
  }

  /// Selects a project on the projects screen and puts its id in the address.
  void selectProject( String id )
  {
    selectedProjectId = id;
    certificatesOpen = false;
    _writeAddress();
    _setTitle();
    notifyListeners();
  }

  /// Opens the certificate list over the projects screen.
  void openCertificates()
  {
    certificatesOpen = true;

    if ( _currentIndex != 1 ) goTo( 1 );

    _writeAddress();
    notifyListeners();
  }

  /// Closes the certificate list and restores the selected project address.
  void closeCertificates()
  {
    certificatesOpen = false;
    _writeAddress();
    notifyListeners();
  }

  void _writeAddress()
  {
    if ( _currentIndex == 0 )
    {
      html.window.history.pushState( null, 'none', '/' );
      return;
    }

    if ( certificatesOpen )
    {
      html.window.history.pushState( null, 'none', '/certificates' );
      return;
    }

    final id = selectedProjectId;
    final path = ( id == null || id.isEmpty ) ? '/projects' : '/projects/$id';

    html.window.history.pushState( null, 'none', path );
  }

  void _setTitle()
  {
    html.document.title = _pages[ _currentIndex ].capitalize();
  }
}
