import 'package:material_ui/material_ui.dart';
import 'package:universal_html/html.dart' as html;

class LandingPageProvider extends ChangeNotifier {
  var scrollController = PageController();

  final List< String > _pages = [
    'home',
    'projects',
    'certificates',
  ];

  int _currentIndex = 0;

  void createScrollController( String routeName ) {
    scrollController = PageController( initialPage: getPageIndex( routeName ) );

    html.document.title = _pages[getPageIndex(routeName)].toUpperCase();

    scrollController.addListener(() {
      final index = (scrollController.page ?? 0).round();

      if (index != _currentIndex) {
        html.window.history.pushState(null, 'none', '#/${_pages[index]}');
        _currentIndex = index;
        html.document.title = _pages[index].toUpperCase();
      }
    });
  }

  int getPageIndex(String routeName) {
    return !_pages.contains(routeName) ? 0 : _pages.indexOf(routeName);
  }

  void goTo(int index) {
    scrollController.animateToPage(
      index,
      duration: const Duration(milliseconds: 300),
      curve: Curves.easeInOut,
    );
  }
}