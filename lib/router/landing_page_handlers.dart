// landing_handlers.dart
// Handlers for landing page routes.

// Import Fluro.
import 'package:alan_otoniel_garcia_hernandez_personal_portfolio_frontend/app.dart';
import 'package:fluro/fluro.dart';

// Import Provider.
import 'package:provider/provider.dart';
import 'package:alan_otoniel_garcia_hernandez_personal_portfolio_frontend/providers/landing_page_provider.dart';

final landingPageHandler = Handler( handlerFunc: ( context, params )
  {
    final page = params[ 'page' ]!.first;

    if ( page != '/' ) {
      final pageProvider = Provider.of< LandingPageProvider >(context!, listen: false);

      pageProvider.createScrollController( page );

      return const App();
    }
    return null;
  });
