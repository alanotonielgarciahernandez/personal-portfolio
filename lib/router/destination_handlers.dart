// destination_handlers.dart
// Handlers for a selected project and the certificate list.

// Import Fluro.
import 'package:fluro/fluro.dart';
import 'package:personal_portfolio/app.dart';

// Import Provider.
import 'package:provider/provider.dart';
import 'package:personal_portfolio/providers/landing_page_provider.dart';


class DestinationHandlers
{
  static Handler projects = Handler(
    handlerFunc: ( context, params )
    {
      final projectId = params[ 'projectId' ]?.first;
      final pageProvider = Provider.of< LandingPageProvider >( context!, listen: false );

      pageProvider.createScrollController( 'projects', projectId: projectId );

      return const App();
    }
  );

  static Handler certificates = Handler(
    handlerFunc: ( context, params )
    {
      final pageProvider = Provider.of< LandingPageProvider >( context!, listen: false );

      pageProvider.createScrollController( 'projects', showCertificates: true );

      return const App();
    }
  );
}
