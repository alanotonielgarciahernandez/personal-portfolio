// landing_handlers.dart
// Handlers for landing page routes.

// Import Fluro.
import 'package:personal_portfolio/app.dart';
import 'package:fluro/fluro.dart';

// Import Provider.
import 'package:provider/provider.dart';
import 'package:personal_portfolio/providers/landing_page_provider.dart';


final rootHandler = Handler(
  handlerFunc: ( context, params )
  {
    final pageProvider = Provider.of< LandingPageProvider >( context!, listen: false );

    pageProvider.createScrollController( 'home' );

    return const App();
  }
);

final landingPageHandler = Handler(
  handlerFunc: ( context, params )
  {
    final page = params[ 'page' ]?.first ?? 'home';
    final pageProvider = Provider.of< LandingPageProvider >( context!, listen: false );

    pageProvider.createScrollController( page );

    return const App();
  }
);
