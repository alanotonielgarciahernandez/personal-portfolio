// landing_page_provider.dart
// Provider for the landing page.

// Import Flutter packages.
import 'package:material_ui/material_ui.dart';
import 'package:universal_html/html.dart' as html;

// Import models.
import 'package:personal_portfolio/models/profile_model.dart';


class LandingPageProvider extends ChangeNotifier
{
  PageController? _scrollController;

  PageController get scrollController
  {
    return _scrollController ??= PageController( initialPage: _currentIndex )..addListener( _onScroll );
  }

  final List< String > _pages =
  [
    'home',
    'projects',
  ];

  int _currentIndex = 0;
  String? selectedProjectId;
  var certificatesOpen = false;
  var _applyingRoute = false;
  var _routeReady = false;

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
    _routeReady = false;

    _setTitle();
    _jumpWhenReady( index );
    _notify();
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

  void _jumpWhenReady( int index, [ int attempt = 0 ] )
  {
    WidgetsBinding.instance.addPostFrameCallback( ( _ )
    {
      if ( !scrollController.hasClients )
      {
        if ( attempt < 8 ) _jumpWhenReady( index, attempt + 1 );
        return;
      }

      if ( scrollController.page?.round() != index )
      {
        _applyingRoute = true;
        scrollController.jumpToPage( index );
        _applyingRoute = false;
      }

      _routeReady = true;
    } );
  }

  void _onScroll()
  {
    if ( !_routeReady || _applyingRoute || !scrollController.hasClients ) return;

    final page = scrollController.page;

    if ( page == null ) return;

    final pageIndex = page.round();

    if ( pageIndex == _currentIndex || pageIndex < 0 || pageIndex >= _pages.length ) return;

    _currentIndex = pageIndex;

    if ( pageIndex == 0 ) certificatesOpen = false;

    _writeAddress();
    _setTitle();
    notifyListeners();
  }

  void _notify()
  {
    WidgetsBinding.instance.addPostFrameCallback( ( _ )
    {
      notifyListeners();
    } );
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
    html.document.title = Profile().name;
  }

  @override
  void dispose()
  {
    _scrollController?.removeListener( _onScroll );
    _scrollController?.dispose();
    super.dispose();
  }
}
