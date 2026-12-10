// router.dart
// Router configuration for the app.

// Import Fluro.
import 'package:fluro/fluro.dart';

// Import handlers.
import 'package:personal_portfolio/router/destination_handlers.dart';
import 'package:personal_portfolio/router/landing_page_handlers.dart';


class AppRouter
{
  // Fluro router instance.
  static final FluroRouter router = FluroRouter();

  // Root Route.
  static String rootRoute         = '/';

  // Destination Routes.
  static String projectRoute      = '/projects/:projectId';
  static String certificateRoute  = '/certificates';

  static void configureRoutes()
  {
    router.define( projectRoute, handler: DestinationHandlers.projects, transitionType: TransitionType.none );
    router.define( certificateRoute, handler: DestinationHandlers.certificates, transitionType: TransitionType.none );
    router.define( rootRoute, handler: rootHandler, transitionType: TransitionType.none );
    router.define( '/:page', handler: landingPageHandler, transitionType: TransitionType.none );

    router.notFoundHandler = rootHandler;
  }
}
