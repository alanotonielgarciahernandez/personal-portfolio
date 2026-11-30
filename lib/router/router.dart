// router.dart
// Router configuration for the app.

// Import Fluro.
import 'package:fluro/fluro.dart';

// Import handlers.
import 'package:alan_otoniel_garcia_hernandez_personal_portfolio_frontend/router/destination_handlers.dart';
import 'package:alan_otoniel_garcia_hernandez_personal_portfolio_frontend/router/landing_page_handlers.dart';

class AppRouter
{
  // Fluro router instance.
  static final FluroRouter router = FluroRouter();

  // Root Route.
  static String rootRoute         = '/';

  // Destination Routes.
  static String projectRoute      = '/projects/:projectId';
  static String certificateRoute  = '/certificates/:certificateId';

  static void configureRoutes() {
    // Landing Page Router
    router.define( '/:page', handler: landingPageHandler, transitionType: TransitionType.none );

    // Destination Router
    router.define( projectRoute, handler: DestinationHandlers.projects, transitionType: TransitionType.none );
    router.define( certificateRoute, handler: DestinationHandlers.certificates, transitionType: TransitionType.none );

    // 404
    router.notFoundHandler = landingPageHandler;
  }
}
