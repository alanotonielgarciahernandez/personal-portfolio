// landing_handlers.dart
// Handlers for landing page routes.

// Import Fluro.
import 'package:fluro/fluro.dart';

// Import screens.
import 'package:alan_otoniel_garcia_hernandez_personal_portfolio_frontend/interface/views/screens.dart';

class DestinationHandlers {
  static Handler projects = Handler(
    handlerFunc: ( context, params ) {
      return const ProjectsScreen();
    }
  );

  static Handler certificates = Handler(
    handlerFunc: ( context, params ) {
      return const CertificatesScreen();
    }
  );
}
